# PropertySignals

Boolean/scalar rollups useful for underwriting, valuation and diligence.

Derived from category, tags and enrichment on held matches within the plan's
history window. Dates prefer issue, then filing, then completion date where
available (ISO yyyy-mm-dd). They are permit-date proxies, not verified
installation dates or current equipment condition. Missing records and
classification errors can affect these signals.


## Fields

| Field                     | Type                      | Required                  | Description               |
| ------------------------- | ------------------------- | ------------------------- | ------------------------- |
| `has_solar`               | *Optional[bool]*          | :heavy_minus_sign:        | N/A                       |
| `solar_kw`                | *OptionalNullable[float]* | :heavy_minus_sign:        | N/A                       |
| `last_solar_date`         | *OptionalNullable[str]*   | :heavy_minus_sign:        | N/A                       |
| `has_battery`             | *Optional[bool]*          | :heavy_minus_sign:        | N/A                       |
| `last_battery_date`       | *OptionalNullable[str]*   | :heavy_minus_sign:        | N/A                       |
| `has_roofing`             | *Optional[bool]*          | :heavy_minus_sign:        | N/A                       |
| `last_roofing_date`       | *OptionalNullable[str]*   | :heavy_minus_sign:        | N/A                       |
| `has_pool`                | *Optional[bool]*          | :heavy_minus_sign:        | N/A                       |
| `last_pool_date`          | *OptionalNullable[str]*   | :heavy_minus_sign:        | N/A                       |
| `has_addition`            | *Optional[bool]*          | :heavy_minus_sign:        | N/A                       |
| `has_new_construction`    | *Optional[bool]*          | :heavy_minus_sign:        | N/A                       |
| `has_electrical`          | *Optional[bool]*          | :heavy_minus_sign:        | N/A                       |
| `has_hvac`                | *Optional[bool]*          | :heavy_minus_sign:        | N/A                       |
| `last_hvac_date`          | *OptionalNullable[str]*   | :heavy_minus_sign:        | N/A                       |
| `has_plumbing`            | *Optional[bool]*          | :heavy_minus_sign:        | N/A                       |
| `has_demolition`          | *Optional[bool]*          | :heavy_minus_sign:        | N/A                       |
| `last_activity_date`      | *OptionalNullable[str]*   | :heavy_minus_sign:        | N/A                       |