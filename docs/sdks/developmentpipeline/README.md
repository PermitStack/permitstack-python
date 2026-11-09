# DevelopmentPipeline

## Overview

Planning and zoning cases (rezonings, site plans, plats and subdivisions, variances, conditional and special uses, annexations, planned developments, comprehensive-plan amendments, demolition and historic reviews) with status, hearing and decision dates, address and parcel, plus council, planning-commission and zoning-board decisions with the outcome and roll-call votes, linked to the case and to the permits that followed where we can match them. Each case carries a generated scope summary (type, zoning change, units, acres, square feet, uses); no applicant, owner or other free text from the source is included. /v1/pipeline/coverage works with any API key, so you can check a place before buying. Development pipeline add-on, $29/mo on Developer; included in Business and Scale.

### Available Operations

* [search_cases](#search_cases) - Search Cases
* [search_decisions](#search_decisions) - Search Decisions
* [pipeline_coverage](#pipeline_coverage) - Pipeline Coverage
* [get_case](#get_case) - Get Case

## search_cases

Search planning and zoning cases (rezonings, site plans, plats, variances, conditional /
special uses, annexations, PUDs, comprehensive-plan amendments, demolition and historic
reviews) as cities and counties publish them. Every response lists its sources with their
measured `data_through`. An undated case never matches a date window. Add-on dataset.

### Example Usage

<!-- UsageSnippet language="python" operationID="search_cases" method="get" path="/v1/pipeline/cases/search" -->
```python
import os
from permitstack import Permitstack


with Permitstack(
    api_key=os.getenv("PERMITSTACK_API_KEY"),
) as p_client:

    res = p_client.development_pipeline.search_cases(page=1, per_page=25)

    # Handle response
    print(res)

```

### Parameters

| Parameter                                                                       | Type                                                                            | Required                                                                        | Description                                                                     |
| ------------------------------------------------------------------------------- | ------------------------------------------------------------------------------- | ------------------------------------------------------------------------------- | ------------------------------------------------------------------------------- |
| `city`                                                                          | *OptionalNullable[str]*                                                         | :heavy_minus_sign:                                                              | City name (matches the address city or the issuing jurisdiction)                |
| `state`                                                                         | *OptionalNullable[str]*                                                         | :heavy_minus_sign:                                                              | 2-letter state code                                                             |
| `zip_code`                                                                      | *OptionalNullable[str]*                                                         | :heavy_minus_sign:                                                              | 5-digit ZIP                                                                     |
| `jurisdiction_id`                                                               | *OptionalNullable[str]*                                                         | :heavy_minus_sign:                                                              | A jurisdiction id from /v1/jurisdictions                                        |
| `address`                                                                       | *OptionalNullable[str]*                                                         | :heavy_minus_sign:                                                              | Street address, partial, case-insensitive                                       |
| `parcel`                                                                        | *OptionalNullable[str]*                                                         | :heavy_minus_sign:                                                              | Parcel / APN / folio (formatting ignored)                                       |
| `lat`                                                                           | *OptionalNullable[float]*                                                       | :heavy_minus_sign:                                                              | N/A                                                                             |
| `lng`                                                                           | *OptionalNullable[float]*                                                       | :heavy_minus_sign:                                                              | N/A                                                                             |
| `radius_miles`                                                                  | *OptionalNullable[float]*                                                       | :heavy_minus_sign:                                                              | Radius in miles around lat/lng (default 1)                                      |
| `case_type`                                                                     | [OptionalNullable[models.CaseType]](../../models/casetype.md)                   | :heavy_minus_sign:                                                              | REZONING, SITE_PLAN, SUBDIVISION_PLAT, VARIANCE, CONDITIONAL_USE, ...           |
| `status`                                                                        | [OptionalNullable[models.SearchCasesStatus]](../../models/searchcasesstatus.md) | :heavy_minus_sign:                                                              | Normalised case status                                                          |
| `case_number`                                                                   | *OptionalNullable[str]*                                                         | :heavy_minus_sign:                                                              | The case number as published (formatting ignored)                               |
| `filed_after`                                                                   | [datetime](https://docs.python.org/3/library/datetime.html#datetime-objects)    | :heavy_minus_sign:                                                              | N/A                                                                             |
| `filed_before`                                                                  | [datetime](https://docs.python.org/3/library/datetime.html#datetime-objects)    | :heavy_minus_sign:                                                              | N/A                                                                             |
| `hearing_after`                                                                 | [datetime](https://docs.python.org/3/library/datetime.html#datetime-objects)    | :heavy_minus_sign:                                                              | Hearing on or after (may be in the future)                                      |
| `hearing_before`                                                                | [datetime](https://docs.python.org/3/library/datetime.html#datetime-objects)    | :heavy_minus_sign:                                                              | N/A                                                                             |
| `decided_after`                                                                 | [datetime](https://docs.python.org/3/library/datetime.html#datetime-objects)    | :heavy_minus_sign:                                                              | N/A                                                                             |
| `decided_before`                                                                | [datetime](https://docs.python.org/3/library/datetime.html#datetime-objects)    | :heavy_minus_sign:                                                              | N/A                                                                             |
| `min_units`                                                                     | *OptionalNullable[int]*                                                         | :heavy_minus_sign:                                                              | Dwelling units proposed, at least (the source's structured unit count)          |
| `min_acres`                                                                     | *OptionalNullable[float]*                                                       | :heavy_minus_sign:                                                              | N/A                                                                             |
| `page`                                                                          | *Optional[int]*                                                                 | :heavy_minus_sign:                                                              | N/A                                                                             |
| `per_page`                                                                      | *Optional[int]*                                                                 | :heavy_minus_sign:                                                              | N/A                                                                             |
| `retries`                                                                       | [Optional[utils.RetryConfig]](../../models/utils/retryconfig.md)                | :heavy_minus_sign:                                                              | Configuration to override the default retry behavior of the client.             |

### Response

**[models.CaseSearchResponse](../../models/casesearchresponse.md)**

### Errors

| Error Type                     | Status Code                    | Content Type                   |
| ------------------------------ | ------------------------------ | ------------------------------ |
| errors.HTTPValidationError     | 422                            | application/json               |
| errors.ErrorDetail             | 401, 429                       | application/json               |
| errors.PermitstackDefaultError | 4XX, 5XX                       | \*/\*                          |

## search_decisions

Search council / planning-commission / zoning-board agenda decisions: scope summary, action, pass /
fail and the roll-call tally, with the planning case they concern where we can link it. A
RECOMMENDED_* outcome is a recommending body's, not a final decision. Add-on dataset.

### Example Usage

<!-- UsageSnippet language="python" operationID="search_decisions" method="get" path="/v1/pipeline/decisions/search" -->
```python
import os
from permitstack import Permitstack


with Permitstack(
    api_key=os.getenv("PERMITSTACK_API_KEY"),
) as p_client:

    res = p_client.development_pipeline.search_decisions(land_use="only", page=1, per_page=25)

    # Handle response
    print(res)

```

### Parameters

| Parameter                                                                    | Type                                                                         | Required                                                                     | Description                                                                  |
| ---------------------------------------------------------------------------- | ---------------------------------------------------------------------------- | ---------------------------------------------------------------------------- | ---------------------------------------------------------------------------- |
| `city`                                                                       | *OptionalNullable[str]*                                                      | :heavy_minus_sign:                                                           | City name (matches the address city or the deciding jurisdiction)            |
| `state`                                                                      | *OptionalNullable[str]*                                                      | :heavy_minus_sign:                                                           | 2-letter state code                                                          |
| `jurisdiction_id`                                                            | *OptionalNullable[str]*                                                      | :heavy_minus_sign:                                                           | N/A                                                                          |
| `address`                                                                    | *OptionalNullable[str]*                                                      | :heavy_minus_sign:                                                           | Street address named in the item, partial                                    |
| `body`                                                                       | *OptionalNullable[str]*                                                      | :heavy_minus_sign:                                                           | Deciding body, partial ('Planning Commission', 'Zoning')                     |
| `outcome`                                                                    | [OptionalNullable[models.Outcome]](../../models/outcome.md)                  | :heavy_minus_sign:                                                           | Normalised action: APPROVED, DENIED, RECOMMENDED_APPROVAL, TABLED, ...       |
| `land_use`                                                                   | [Optional[models.LandUse]](../../models/landuse.md)                          | :heavy_minus_sign:                                                           | 'only' (default): land-use items; 'all': every stored item                   |
| `land_use_type`                                                              | [OptionalNullable[models.LandUseType]](../../models/landusetype.md)          | :heavy_minus_sign:                                                           | N/A                                                                          |
| `case_number`                                                                | *OptionalNullable[str]*                                                      | :heavy_minus_sign:                                                           | A case number named in the item (formatting ignored)                         |
| `matter_file`                                                                | *OptionalNullable[str]*                                                      | :heavy_minus_sign:                                                           | The clerk's file number                                                      |
| `linked`                                                                     | *OptionalNullable[bool]*                                                     | :heavy_minus_sign:                                                           | true: only items linked to a planning case we hold                           |
| `meeting_after`                                                              | [datetime](https://docs.python.org/3/library/datetime.html#datetime-objects) | :heavy_minus_sign:                                                           | N/A                                                                          |
| `meeting_before`                                                             | [datetime](https://docs.python.org/3/library/datetime.html#datetime-objects) | :heavy_minus_sign:                                                           | N/A                                                                          |
| `page`                                                                       | *Optional[int]*                                                              | :heavy_minus_sign:                                                           | N/A                                                                          |
| `per_page`                                                                   | *Optional[int]*                                                              | :heavy_minus_sign:                                                           | N/A                                                                          |
| `retries`                                                                    | [Optional[utils.RetryConfig]](../../models/utils/retryconfig.md)             | :heavy_minus_sign:                                                           | Configuration to override the default retry behavior of the client.          |

### Response

**[models.DecisionSearchResponse](../../models/decisionsearchresponse.md)**

### Errors

| Error Type                     | Status Code                    | Content Type                   |
| ------------------------------ | ------------------------------ | ------------------------------ |
| errors.HTTPValidationError     | 422                            | application/json               |
| errors.ErrorDetail             | 401, 429                       | application/json               |
| errors.PermitstackDefaultError | 4XX, 5XX                       | \*/\*                          |

## pipeline_coverage

Which places we hold planning cases and decisions for, how current and how complete.
UNGATED after launch (any key), so a buyer can check before adding the dataset; before launch
it answers the internal tiers only. One row per (source, place). Decision `records` count
land-use items only (what a default search returns).

### Example Usage

<!-- UsageSnippet language="python" operationID="pipeline_coverage" method="get" path="/v1/pipeline/coverage" -->
```python
import os
from permitstack import Permitstack


with Permitstack(
    api_key=os.getenv("PERMITSTACK_API_KEY"),
) as p_client:

    res = p_client.development_pipeline.pipeline_coverage(dataset="all")

    # Handle response
    print(res)

```

### Parameters

| Parameter                                                           | Type                                                                | Required                                                            | Description                                                         |
| ------------------------------------------------------------------- | ------------------------------------------------------------------- | ------------------------------------------------------------------- | ------------------------------------------------------------------- |
| `state`                                                             | *OptionalNullable[str]*                                             | :heavy_minus_sign:                                                  | 2-letter state code                                                 |
| `dataset`                                                           | [Optional[models.Dataset]](../../models/dataset.md)                 | :heavy_minus_sign:                                                  | N/A                                                                 |
| `retries`                                                           | [Optional[utils.RetryConfig]](../../models/utils/retryconfig.md)    | :heavy_minus_sign:                                                  | Configuration to override the default retry behavior of the client. |

### Response

**[Any](../../models/.md)**

### Errors

| Error Type                     | Status Code                    | Content Type                   |
| ------------------------------ | ------------------------------ | ------------------------------ |
| errors.HTTPValidationError     | 422                            | application/json               |
| errors.ErrorDetail             | 401, 429                       | application/json               |
| errors.PermitstackDefaultError | 4XX, 5XX                       | \*/\*                          |

## get_case

One planning case with the meeting decisions linked to it (newest first, up to 100) and
the building permits on the SAME SITE in the case's window (same parcel, or the exact street
address when the case has no usable parcel; filed from the case's filing date to five years
after its decision; up to 100, `permits_total` says how many exist). A linked permit is on the
same site at the right time -- not necessarily issued under this case. Links are computed:
`link_method` / `confidence` say how each was made. A case whose source says its location is
confidential carries no address, parcel or point and no permit links.

### Example Usage

<!-- UsageSnippet language="python" operationID="get_case" method="get" path="/v1/pipeline/cases/{case_id}" -->
```python
import os
from permitstack import Permitstack


with Permitstack(
    api_key=os.getenv("PERMITSTACK_API_KEY"),
) as p_client:

    res = p_client.development_pipeline.get_case(case_id="23362885-fdaf-413b-bb16-070e23f7c58e")

    # Handle response
    print(res)

```

### Parameters

| Parameter                                                           | Type                                                                | Required                                                            | Description                                                         |
| ------------------------------------------------------------------- | ------------------------------------------------------------------- | ------------------------------------------------------------------- | ------------------------------------------------------------------- |
| `case_id`                                                           | *str*                                                               | :heavy_check_mark:                                                  | N/A                                                                 |
| `retries`                                                           | [Optional[utils.RetryConfig]](../../models/utils/retryconfig.md)    | :heavy_minus_sign:                                                  | Configuration to override the default retry behavior of the client. |

### Response

**[models.CaseDetail](../../models/casedetail.md)**

### Errors

| Error Type                     | Status Code                    | Content Type                   |
| ------------------------------ | ------------------------------ | ------------------------------ |
| errors.HTTPValidationError     | 422                            | application/json               |
| errors.ErrorDetail             | 401, 429                       | application/json               |
| errors.PermitstackDefaultError | 4XX, 5XX                       | \*/\*                          |