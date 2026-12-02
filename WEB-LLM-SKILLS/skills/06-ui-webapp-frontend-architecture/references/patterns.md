# Webapp Frontend Reference Patterns

Companion reference for `06-ui-webapp-frontend-architecture`.

---

## 1. Zero-Value Number Input Component Pattern

When an input expects a numeric value defaulting to `0`, clear `0` on focus, sync external `value` updates while blurred, allow valid intermediate decimal typing, and restore `0` + clamp `min`/`max` on blur:

```tsx
import React, { useEffect, useState } from 'react';

interface ZeroValueInputProps {
  value: number;
  onChange: (val: number) => void;
  className?: string;
  min?: number;
  max?: number;
}

const INTERMEDIATE_NUMBER_RE = /^-?\d*\.?\d*$/;

export function ZeroValueNumberInput({
  value,
  onChange,
  className = '',
  min,
  max,
}: ZeroValueInputProps) {
  const [isFocused, setIsFocused] = useState(false);
  const [displayValue, setDisplayValue] = useState<string>(value.toString());

  useEffect(() => {
    if (!isFocused) {
      setDisplayValue(value.toString());
    }
  }, [value, isFocused]);

  const handleFocus = () => {
    setIsFocused(true);
    if (value === 0 || displayValue === '0') setDisplayValue('');
  };

  const handleChange = (e: React.ChangeEvent<HTMLInputElement>) => {
    const raw = e.target.value;
    if (!INTERMEDIATE_NUMBER_RE.test(raw)) return;

    setDisplayValue(raw);
    if (raw === '' || raw === '-' || raw === '.' || raw === '-.') {
      onChange(0);
      return;
    }

    const parsed = Number(raw);
    if (!Number.isNaN(parsed)) {
      onChange(parsed);
    }
  };

  const handleBlur = () => {
    setIsFocused(false);
    const trimmed = displayValue.trim();
    let num =
      trimmed === '' || trimmed === '-' || trimmed === '.' || trimmed === '-.'
        ? 0
        : Number(trimmed);
    if (Number.isNaN(num)) num = 0;
    if (min !== undefined && num < min) num = min;
    if (max !== undefined && num > max) num = max;
    setDisplayValue(num.toString());
    onChange(num);
  };

  return (
    <input
      type="text"
      inputMode="decimal"
      value={displayValue}
      onFocus={handleFocus}
      onChange={handleChange}
      onBlur={handleBlur}
      className={`tabular-nums ${className}`}
    />
  );
}
```

---

## 2. React Rendering Optimization & Effect Leak Cleanup

```tsx
import { useCallback, useEffect, useMemo, useRef } from 'react';

interface ItemListProps {
  items: readonly { id: string; name: string }[];
  onSelect: (id: string) => void;
  onResize: () => void;
  pollData: () => void;
}

// Memoize expensive derived arrays with non-mutating sort; stabilize callbacks passed to memoized children.
// Always use stable entity IDs as React `key`s (never array index on dynamic/reorderable lists).
function ItemList({ items, onSelect, onResize, pollData }: ItemListProps) {
  const handleSelect = useCallback((id: string) => onSelect(id), [onSelect]);
  const sortedItems = useMemo(
    () => [...items].sort((a, b) => a.name.localeCompare(b.name)),
    [items]
  );

  // Keep latest callback in a ref so long-lived subscriptions do not tear down on every render.
  const onResizeRef = useRef(onResize);
  useEffect(() => {
    onResizeRef.current = onResize;
  }, [onResize]);

  useEffect(() => {
    const handleResize = () => onResizeRef.current();
    window.addEventListener('resize', handleResize);
    const timer = setInterval(pollData, 1000);
    return () => {
      window.removeEventListener('resize', handleResize);
      clearInterval(timer);
    };
  }, [pollData]);

  return (
    <ul>
      {sortedItems.map((item) => (
        <li key={item.id}>
          <button type="button" onClick={() => handleSelect(item.id)}>
            {item.name}
          </button>
        </li>
      ))}
    </ul>
  );
}
```

---

## 3. Complete 5-State `DataContractState<T>` TypeScript Union

```typescript
// [GOOD] Discriminated union for complete Data Contract handling
export type DataContractState<T> =
  | { status: 'loading' }
  | { status: 'empty'; message?: string; action?: { label: string; onClick: () => void } }
  | { status: 'error'; message: string; recoverable: boolean; retry?: () => void }
  | { status: 'ready'; data: T }
  | { status: 'partial'; data: Partial<T>; missingFields: (keyof T)[] };
```

---

## 4. Tactile Feedback Floor CSS

```css
button:active, [role="button"]:active {
  transform: scale(0.97);
  transition: transform 50ms var(--ease-out);
}
```
