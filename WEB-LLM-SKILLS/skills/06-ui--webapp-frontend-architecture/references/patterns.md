# Webapp Frontend Reference Patterns

Companion reference for `06-ui--webapp-frontend-architecture`.

---

## 1. Zero-Value Number Input Component Pattern

When an input expects a numeric value defaulting to `0`, clear `0` on focus and restore `0` on empty blur (clamped cleanly to `min`/`max`):

```tsx
import React, { useState } from 'react';

interface ZeroValueInputProps {
  value: number;
  onChange: (val: number) => void;
  className?: string;
  min?: number;
  max?: number;
}

export function ZeroValueNumberInput({
  value,
  onChange,
  className = '',
  min,
  max,
}: ZeroValueInputProps) {
  const [displayValue, setDisplayValue] = useState<string>(value.toString());

  const handleFocus = () => {
    if (value === 0 || displayValue === '0') setDisplayValue('');
  };

  const handleChange = (e: React.ChangeEvent<HTMLInputElement>) => {
    const raw = e.target.value;
    if (raw === '') {
      setDisplayValue('');
      onChange(0);
      return;
    }
    const parsed = Number(raw);
    if (!Number.isNaN(parsed)) {
      setDisplayValue(raw);
      onChange(parsed);
    }
  };

  const handleBlur = () => {
    if (displayValue.trim() === '') {
      setDisplayValue('0');
      onChange(0);
      return;
    }
    let num = Number(displayValue);
    if (min !== undefined && num < min) num = min;
    if (max !== undefined && num > max) num = max;
    setDisplayValue(num.toString());
    onChange(num);
  };

  return (
    <input
      type="text"
      inputMode="numeric"
      value={displayValue}
      onFocus={handleFocus}
      onChange={handleChange}
      onBlur={handleBlur}
      className={`tabular-nums ${className}`}
    />
  );
}
```

## Complete 5-State `DataContractState<T>` TypeScript Union

```typescript
// [GOOD] Discriminated union for complete Data Contract handling
export type DataContractState<T> =
  | { status: 'loading' }
  | { status: 'empty'; message?: string; action?: { label: string; onClick: () => void } }
  | { status: 'error'; message: string; recoverable: boolean; retry?: () => void }
  | { status: 'ready'; data: T }
  | { status: 'partial'; data: Partial<T>; missingFields: (keyof T)[] };
```

## Tactile Feedback Floor CSS

```css
button:active, [role="button"]:active {
  transform: scale(0.97);
  transition: transform 50ms var(--ease-out);
}
```
