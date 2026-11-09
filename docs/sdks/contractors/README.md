# Contractors

## Overview

Search contractors and see their permit history

### Available Operations

* [search_contractors](#search_contractors) - Search Contractors
* [get_contractor](#get_contractor) - Get Contractor
* [get_contractor_permits](#get_contractor_permits) - Get Contractor Permits

## search_contractors

Search contractors by name, location, or specialty, ranked by activity score.

Record credits: when there is no active plan entitlement, one credit is charged per returned record, with a one-credit minimum for successful empty data responses. Property responses count their permits. CSV sizing previews cost 0 credits and share the per-key 60/minute request budget. Credit accounts cannot receive owner or contractor contact fields. An empty or expired wallet returns 402 with a pack URL before the data query. Concurrent requests for the same wallet can return 409; retry after one second. A final JSON page may overdraw once; the next purchase first covers that debt. CSV downloads are capped at the remaining credit balance.

### Example Usage

<!-- UsageSnippet language="python" operationID="search_contractors" method="get" path="/v1/contractors/search" -->
```python
import os
from permitstack import Permitstack


with Permitstack(
    api_key=os.getenv("PERMITSTACK_API_KEY"),
) as p_client:

    res = p_client.contractors.search_contractors(sort="score", page=1, per_page=25)

    # Handle response
    print(res)

```

### Parameters

| Parameter                                                                                                                                                                                                                                                              | Type                                                                                                                                                                                                                                                                   | Required                                                                                                                                                                                                                                                               | Description                                                                                                                                                                                                                                                            |
| ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `name`                                                                                                                                                                                                                                                                 | *OptionalNullable[str]*                                                                                                                                                                                                                                                | :heavy_minus_sign:                                                                                                                                                                                                                                                     | Contractor name (partial match)                                                                                                                                                                                                                                        |
| `state`                                                                                                                                                                                                                                                                | *OptionalNullable[str]*                                                                                                                                                                                                                                                | :heavy_minus_sign:                                                                                                                                                                                                                                                     | 2-letter state code                                                                                                                                                                                                                                                    |
| `city`                                                                                                                                                                                                                                                                 | *OptionalNullable[str]*                                                                                                                                                                                                                                                | :heavy_minus_sign:                                                                                                                                                                                                                                                     | City name                                                                                                                                                                                                                                                              |
| `specialty`                                                                                                                                                                                                                                                            | *OptionalNullable[str]*                                                                                                                                                                                                                                                | :heavy_minus_sign:                                                                                                                                                                                                                                                     | Specialty tag (e.g. solar, roofing, hvac)                                                                                                                                                                                                                              |
| `license_number`                                                                                                                                                                                                                                                       | *OptionalNullable[str]*                                                                                                                                                                                                                                                | :heavy_minus_sign:                                                                                                                                                                                                                                                     | Exact state licence number, e.g. 'CBC1262595'. Matched exactly, and also tried uppercased -- so any capitalisation works for the licences stored uppercase, which is 99.96% of them. Combine with license_state when the same number is issued in more than one state. |
| `license_state`                                                                                                                                                                                                                                                        | *OptionalNullable[str]*                                                                                                                                                                                                                                                | :heavy_minus_sign:                                                                                                                                                                                                                                                     | 2-letter state that ISSUED the licence. Not the same as `state`, which is where the contractor pulls permits.                                                                                                                                                          |
| `min_permits`                                                                                                                                                                                                                                                          | *OptionalNullable[int]*                                                                                                                                                                                                                                                | :heavy_minus_sign:                                                                                                                                                                                                                                                     | Minimum total permits                                                                                                                                                                                                                                                  |
| `min_score`                                                                                                                                                                                                                                                            | *OptionalNullable[int]*                                                                                                                                                                                                                                                | :heavy_minus_sign:                                                                                                                                                                                                                                                     | Minimum contractor activity score (0-100)                                                                                                                                                                                                                              |
| `sort`                                                                                                                                                                                                                                                                 | *Optional[str]*                                                                                                                                                                                                                                                        | :heavy_minus_sign:                                                                                                                                                                                                                                                     | Sort order: 'score' (default), 'permits', or 'recent'                                                                                                                                                                                                                  |
| `page`                                                                                                                                                                                                                                                                 | *Optional[int]*                                                                                                                                                                                                                                                        | :heavy_minus_sign:                                                                                                                                                                                                                                                     | N/A                                                                                                                                                                                                                                                                    |
| `per_page`                                                                                                                                                                                                                                                             | *Optional[int]*                                                                                                                                                                                                                                                        | :heavy_minus_sign:                                                                                                                                                                                                                                                     | N/A                                                                                                                                                                                                                                                                    |
| `retries`                                                                                                                                                                                                                                                              | [Optional[utils.RetryConfig]](../../models/utils/retryconfig.md)                                                                                                                                                                                                       | :heavy_minus_sign:                                                                                                                                                                                                                                                     | Configuration to override the default retry behavior of the client.                                                                                                                                                                                                    |

### Response

**[models.ContractorSearchResponse](../../models/contractorsearchresponse.md)**

### Errors

| Error Type                     | Status Code                    | Content Type                   |
| ------------------------------ | ------------------------------ | ------------------------------ |
| errors.HTTPValidationError     | 422                            | application/json               |
| errors.ErrorDetail             | 401, 429                       | application/json               |
| errors.PermitstackDefaultError | 4XX, 5XX                       | \*/\*                          |

## get_contractor

Get a contractor's full profile with permit stats.

`phone`, `email` and the street `address` are contractor contact fields gated to the
Developer plan and up (see /v1/billing/plans for current pricing); on free/indie/hobbyist
they return null and `locked_fields` names them. `name`, `license_number`, `specialties`,
`city`/`state`/`zip_code`, and the stats are available on all plans.

Record credits: when there is no active plan entitlement, one credit is charged per returned record, with a one-credit minimum for successful empty data responses. Property responses count their permits. CSV sizing previews cost 0 credits and share the per-key 60/minute request budget. Credit accounts cannot receive owner or contractor contact fields. An empty or expired wallet returns 402 with a pack URL before the data query. Concurrent requests for the same wallet can return 409; retry after one second. A final JSON page may overdraw once; the next purchase first covers that debt. CSV downloads are capped at the remaining credit balance.

### Example Usage

<!-- UsageSnippet language="python" operationID="get_contractor" method="get" path="/v1/contractors/{contractor_id}" -->
```python
import os
from permitstack import Permitstack


with Permitstack(
    api_key=os.getenv("PERMITSTACK_API_KEY"),
) as p_client:

    res = p_client.contractors.get_contractor(contractor_id="d886f7c0-9af0-429f-a2d4-dfe6f2f526ae")

    # Handle response
    print(res)

```

### Parameters

| Parameter                                                           | Type                                                                | Required                                                            | Description                                                         |
| ------------------------------------------------------------------- | ------------------------------------------------------------------- | ------------------------------------------------------------------- | ------------------------------------------------------------------- |
| `contractor_id`                                                     | *str*                                                               | :heavy_check_mark:                                                  | N/A                                                                 |
| `retries`                                                           | [Optional[utils.RetryConfig]](../../models/utils/retryconfig.md)    | :heavy_minus_sign:                                                  | Configuration to override the default retry behavior of the client. |

### Response

**[models.ContractorProfile](../../models/contractorprofile.md)**

### Errors

| Error Type                     | Status Code                    | Content Type                   |
| ------------------------------ | ------------------------------ | ------------------------------ |
| errors.HTTPValidationError     | 422                            | application/json               |
| errors.ErrorDetail             | 401, 429                       | application/json               |
| errors.PermitstackDefaultError | 4XX, 5XX                       | \*/\*                          |

## get_contractor_permits

Search a page of held permit records linked to a contractor. Source coverage,
available names and contractor matching affect results; these records are not
a complete project history or proof of completed work.

Free keys created after the grandfathering cutoff (free_new) see only their recent
window, exactly as on /v1/permits/search and /v1/property/history, and the page is
capped at their tier's max_per_page. Paid and grandfathered (free_legacy) keys see the
held history without that date restriction, subject to pagination and coverage.
The window is stated in the X-PermitStack-Date-Window-*
headers, the same additive signal property history uses.

Record credits: when there is no active plan entitlement, one credit is charged per returned record, with a one-credit minimum for successful empty data responses. Property responses count their permits. CSV sizing previews cost 0 credits and share the per-key 60/minute request budget. Credit accounts cannot receive owner or contractor contact fields. An empty or expired wallet returns 402 with a pack URL before the data query. Concurrent requests for the same wallet can return 409; retry after one second. A final JSON page may overdraw once; the next purchase first covers that debt. CSV downloads are capped at the remaining credit balance.

### Example Usage

<!-- UsageSnippet language="python" operationID="get_contractor_permits" method="get" path="/v1/contractors/{contractor_id}/permits" -->
```python
import os
from permitstack import Permitstack


with Permitstack(
    api_key=os.getenv("PERMITSTACK_API_KEY"),
) as p_client:

    res = p_client.contractors.get_contractor_permits(contractor_id="a9c0dbb7-1080-46cd-85f9-7abfb02d5914", page=1, per_page=25)

    # Handle response
    print(res)

```

### Parameters

| Parameter                                                           | Type                                                                | Required                                                            | Description                                                         |
| ------------------------------------------------------------------- | ------------------------------------------------------------------- | ------------------------------------------------------------------- | ------------------------------------------------------------------- |
| `contractor_id`                                                     | *str*                                                               | :heavy_check_mark:                                                  | N/A                                                                 |
| `page`                                                              | *Optional[int]*                                                     | :heavy_minus_sign:                                                  | N/A                                                                 |
| `per_page`                                                          | *Optional[int]*                                                     | :heavy_minus_sign:                                                  | N/A                                                                 |
| `retries`                                                           | [Optional[utils.RetryConfig]](../../models/utils/retryconfig.md)    | :heavy_minus_sign:                                                  | Configuration to override the default retry behavior of the client. |

### Response

**[Any](../../models/.md)**

### Errors

| Error Type                     | Status Code                    | Content Type                   |
| ------------------------------ | ------------------------------ | ------------------------------ |
| errors.HTTPValidationError     | 422                            | application/json               |
| errors.ErrorDetail             | 401, 429                       | application/json               |
| errors.PermitstackDefaultError | 4XX, 5XX                       | \*/\*                          |