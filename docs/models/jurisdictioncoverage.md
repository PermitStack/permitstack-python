# JurisdictionCoverage

Recorded currency and contractor-name presence for jurisdictions on this page.

`data_through` is the newest relevant held permit date where measured; it may
be null. A current date does not establish complete capture or explain why a
particular record is missing. `with_contractor` counts records on this page
with a linked contractor name, not a source-wide completeness measurement.


## Fields

| Field                   | Type                    | Required                | Description             |
| ----------------------- | ----------------------- | ----------------------- | ----------------------- |
| `jurisdiction`          | *str*                   | :heavy_check_mark:      | N/A                     |
| `data_through`          | *OptionalNullable[str]* | :heavy_minus_sign:      | N/A                     |
| `status`                | *Optional[str]*         | :heavy_minus_sign:      | N/A                     |
| `results_on_page`       | *Optional[int]*         | :heavy_minus_sign:      | N/A                     |
| `with_contractor`       | *Optional[int]*         | :heavy_minus_sign:      | N/A                     |