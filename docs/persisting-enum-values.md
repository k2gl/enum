# Backed enums in forms and persisted data

Use the backing value as the stored representation when an enum is part of a
database record or a public payload. Resolve it with the native `tryFrom()` or
`from()` method. Keep the backing values stable across releases of your application.

For example, with the `OrderStatus` enum in the README:

```php
$status = OrderStatus::tryFrom($submittedValue);

if ($status === null) {
    throw new InvalidArgumentException('Unknown order status');
}

$isPaid = $status->is(OrderStatus::PAID);
```

Use `options()` to obtain the value-to-label map for form controls and store the
selected value. Labels can change when product wording or translations change.
`tryFromName()` is useful when an integration deliberately sends PHP case names.
`tryFromLabel()` is appropriate when the integration deliberately uses unique labels.

See [labels and form options](../README.md#labels-and-form-options) for configuring
labels and using the resulting map with Symfony forms.
