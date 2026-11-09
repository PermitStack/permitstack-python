# Inspections

## Overview

Building inspections as cities and counties publish them: inspection type, result (pass, fail, partial, cancelled, scheduled), dates and inspector, linked to the permit we hold where the permit number matches. /v1/inspections/coverage works with any API key, so you can check a place before buying. Inspector comments are not included. Building inspections add-on, $19/mo on Developer or Business; included in Scale.

### Available Operations

* [search_inspections](#search_inspections) - Search Inspections
* [inspection_coverage](#inspection_coverage) - Inspection Coverage
* [get_permit_inspections](#get_permit_inspections) - Get Permit Inspections

## search_inspections

Search building inspections: type, result and dates as the city publishes them, linked to
the permit we hold where the permit number matches. Newest first (inspection_date, then id);
inspections scheduled for a future date are left out unless upcoming=include|only (or
result=SCHEDULED). Inspector names are not returned. Every response lists the sources it drew
from with their measured `data_through`. Add-on dataset.

### Example Usage

<!-- UsageSnippet language="python" operationID="search_inspections" method="get" path="/v1/inspections/search" -->
```python
import os
from permitstack import Permitstack


with Permitstack(
    api_key=os.getenv("PERMITSTACK_API_KEY"),
) as p_client:

    res = p_client.inspections.search_inspections(final_only=False, summaries="exclude", scope="permit", page=1, per_page=25)

    # Handle response
    print(res)

```

### Parameters

| Parameter                                                                                                                                         | Type                                                                                                                                              | Required                                                                                                                                          | Description                                                                                                                                       |
| ------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------- |
| `permit_id`                                                                                                                                       | *OptionalNullable[str]*                                                                                                                           | :heavy_minus_sign:                                                                                                                                | A permit id from /v1/permits                                                                                                                      |
| `permit_number`                                                                                                                                   | *OptionalNullable[str]*                                                                                                                           | :heavy_minus_sign:                                                                                                                                | The permit number, as the city publishes it or as /v1/permits returns it                                                                          |
| `jurisdiction_id`                                                                                                                                 | *OptionalNullable[str]*                                                                                                                           | :heavy_minus_sign:                                                                                                                                | A jurisdiction id from /v1/jurisdictions (narrows permit_number)                                                                                  |
| `city`                                                                                                                                            | *OptionalNullable[str]*                                                                                                                           | :heavy_minus_sign:                                                                                                                                | City name (matches the address city or the issuing jurisdiction)                                                                                  |
| `state`                                                                                                                                           | *OptionalNullable[str]*                                                                                                                           | :heavy_minus_sign:                                                                                                                                | 2-letter state code                                                                                                                               |
| `zip_code`                                                                                                                                        | *OptionalNullable[str]*                                                                                                                           | :heavy_minus_sign:                                                                                                                                | 5-digit ZIP                                                                                                                                       |
| `address`                                                                                                                                         | *OptionalNullable[str]*                                                                                                                           | :heavy_minus_sign:                                                                                                                                | Street address, partial, case-insensitive                                                                                                         |
| `parcel`                                                                                                                                          | *OptionalNullable[str]*                                                                                                                           | :heavy_minus_sign:                                                                                                                                | Parcel / APN / folio (formatting ignored)                                                                                                         |
| `date_after`                                                                                                                                      | [datetime](https://docs.python.org/3/library/datetime.html#datetime-objects)                                                                      | :heavy_minus_sign:                                                                                                                                | inspection_date on or after (undated inspections never match)                                                                                     |
| `date_before`                                                                                                                                     | [datetime](https://docs.python.org/3/library/datetime.html#datetime-objects)                                                                      | :heavy_minus_sign:                                                                                                                                | inspection_date on or before                                                                                                                      |
| `result`                                                                                                                                          | [OptionalNullable[models.SearchInspectionsResult]](../../models/searchinspectionsresult.md)                                                       | :heavy_minus_sign:                                                                                                                                | PASS, FAIL, PARTIAL, CANCELLED, SCHEDULED or OTHER                                                                                                |
| `inspection_type`                                                                                                                                 | [OptionalNullable[models.InspectionType]](../../models/inspectiontype.md)                                                                         | :heavy_minus_sign:                                                                                                                                | Normalised inspection type, e.g. FRAMING, ROUGH, FINAL                                                                                            |
| `trade`                                                                                                                                           | [OptionalNullable[models.Trade]](../../models/trade.md)                                                                                           | :heavy_minus_sign:                                                                                                                                | N/A                                                                                                                                               |
| `final_only`                                                                                                                                      | *Optional[bool]*                                                                                                                                  | :heavy_minus_sign:                                                                                                                                | Only final / certificate-of-occupancy inspections                                                                                                 |
| `summaries`                                                                                                                                       | [Optional[models.SearchInspectionsSummaries]](../../models/searchinspectionssummaries.md)                                                         | :heavy_minus_sign:                                                                                                                                | 'Last inspection' summaries copied from permit records (not inspection logs). Default exclude.                                                    |
| `scope`                                                                                                                                           | [Optional[models.Scope]](../../models/scope.md)                                                                                                   | :heavy_minus_sign:                                                                                                                                | permit (default): inspections of permitted work. existing / occupancy: occupancy inspections of existing buildings that no permit asked for; all. |
| `upcoming`                                                                                                                                        | [OptionalNullable[models.SearchInspectionsUpcoming]](../../models/searchinspectionsupcoming.md)                                                   | :heavy_minus_sign:                                                                                                                                | Future-dated (still scheduled) inspections: exclude (the default, except with result=SCHEDULED), include, or only (soonest first).                |
| `page`                                                                                                                                            | *Optional[int]*                                                                                                                                   | :heavy_minus_sign:                                                                                                                                | N/A                                                                                                                                               |
| `per_page`                                                                                                                                        | *Optional[int]*                                                                                                                                   | :heavy_minus_sign:                                                                                                                                | N/A                                                                                                                                               |
| `retries`                                                                                                                                         | [Optional[utils.RetryConfig]](../../models/utils/retryconfig.md)                                                                                  | :heavy_minus_sign:                                                                                                                                | Configuration to override the default retry behavior of the client.                                                                               |

### Response

**[models.InspectionSearchResponse](../../models/inspectionsearchresponse.md)**

### Errors

| Error Type                     | Status Code                    | Content Type                   |
| ------------------------------ | ------------------------------ | ------------------------------ |
| errors.HTTPValidationError     | 422                            | application/json               |
| errors.ErrorDetail             | 401, 429                       | application/json               |
| errors.PermitstackDefaultError | 4XX, 5XX                       | \*/\*                          |

## inspection_coverage

Which places we hold inspections for, how current and how complete. UNGATED after launch
(any key), so a buyer can check before adding the dataset; before launch it answers the
internal tiers only, like every route here. One row per (source, place). `records` counts
inspection-log rows (summaries excluded); `result_records` those with a PASS / FAIL / PARTIAL
outcome; `linked_records` those linked to a permit we hold. `scope` = permit (inspections of
permitted work) or existing_structure (inspections of existing buildings: search them with
scope=existing).

### Example Usage

<!-- UsageSnippet language="python" operationID="inspection_coverage" method="get" path="/v1/inspections/coverage" -->
```python
import os
from permitstack import Permitstack


with Permitstack(
    api_key=os.getenv("PERMITSTACK_API_KEY"),
) as p_client:

    res = p_client.inspections.inspection_coverage()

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

## get_permit_inspections

One permit's inspections, newest first (future-dated scheduled ones only with
upcoming=include|only or result=SCHEDULED). 404 when the permit does not exist (the same
answer /v1/permits/{id} gives); an existing permit with no inspection held answers an empty
list, and `sources` is empty -- we hold no inspection feed that names it.

### Example Usage

<!-- UsageSnippet language="python" operationID="get_permit_inspections" method="get" path="/v1/permits/{permit_id}/inspections" -->
```python
import os
from permitstack import Permitstack


with Permitstack(
    api_key=os.getenv("PERMITSTACK_API_KEY"),
) as p_client:

    res = p_client.inspections.get_permit_inspections(permit_id="d823445a-b89d-4d56-9426-f64ca89ed3d6", summaries="exclude", page=1, per_page=100)

    # Handle response
    print(res)

```

### Parameters

| Parameter                                                                                                                          | Type                                                                                                                               | Required                                                                                                                           | Description                                                                                                                        |
| ---------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------- |
| `permit_id`                                                                                                                        | *str*                                                                                                                              | :heavy_check_mark:                                                                                                                 | N/A                                                                                                                                |
| `result`                                                                                                                           | [OptionalNullable[models.GetPermitInspectionsResult]](../../models/getpermitinspectionsresult.md)                                  | :heavy_minus_sign:                                                                                                                 | N/A                                                                                                                                |
| `summaries`                                                                                                                        | [Optional[models.GetPermitInspectionsSummaries]](../../models/getpermitinspectionssummaries.md)                                    | :heavy_minus_sign:                                                                                                                 | N/A                                                                                                                                |
| `upcoming`                                                                                                                         | [OptionalNullable[models.GetPermitInspectionsUpcoming]](../../models/getpermitinspectionsupcoming.md)                              | :heavy_minus_sign:                                                                                                                 | Future-dated (still scheduled) inspections: exclude (the default, except with result=SCHEDULED), include, or only (soonest first). |
| `page`                                                                                                                             | *Optional[int]*                                                                                                                    | :heavy_minus_sign:                                                                                                                 | N/A                                                                                                                                |
| `per_page`                                                                                                                         | *Optional[int]*                                                                                                                    | :heavy_minus_sign:                                                                                                                 | N/A                                                                                                                                |
| `retries`                                                                                                                          | [Optional[utils.RetryConfig]](../../models/utils/retryconfig.md)                                                                   | :heavy_minus_sign:                                                                                                                 | Configuration to override the default retry behavior of the client.                                                                |

### Response

**[models.PermitInspectionsResponse](../../models/permitinspectionsresponse.md)**

### Errors

| Error Type                     | Status Code                    | Content Type                   |
| ------------------------------ | ------------------------------ | ------------------------------ |
| errors.HTTPValidationError     | 422                            | application/json               |
| errors.ErrorDetail             | 401, 429                       | application/json               |
| errors.PermitstackDefaultError | 4XX, 5XX                       | \*/\*                          |