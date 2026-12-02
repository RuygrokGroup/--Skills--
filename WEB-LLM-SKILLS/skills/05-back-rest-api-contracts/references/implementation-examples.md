# REST API Implementation Examples & Patterns

> **Parent Skill:** [05-back-rest-api-contracts](../SKILL.md)

Complete contract types, SQL pagination queries, filtering/sparse-fieldset query strings, and typed route handler examples across TypeScript (Next.js), Python (DRF), and Go (`net/http`).

---

## 1. Response Envelope & Pagination Queries

```typescript
// Envelope wrapper (recommended for public/partner APIs)
interface ApiResponse<T> {
  data: T;
  meta?: { total?: number; page?: number; per_page?: number; has_next?: boolean; next_cursor?: string };
  links?: { self: string; next?: string; last?: string };
}

interface ApiError {
  error: {
    code: string;
    message: string;
    details?: { field: string; message: string; code: string }[];
  };
}
```

### Offset vs. Cursor SQL

```sql
-- Offset-based (admin dashboards / small datasets)
SELECT id, email, name FROM users
ORDER BY created_at DESC
LIMIT 20 OFFSET 20;

-- Cursor-based (feeds / large tables: fetch limit + 1 to detect has_next)
SELECT id, email, name FROM users
WHERE id > $1
ORDER BY id ASC
LIMIT 21;
```

### Filtering, Sorting, Search & Sparse Fieldsets

```text
GET /api/v1/orders?status=active&customer_id=abc-123
GET /api/v1/products?price[gte]=10&price[lte]=100
GET /api/v1/orders?created_at[after]=2025-01-01
GET /api/v1/products?category=electronics,clothing
GET /api/v1/products?sort=-featured,price,-created_at
GET /api/v1/products?q=wireless+headphones
GET /api/v1/users?fields=id,name,email
```

---

## 2. Resource Ownership & Role Authorization

```typescript
// Resource-level ownership check + role check
app.get('/api/v1/orders/:id', async (req, res) => {
  const order = await Order.findById(req.params.id);
  if (!order) return res.status(404).json({ error: { code: 'not_found' } });
  if (order.userId !== req.user.id) return res.status(403).json({ error: { code: 'forbidden' } });
  return res.json({ data: order });
});
```

---

## 3. Typed Endpoint Examples Across Stacks

### TypeScript (Next.js App Router + Zod)

```typescript
import { z } from 'zod';
import { NextRequest, NextResponse } from 'next/server';

const createUserSchema = z.object({
  email: z.string().email(),
  name: z.string().min(1).max(100),
});

export async function POST(req: NextRequest) {
  let body: unknown;
  try {
    body = await req.json();
  } catch {
    return NextResponse.json(
      { error: { code: 'invalid_json', message: 'Malformed JSON request body' } },
      { status: 400 }
    );
  }
  const parsed = createUserSchema.safeParse(body);

  if (!parsed.success) {
    return NextResponse.json(
      {
        error: {
          code: 'validation_error',
          message: 'Request validation failed',
          details: parsed.error.issues.map((i) => ({
            field: i.path.join('.'),
            message: i.message,
            code: i.code,
          })),
        },
      },
      { status: 422 }
    );
  }

  const user = await createUser(parsed.data);
  return NextResponse.json(
    { data: user },
    { status: 201, headers: { Location: `/api/v1/users/${user.id}` } }
  );
}
```

### Python (Django REST Framework)

```python
from rest_framework import serializers, viewsets, status
from rest_framework.response import Response

class CreateUserSerializer(serializers.Serializer):
    email = serializers.EmailField()
    name = serializers.CharField(max_length=100)

class UserViewSet(viewsets.ModelViewSet):
    serializer_class = UserSerializer
    permission_classes = [IsAuthenticated]

    def create(self, request):
        serializer = CreateUserSerializer(data=request.data)
        serializer.is_valid(raise_exception=True)
        user = UserService.create(**serializer.validated_data)
        return Response(
            {"data": UserSerializer(user).data},
            status=status.HTTP_201_CREATED,
            headers={"Location": f"/api/v1/users/{user.id}"},
        )
```

### Go (`net/http`)

```go
func (h *UserHandler) CreateUser(w http.ResponseWriter, r *http.Request) {
    var req CreateUserRequest
    if err := json.NewDecoder(r.Body).Decode(&req); err != nil {
        writeError(w, http.StatusBadRequest, "invalid_json", "Invalid request body")
        return
    }
    if err := req.Validate(); err != nil {
        writeError(w, http.StatusUnprocessableEntity, "validation_error", err.Error())
        return
    }
    user, err := h.service.Create(r.Context(), req)
    if err != nil {
        switch {
        case errors.Is(err, domain.ErrEmailTaken):
            writeError(w, http.StatusConflict, "email_taken", "Email already registered")
        default:
            writeError(w, http.StatusInternalServerError, "internal_error", "Internal error")
        }
        return
    }
    w.Header().Set("Location", fmt.Sprintf("/api/v1/users/%s", user.ID))
    writeJSON(w, http.StatusCreated, map[string]any{"data": user})
}
```
