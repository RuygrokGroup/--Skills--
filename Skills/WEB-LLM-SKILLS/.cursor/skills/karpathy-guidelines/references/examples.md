# Karpathy Guidelines: 9 Real-World Case Studies & Reference Examples

Practical, real-world code examples demonstrating the four Karpathy behavioral principles. Each case study contrasts common LLM anti-patterns with disciplined, production-grade responses.

---

## Pillar 1: Think Before Coding

### Case Study 1.1: Hidden Assumptions

**User Request:** *"Add a feature to export user data"*

#### [FAIL] What LLMs Commonly Do (Unverified Assumptions)
```python
def export_users(format='json'):
    """Export all users to a file."""
    users = User.query.all()
    
    if format == 'json':
        with open('users.json', 'w') as f:
            json.dump([u.to_dict() for u in users], f)
    elif format == 'csv':
        with open('users.csv', 'w') as f:
            writer = csv.DictWriter(f, fieldnames=['id', 'email', 'name'])
            writer.writeheader()
            writer.writerows([u.to_dict() for u in users])
    
    return f"Exported {len(users)} users"
```

**Flaws & Anti-Patterns:**
- Assumed it should export ALL users without pagination or privacy boundary checks.
- Assumed the file destination on local disk without asking.
- Assumed which fields to include (potential PII / security vulnerability).
- Assumed CSV fieldnames without inspecting database schema.

#### [PASS] What Should Happen (Surface Assumptions Explicitly)
```text
Before implementing, I need to clarify:

1. Scope: Export all users or a filtered tenant/subset? (privacy and memory implications)
2. Format & Delivery: Did you envision:
   - Streaming JSON or CSV download in the browser?
   - Asynchronous background job with an email notification?
   - Direct REST API endpoint returning paginated data?
3. Sensitive Data: Which user fields should be included? (exclude password hashes, salts, internal tokens)
4. Scale: What is the expected volume of user records?

Simplest approach: Add an authenticated API endpoint returning paginated JSON.
What delivery pattern fits your requirements best?
```

---

### Case Study 1.2: Multiple Interpretations

**User Request:** *"Make the search faster"*

#### [FAIL] What LLMs Commonly Do (Silent Choice)
```python
# Model silently picks an optimization angle and writes 200 lines of complex caching:
@lru_cache(maxsize=1000)
async def search(query: str) -> List[Result]:
    # ... 200 lines of unrequested async indexes, caching, and background workers
```

#### [PASS] What Should Happen (Present Trade-offs)
```text
"Make the search faster" can mean three distinct engineering targets:

1. Lower Query Latency (<100ms instead of 500ms):
   - Add database composite indexes and cache frequent queries.
   - Lowest risk, minimal changes.

2. Higher Throughput (Handling more concurrent requests):
   - Connection pooling and async query processing.
   - Requires concurrency testing and resource tuning.

3. Faster Perceived UX:
   - Progressive streaming of results or debounced search-as-you-type.
   - Frontend and API coordination.

Typical queries currently execute in ~500ms. Which target is the priority for your workflow?
```

---

## Pillar 2: Simplicity First

### Case Study 2.1: Over-Abstraction

**User Request:** *"Add a function to calculate discount"*

#### [FAIL] What LLMs Commonly Do (Premature Architecture)
```python
from abc import ABC, abstractmethod
from dataclasses import dataclass

class DiscountStrategy(ABC):
    @abstractmethod
    def calculate(self, amount: float) -> float:
        pass

class PercentageDiscount(DiscountStrategy):
    def __init__(self, percentage: float):
        self.percentage = percentage
    
    def calculate(self, amount: float) -> float:
        return amount * (self.percentage / 100)

class FixedDiscount(DiscountStrategy):
    def __init__(self, fixed_amount: float):
        self.fixed_amount = fixed_amount
    
    def calculate(self, amount: float) -> float:
        return min(self.fixed_amount, amount)

@dataclass
class DiscountConfig:
    strategy: DiscountStrategy
    min_purchase: float = 0.0
    max_discount: float = float('inf')

class DiscountCalculator:
    def __init__(self, config: DiscountConfig):
        self.config = config
    
    def apply_discount(self, amount: float) -> float:
        if amount < self.config.min_purchase:
            return 0
        discount = self.config.strategy.calculate(amount)
        return min(discount, self.config.max_discount)
```

#### [PASS] What Should Happen (Direct, Clean Implementation)
```python
def calculate_discount(amount: float, percent: float) -> float:
    """Calculate discount amount. percent must be between 0 and 100."""
    if percent <= 0:
        return 0.0
    return amount * (min(percent, 100.0) / 100.0)

# Concrete usage
discount = calculate_discount(100.0, 10.0)  # 10.0
```

*Rule:* If multiple discount strategies or complex rules are required later, refactor then under the protection of automated tests. Do not anticipate complexity.

---

### Case Study 2.2: Speculative Features

**User Request:** *"Save user preferences to database"*

#### [FAIL] What LLMs Commonly Do (Unrequested "Completeness")
```python
class PreferenceManager:
    def __init__(self, db, cache=None, validator=None):
        self.db = db
        self.cache = cache or InMemoryCache()
        self.validator = validator or DefaultValidator()
    
    def save(self, user_id: int, prefs: dict, 
             merge: bool = True, 
             validate: bool = True,
             notify: bool = False) -> bool:
        """Save preferences with unrequested merging, caching, and event triggers."""
        if validate:
            errors = self.validator.validate(prefs)
            if errors:
                raise ValidationError(errors)
        
        existing = self.get(user_id) if merge else {}
        if merge:
            existing.update(prefs)
            prefs = existing
        
        self.db.execute(
            "UPDATE users SET preferences = ? WHERE id = ?",
            (json.dumps(prefs), user_id)
        )
        if self.cache:
            self.cache.set(f"prefs:{user_id}", prefs)
        if notify:
            self.notify_preference_change(user_id, prefs)
        return True
```

#### [PASS] What Should Happen (Surgical Fulfillment)
```python
def save_preferences(db, user_id: int, preferences: dict) -> None:
    """Save user preferences to database."""
    db.execute(
        "UPDATE users SET preferences = ? WHERE id = ?",
        (json.dumps(preferences), user_id)
    )
```

---

## Pillar 3: Surgical Changes

### Case Study 3.1: Drive-by Refactoring

**User Request:** *"Fix the bug where empty emails crash the validator"*

#### [FAIL] What LLMs Commonly Do (Unsolicited Cleanup)
```diff
  def validate_user(user_data):
-     # Check email format
-     if not user_data.get('email'):
+     """Validate user data."""
+     email = user_data.get('email', '').strip()
+     
+     # Validate email
+     if not email:
          raise ValueError("Email required")
-     
-     # Basic email validation
-     if '@' not in user_data['email']:
+     if '@' not in email or '.' not in email.split('@')[1]:
+         raise ValueError("Invalid email")
      
-     # Check username
-     if not user_data.get('username'):
+     # Validate username
+     username = user_data.get('username', '').strip()
+     if not username:
+         raise ValueError("Username required")
+     if len(username) < 3:
+         raise ValueError("Username too short")
+     if not username.isalnum():
+         raise ValueError("Username must be alphanumeric")
      
      return True
```

**Flaws & Anti-Patterns:**
- Added unrequested username validation rules that could break existing valid accounts.
- Altered regex logic and comment styling.
- Expanded the blast radius across untouched domains.

#### [PASS] What Should Happen (Surgical Fix)
```diff
  def validate_user(user_data):
      # Check email format
-     if not user_data.get('email'):
+     email = user_data.get('email', '')
+     if not email or not email.strip():
          raise ValueError("Email required")
      
      # Basic email validation
-     if '@' not in user_data['email']:
+     if '@' not in email:
          raise ValueError("Invalid email")
      
      # Check username
      if not user_data.get('username'):
          raise ValueError("Username required")
      
      return True
```

---

### Case Study 3.2: Style Drift

**User Request:** *"Add logging to the upload function"*

#### [FAIL] What LLMs Commonly Do (Format & Signature Mutation)
```diff
- def upload_file(file_path, destination):
+ def upload_file(file_path: str, destination: str) -> bool:
+     """Upload file to destination with logging."""
+     logger.info(f"Uploading {file_path} to {destination}")
+     
      try:
-         with open(file_path, 'rb') as f:
-             data = f.read()
-         
-         response = requests.post(destination, files={'file': data})
-         
-         if response.status_code == 200:
-             return True
-         else:
-             return False
+         with open(file_path, "rb") as f:
+             data = f.read()
+         response = requests.post(destination, files={"file": data})
+         success = response.status_code == 200
+         
+         if success:
+             logger.info(f"Upload successful: {file_path}")
+         else:
+             logger.error(f"Upload failed: {file_path}, status={response.status_code}")
+         
+         return success
      except Exception as e:
-         print(f"Error: {e}")
+         logger.exception(f"Upload error for {file_path}: {e}")
          return False
```

#### [PASS] What Should Happen (Match Existing Style Faithfully)
```diff
+ import logging
+ 
+ logger = logging.getLogger(__name__)
+ 
  def upload_file(file_path, destination):
+     logger.info(f'Starting upload: {file_path}')
      try:
          with open(file_path, 'rb') as f:
              data = f.read()
          
          response = requests.post(destination, files={'file': data})
          
          if response.status_code == 200:
+             logger.info(f'Upload successful: {file_path}')
              return True
          else:
+             logger.error(f'Upload failed: {file_path}, status={response.status_code}')
              return False
      except Exception as e:
-         print(f"Error: {e}")
+         logger.exception(f'Upload error: {file_path}')
          return False
```

---

## Pillar 4: Goal-Driven Execution

### Case Study 4.1: Vague vs. Verifiable Plans

**User Request:** *"Fix the authentication system"*

#### [FAIL] What LLMs Commonly Do (Open-Ended Meandering)
```text
I will fix the authentication system by:
1. Reviewing the auth code
2. Identifying security issues
3. Refactoring the auth module
4. Testing everything
[Proceeds to touch 12 files without clear validation gates]
```

#### [PASS] What Should Happen (Goal-Driven Verification Loop)
```text
To fix the authentication issue safely, I need to isolate the exact defect:

Identified bug: "Sessions remain valid after user changes password."

Execution Plan:
1. Step 1: Write reproducing regression test (password change -> old session rejected).
   - Verify: Test fails with HTTP 200 (reproduces security defect).
2. Step 2: Implement session invalidation token bump in auth service.
   - Verify: Test passes with HTTP 401 Unauthorized.
3. Step 3: Run existing auth test suite.
   - Verify: 100% test pass with zero regressions.
```

---

### Case Study 4.2: Staged Multi-Step Rate Limiting

**User Request:** *"Add rate limiting to the API"*

#### [PASS] What Should Happen (Incremental Steps with Gates)
```text
Plan for rate limiting:

1. Step 1: Add in-memory sliding-window limiter for single endpoint.
   - Verify: Test firing 11 requests in 1 second -> 10 succeed, 11th receives HTTP 429.

2. Step 2: Extract to API middleware and apply across sensitive routes.
   - Verify: Test verifies limits on /auth and /users; unit tests pass.

3. Step 3: Connect Redis cache backend for multi-instance deployments.
   - Verify: Integration test confirms rate quota is shared across dual simulated workers.

Each step is independently verified before moving to the next.
```

---

### Case Study 4.3: Test-First Defect Reproduction

**User Request:** *"Sorting breaks when there are duplicate scores"*

#### [FAIL] What LLMs Commonly Do (Blind Patching)
```python
# Immediately alters production sort function without proving the failure mode
def sort_scores(scores):
    return sorted(scores, key=lambda x: (-x['score'], x['name']))
```

#### [PASS] What Should Happen (Reproduce -> Fix -> Prove)
```python
# 1. First, write test that reproduces the defect
def test_sort_with_duplicate_scores():
    scores = [
        {'name': 'Alice', 'score': 100},
        {'name': 'Bob', 'score': 100},
        {'name': 'Charlie', 'score': 90},
    ]
    result = sort_scores(scores)
    # Assert deterministic tie-breaking by name:
    assert result[0]['name'] == 'Alice'
    assert result[1]['name'] == 'Bob'

# Verify: Test fails (proves bug exists)

# 2. Implement the stable deterministic sort
def sort_scores(scores):
    return sorted(scores, key=lambda x: (-x['score'], x['name']))

# Verify: Test passes consistently
```

---

## Anti-Patterns Summary Matrix

| Principle | Common Anti-Pattern | Karpathy Discipline Fix |
| :--- | :--- | :--- |
| **Think Before Coding** | Silently assuming format, scope, or volume | Declare assumptions explicitly; surface ambiguities and trade-offs upfront |
| **Simplicity First** | Over-abstracting single-use logic with factories | Apply Senior Engineer Test; implement minimum concrete code |
| **Surgical Changes** | Drive-by formatting, re-quoting, and adjacent cleanups | Enforce Orthogonal Edit Immunity; trace 100% of diff lines to prompt |
| **Goal-Driven Execution** | "I'll review and improve the module" | Formulate declarative `[Step] -> verify: [check]` verification loops |
