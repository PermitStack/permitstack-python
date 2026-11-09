# CodeViolations

## Overview

Code-enforcement violations as cities and counties publish them: case number, violation type and code, category, status, opened and closed dates and, where the source publishes them, fines. Complaints are a separate record kind and are never counted as violations. /v1/violations/coverage works with any API key, so you can check a place before buying; it says which sources keep full history and which keep only a recent window. No owner, complainant or inspector names are included. Code violations add-on, $19/mo on Developer; included in Business and Scale.

### Available Operations

* [search_violations](#search_violations) - Search Violations
* [violation_coverage](#violation_coverage) - Violation Coverage
* [get_violation](#get_violation) - Get Violation

## search_violations

Search code-enforcement violations (and, with record_kind=complaint, complaints) as cities
and counties publish them: type, category, status, dates and, where published, fines. Every
response lists the sources it drew from with their measured `data_through`, their coverage
window (full history, a rolling window, or open cases only) and whether they publish fines.
Add-on dataset: included in Business and Scale, available as an add-on on Developer.

### Example Usage

<!-- UsageSnippet language="python" operationID="search_violations" method="get" path="/v1/violations/search" -->
```python
import os
from permitstack import Permitstack


with Permitstack(
    api_key=os.getenv("PERMITSTACK_API_KEY"),
) as p_client:

    res = p_client.code_violations.search_violations(open_only=False, record_kind="violation", include_uncounted=False, page=1, per_page=25)

    # Handle response
    print(res)

```

### Parameters

| Parameter                                                                                                                                                                                                              | Type                                                                                                                                                                                                                   | Required                                                                                                                                                                                                               | Description                                                                                                                                                                                                            |
| ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `address`                                                                                                                                                                                                              | *OptionalNullable[str]*                                                                                                                                                                                                | :heavy_minus_sign:                                                                                                                                                                                                     | Street address, partial, case-insensitive                                                                                                                                                                              |
| `parcel`                                                                                                                                                                                                               | *OptionalNullable[str]*                                                                                                                                                                                                | :heavy_minus_sign:                                                                                                                                                                                                     | Parcel / APN / folio / BBL (formatting ignored)                                                                                                                                                                        |
| `city`                                                                                                                                                                                                                 | *OptionalNullable[str]*                                                                                                                                                                                                | :heavy_minus_sign:                                                                                                                                                                                                     | City name (matches the address city or the issuing jurisdiction)                                                                                                                                                       |
| `state`                                                                                                                                                                                                                | *OptionalNullable[str]*                                                                                                                                                                                                | :heavy_minus_sign:                                                                                                                                                                                                     | 2-letter state code                                                                                                                                                                                                    |
| `zip_code`                                                                                                                                                                                                             | *OptionalNullable[str]*                                                                                                                                                                                                | :heavy_minus_sign:                                                                                                                                                                                                     | 5-digit ZIP                                                                                                                                                                                                            |
| `jurisdiction_id`                                                                                                                                                                                                      | *OptionalNullable[str]*                                                                                                                                                                                                | :heavy_minus_sign:                                                                                                                                                                                                     | A jurisdiction id from /v1/jurisdictions                                                                                                                                                                               |
| `lat`                                                                                                                                                                                                                  | *OptionalNullable[float]*                                                                                                                                                                                              | :heavy_minus_sign:                                                                                                                                                                                                     | N/A                                                                                                                                                                                                                    |
| `lng`                                                                                                                                                                                                                  | *OptionalNullable[float]*                                                                                                                                                                                              | :heavy_minus_sign:                                                                                                                                                                                                     | N/A                                                                                                                                                                                                                    |
| `radius_miles`                                                                                                                                                                                                         | *OptionalNullable[float]*                                                                                                                                                                                              | :heavy_minus_sign:                                                                                                                                                                                                     | Radius in miles around lat/lng (default 1)                                                                                                                                                                             |
| `date_after`                                                                                                                                                                                                           | [datetime](https://docs.python.org/3/library/datetime.html#datetime-objects)                                                                                                                                           | :heavy_minus_sign:                                                                                                                                                                                                     | record_date on or after (undated records never match)                                                                                                                                                                  |
| `date_before`                                                                                                                                                                                                          | [datetime](https://docs.python.org/3/library/datetime.html#datetime-objects)                                                                                                                                           | :heavy_minus_sign:                                                                                                                                                                                                     | record_date on or before                                                                                                                                                                                               |
| `status`                                                                                                                                                                                                               | [OptionalNullable[models.SearchViolationsStatus]](../../models/searchviolationsstatus.md)                                                                                                                              | :heavy_minus_sign:                                                                                                                                                                                                     | OPEN, CLOSED, COMPLIED, ABATED, CITED, DISMISSED or UNKNOWN                                                                                                                                                            |
| `open_only`                                                                                                                                                                                                            | *Optional[bool]*                                                                                                                                                                                                       | :heavy_minus_sign:                                                                                                                                                                                                     | Only OPEN records (a citation or judgment is not open)                                                                                                                                                                 |
| `category`                                                                                                                                                                                                             | [OptionalNullable[models.SearchViolationsCategory]](../../models/searchviolationscategory.md)                                                                                                                          | :heavy_minus_sign:                                                                                                                                                                                                     | Normalised category, e.g. HOUSING, UNSAFE, WORK_WITHOUT_PERMIT                                                                                                                                                         |
| `record_kind`                                                                                                                                                                                                          | [Optional[models.RecordKind]](../../models/recordkind.md)                                                                                                                                                              | :heavy_minus_sign:                                                                                                                                                                                                     | 'violation' (default): violations, citations and orders the agency found. 'complaint': reports it received, and cases with no evidence a violation was found. 'all': both. Complaints are never counted as violations. |
| `case_number`                                                                                                                                                                                                          | *OptionalNullable[str]*                                                                                                                                                                                                | :heavy_minus_sign:                                                                                                                                                                                                     | The agency's case / complaint number                                                                                                                                                                                   |
| `include_uncounted`                                                                                                                                                                                                    | *Optional[bool]*                                                                                                                                                                                                       | :heavy_minus_sign:                                                                                                                                                                                                     | Also return records stored but never counted: voided, withdrawn, rescinded or issued in error, and process steps                                                                                                       |
| `page`                                                                                                                                                                                                                 | *Optional[int]*                                                                                                                                                                                                        | :heavy_minus_sign:                                                                                                                                                                                                     | N/A                                                                                                                                                                                                                    |
| `per_page`                                                                                                                                                                                                             | *Optional[int]*                                                                                                                                                                                                        | :heavy_minus_sign:                                                                                                                                                                                                     | N/A                                                                                                                                                                                                                    |
| `retries`                                                                                                                                                                                                              | [Optional[utils.RetryConfig]](../../models/utils/retryconfig.md)                                                                                                                                                       | :heavy_minus_sign:                                                                                                                                                                                                     | Configuration to override the default retry behavior of the client.                                                                                                                                                    |

### Response

**[models.ViolationSearchResponse](../../models/violationsearchresponse.md)**

### Errors

| Error Type                     | Status Code                    | Content Type                   |
| ------------------------------ | ------------------------------ | ------------------------------ |
| errors.HTTPValidationError     | 422                            | application/json               |
| errors.ErrorDetail             | 401, 429                       | application/json               |
| errors.PermitstackDefaultError | 4XX, 5XX                       | \*/\*                          |

## violation_coverage

Which places we hold code violations for, how current and how complete. UNGATED after
launch (any key), so a buyer can check before adding the dataset; before launch it answers the
internal tiers only, like every route here. One row per (source, place). `records` counts
violations (what a default search returns); `complaint_records` counts complaints, which are
a separate kind; `open_records` violations whose status is OPEN. Counts are in the source's
`count_unit` (rows, or distinct case numbers).

### Example Usage

<!-- UsageSnippet language="python" operationID="violation_coverage" method="get" path="/v1/violations/coverage" -->
```python
import os
from permitstack import Permitstack


with Permitstack(
    api_key=os.getenv("PERMITSTACK_API_KEY"),
) as p_client:

    res = p_client.code_violations.violation_coverage()

    # Handle response
    print(res)

```

### Parameters

| Parameter                                                           | Type                                                                | Required                                                            | Description                                                         |
| ------------------------------------------------------------------- | ------------------------------------------------------------------- | ------------------------------------------------------------------- | ------------------------------------------------------------------- |
| `state`                                                             | *OptionalNullable[str]*                                             | :heavy_minus_sign:                                                  | 2-letter state code                                                 |
| `retries`                                                           | [Optional[utils.RetryConfig]](../../models/utils/retryconfig.md)    | :heavy_minus_sign:                                                  | Configuration to override the default retry behavior of the client. |

### Response

**[Any](../../models/.md)**

### Errors

| Error Type                     | Status Code                    | Content Type                   |
| ------------------------------ | ------------------------------ | ------------------------------ |
| errors.HTTPValidationError     | 422                            | application/json               |
| errors.ErrorDetail             | 401, 429                       | application/json               |
| errors.PermitstackDefaultError | 4XX, 5XX                       | \*/\*                          |

## get_violation

One violation or complaint, with the PII-stripped source fields. A non-canonical id (a twin
source's copy of the same record) answers with the canonical one, so a stored id never
dead-ends.

### Example Usage

<!-- UsageSnippet language="python" operationID="get_violation" method="get" path="/v1/violations/{violation_id}" -->
```python
import os
from permitstack import Permitstack


with Permitstack(
    api_key=os.getenv("PERMITSTACK_API_KEY"),
) as p_client:

    res = p_client.code_violations.get_violation(violation_id="c9794380-8268-44e2-b211-71966183683c")

    # Handle response
    print(res)

```

### Parameters

| Parameter                                                           | Type                                                                | Required                                                            | Description                                                         |
| ------------------------------------------------------------------- | ------------------------------------------------------------------- | ------------------------------------------------------------------- | ------------------------------------------------------------------- |
| `violation_id`                                                      | *str*                                                               | :heavy_check_mark:                                                  | N/A                                                                 |
| `retries`                                                           | [Optional[utils.RetryConfig]](../../models/utils/retryconfig.md)    | :heavy_minus_sign:                                                  | Configuration to override the default retry behavior of the client. |

### Response

**[models.ViolationDetail](../../models/violationdetail.md)**

### Errors

| Error Type                     | Status Code                    | Content Type                   |
| ------------------------------ | ------------------------------ | ------------------------------ |
| errors.HTTPValidationError     | 422                            | application/json               |
| errors.ErrorDetail             | 401, 429                       | application/json               |
| errors.PermitstackDefaultError | 4XX, 5XX                       | \*/\*                          |