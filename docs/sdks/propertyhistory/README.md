# PropertyHistory

## Overview

Get permit history for a specific address

### Available Operations

* [get_property_history](#get_property_history) - Get Property History
* [get_property_by_parcel](#get_property_by_parcel) - Get Property By Parcel

## get_property_history

Held permit history and a derived profile for an address.

Searches stored permit addresses using the supplied address and optional
`city`/`state`/`zip` filters. Results depend on source coverage, address
matching and the plan's history window. Follow pagination for permit records;
`truncated` identifies capped contractor and jurisdiction profile lists.

Category and date signals describe matching permit records. Date signals
prefer issue date, then filing date, then completion date where available;
they do not verify installation, replacement or current property condition.

No matching records returns `found: false` with an empty profile (HTTP 200).
Inspect the coverage block and capture note. A miss is not proof that no
permit or work exists, even where a source is current.

Record credits: when there is no active plan entitlement, one credit is charged per returned record, with a one-credit minimum for successful empty data responses. Property responses count their permits. CSV sizing previews cost 0 credits and share the per-key 60/minute request budget. Credit accounts cannot receive owner or contractor contact fields. An empty or expired wallet returns 402 with a pack URL before the data query. Concurrent requests for the same wallet can return 409; retry after one second. A final JSON page may overdraw once; the next purchase first covers that debt. CSV downloads are capped at the remaining credit balance.

### Example Usage

<!-- UsageSnippet language="python" operationID="get_property_history" method="get" path="/v1/property/history" -->
```python
import os
from permitstack import Permitstack


with Permitstack(
    api_key=os.getenv("PERMITSTACK_API_KEY"),
) as p_client:

    res = p_client.property_history.get_property_history(address="356 Von Bypass", page=1, per_page=50)

    # Handle response
    print(res)

```

### Parameters

| Parameter                                                           | Type                                                                | Required                                                            | Description                                                         |
| ------------------------------------------------------------------- | ------------------------------------------------------------------- | ------------------------------------------------------------------- | ------------------------------------------------------------------- |
| `address`                                                           | *str*                                                               | :heavy_check_mark:                                                  | Street address to look up (e.g. '123 Main St')                      |
| `city`                                                              | *OptionalNullable[str]*                                             | :heavy_minus_sign:                                                  | Optional city to disambiguate identical street addresses            |
| `state`                                                             | *OptionalNullable[str]*                                             | :heavy_minus_sign:                                                  | Optional 2-letter state code                                        |
| `zip`                                                               | *OptionalNullable[str]*                                             | :heavy_minus_sign:                                                  | Optional ZIP (prefix-matched)                                       |
| `page`                                                              | *Optional[int]*                                                     | :heavy_minus_sign:                                                  | N/A                                                                 |
| `per_page`                                                          | *Optional[int]*                                                     | :heavy_minus_sign:                                                  | N/A                                                                 |
| `limit`                                                             | *OptionalNullable[int]*                                             | :heavy_minus_sign:                                                  | Alias of per_page.                                                  |
| `retries`                                                           | [Optional[utils.RetryConfig]](../../models/utils/retryconfig.md)    | :heavy_minus_sign:                                                  | Configuration to override the default retry behavior of the client. |

### Response

**[models.PropertyHistoryResponse](../../models/propertyhistoryresponse.md)**

### Errors

| Error Type                     | Status Code                    | Content Type                   |
| ------------------------------ | ------------------------------ | ------------------------------ |
| errors.HTTPValidationError     | 422                            | application/json               |
| errors.ErrorDetail             | 401, 429                       | application/json               |
| errors.PermitstackDefaultError | 4XX, 5XX                       | \*/\*                          |

## get_property_by_parcel

Held permit history and a derived profile for a parcel / APN.

Searches stored parcel identifiers with supported formatting normalization.
Pass `state` to narrow reused parcel numbers. Missing or inconsistent source
identifiers can prevent a match; use /property/history by address as another
lookup. Review `distinct_addresses` and `fan_out_warning` for multi-address
parcels before treating a profile as one property.

Results depend on coverage, matching and the plan's history window. Permit
records are paginated; `truncated` identifies capped contractor and jurisdiction
profile lists. Date signals prefer issue date, then filing date, then completion
date where available. They are permit-date proxies, not verified installation,
replacement or present-condition evidence.

No matching records returns `found: false` (HTTP 200). Inspect the coverage
block and capture note; a miss does not establish that no permit or work exists.

Record credits: when there is no active plan entitlement, one credit is charged per returned record, with a one-credit minimum for successful empty data responses. Property responses count their permits. CSV sizing previews cost 0 credits and share the per-key 60/minute request budget. Credit accounts cannot receive owner or contractor contact fields. An empty or expired wallet returns 402 with a pack URL before the data query. Concurrent requests for the same wallet can return 409; retry after one second. A final JSON page may overdraw once; the next purchase first covers that debt. CSV downloads are capped at the remaining credit balance.

### Example Usage

<!-- UsageSnippet language="python" operationID="get_property_by_parcel" method="get" path="/v1/property/by-parcel" -->
```python
import os
from permitstack import Permitstack


with Permitstack(
    api_key=os.getenv("PERMITSTACK_API_KEY"),
) as p_client:

    res = p_client.property_history.get_property_by_parcel(parcel="<value>", page=1, per_page=50)

    # Handle response
    print(res)

```

### Parameters

| Parameter                                                                                                    | Type                                                                                                         | Required                                                                                                     | Description                                                                                                  |
| ------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------ |
| `parcel`                                                                                                     | *str*                                                                                                        | :heavy_check_mark:                                                                                           | Parcel number / APN / folio. Formatting is ignored  -  dashes, dots and spaces are stripped before matching. |
| `state`                                                                                                      | *OptionalNullable[str]*                                                                                      | :heavy_minus_sign:                                                                                           | Optional 2-letter state to disambiguate the same parcel number across counties                               |
| `page`                                                                                                       | *Optional[int]*                                                                                              | :heavy_minus_sign:                                                                                           | N/A                                                                                                          |
| `per_page`                                                                                                   | *Optional[int]*                                                                                              | :heavy_minus_sign:                                                                                           | N/A                                                                                                          |
| `limit`                                                                                                      | *OptionalNullable[int]*                                                                                      | :heavy_minus_sign:                                                                                           | Alias of per_page.                                                                                           |
| `retries`                                                                                                    | [Optional[utils.RetryConfig]](../../models/utils/retryconfig.md)                                             | :heavy_minus_sign:                                                                                           | Configuration to override the default retry behavior of the client.                                          |

### Response

**[models.PropertyHistoryResponse](../../models/propertyhistoryresponse.md)**

### Errors

| Error Type                     | Status Code                    | Content Type                   |
| ------------------------------ | ------------------------------ | ------------------------------ |
| errors.HTTPValidationError     | 422                            | application/json               |
| errors.ErrorDetail             | 401, 429                       | application/json               |
| errors.PermitstackDefaultError | 4XX, 5XX                       | \*/\*                          |