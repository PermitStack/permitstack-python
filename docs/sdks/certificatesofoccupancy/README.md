# CertificatesOfOccupancy

## Overview

Certificates of occupancy as cities, counties and state agencies publish them: certificate number, type, status and date, address, parcel, occupancy class, units and the linked permit where we hold it. /v1/certificates/coverage works with any API key, so you can check a place before buying. Certificates of occupancy add-on, $29/mo on Developer; included in Business and Scale.

### Available Operations

* [search_certificates](#search_certificates) - Search Certificates
* [certificate_coverage](#certificate_coverage) - Certificate Coverage
* [get_certificate](#get_certificate) - Get Certificate

## search_certificates

Search certificates of occupancy (and, with kind=completion, certificates of completion).

Each result carries `co_date_basis`, which says what its date means, and every response lists
the sources it drew from with their measured `data_through`, `dated_share` and (where the
source publishes a total) `completeness`. Add-on dataset: included in Business and Scale,
available as an add-on on Developer.

### Example Usage

<!-- UsageSnippet language="python" operationID="search_certificates" method="get" path="/v1/certificates/search" -->
```python
import os
from permitstack import Permitstack


with Permitstack(
    api_key=os.getenv("PERMITSTACK_API_KEY"),
) as p_client:

    res = p_client.certificates_of_occupancy.search_certificates(kind="occupancy", renewals="exclude", page=1, per_page=25)

    # Handle response
    print(res)

```

### Parameters

| Parameter                                                                                                                                                                                                                                | Type                                                                                                                                                                                                                                     | Required                                                                                                                                                                                                                                 | Description                                                                                                                                                                                                                              |
| ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `city`                                                                                                                                                                                                                                   | *OptionalNullable[str]*                                                                                                                                                                                                                  | :heavy_minus_sign:                                                                                                                                                                                                                       | City name (matches the address city or the issuing jurisdiction)                                                                                                                                                                         |
| `state`                                                                                                                                                                                                                                  | *OptionalNullable[str]*                                                                                                                                                                                                                  | :heavy_minus_sign:                                                                                                                                                                                                                       | 2-letter state code                                                                                                                                                                                                                      |
| `zip_code`                                                                                                                                                                                                                               | *OptionalNullable[str]*                                                                                                                                                                                                                  | :heavy_minus_sign:                                                                                                                                                                                                                       | 5-digit ZIP                                                                                                                                                                                                                              |
| `jurisdiction_id`                                                                                                                                                                                                                        | *OptionalNullable[str]*                                                                                                                                                                                                                  | :heavy_minus_sign:                                                                                                                                                                                                                       | A jurisdiction id from /v1/jurisdictions                                                                                                                                                                                                 |
| `address`                                                                                                                                                                                                                                | *OptionalNullable[str]*                                                                                                                                                                                                                  | :heavy_minus_sign:                                                                                                                                                                                                                       | Street address, partial, case-insensitive                                                                                                                                                                                                |
| `parcel`                                                                                                                                                                                                                                 | *OptionalNullable[str]*                                                                                                                                                                                                                  | :heavy_minus_sign:                                                                                                                                                                                                                       | Parcel / APN / folio / BBL (formatting ignored)                                                                                                                                                                                          |
| `lat`                                                                                                                                                                                                                                    | *OptionalNullable[float]*                                                                                                                                                                                                                | :heavy_minus_sign:                                                                                                                                                                                                                       | N/A                                                                                                                                                                                                                                      |
| `lng`                                                                                                                                                                                                                                    | *OptionalNullable[float]*                                                                                                                                                                                                                | :heavy_minus_sign:                                                                                                                                                                                                                       | N/A                                                                                                                                                                                                                                      |
| `radius_miles`                                                                                                                                                                                                                           | *OptionalNullable[float]*                                                                                                                                                                                                                | :heavy_minus_sign:                                                                                                                                                                                                                       | Radius in miles around lat/lng (default 1)                                                                                                                                                                                               |
| `kind`                                                                                                                                                                                                                                   | [Optional[models.Kind]](../../models/kind.md)                                                                                                                                                                                            | :heavy_minus_sign:                                                                                                                                                                                                                       | 'occupancy' (default), 'completion' (certificates of completion: close-outs of work that creates no occupancy, e.g. roofs, pools), or 'all'                                                                                              |
| `co_type`                                                                                                                                                                                                                                | [OptionalNullable[models.CoType]](../../models/cotype.md)                                                                                                                                                                                | :heavy_minus_sign:                                                                                                                                                                                                                       | 'change' = re-issued for an existing building's new owner, use or occupant load; 'revision' = a revised certificate. Neither certifies new units: their dwelling units are in units_existing, so min_units counts newly certified units. |
| `certificate_status`                                                                                                                                                                                                                     | [OptionalNullable[models.CertificateStatus]](../../models/certificatestatus.md)                                                                                                                                                          | :heavy_minus_sign:                                                                                                                                                                                                                       | Default: issued + expired (both were issued). 'pending' = CO applications not yet issued.                                                                                                                                                |
| `renewals`                                                                                                                                                                                                                               | [Optional[models.Renewals]](../../models/renewals.md)                                                                                                                                                                                    | :heavy_minus_sign:                                                                                                                                                                                                                       | Temporary-certificate RENEWALS (NYC re-issues a TCO every 90 days). Default 'exclude': finals and first-time TCOs only.                                                                                                                  |
| `issued_after`                                                                                                                                                                                                                           | [datetime](https://docs.python.org/3/library/datetime.html#datetime-objects)                                                                                                                                                             | :heavy_minus_sign:                                                                                                                                                                                                                       | CO date on or after (undated certificates never match)                                                                                                                                                                                   |
| `issued_before`                                                                                                                                                                                                                          | [datetime](https://docs.python.org/3/library/datetime.html#datetime-objects)                                                                                                                                                             | :heavy_minus_sign:                                                                                                                                                                                                                       | CO date on or before                                                                                                                                                                                                                     |
| `min_units`                                                                                                                                                                                                                              | *OptionalNullable[int]*                                                                                                                                                                                                                  | :heavy_minus_sign:                                                                                                                                                                                                                       | Newly certified dwelling units on or above (units_existing is not counted)                                                                                                                                                               |
| `occupancy_class`                                                                                                                                                                                                                        | *OptionalNullable[str]*                                                                                                                                                                                                                  | :heavy_minus_sign:                                                                                                                                                                                                                       | Building-code occupancy group as published, e.g. R-3, B                                                                                                                                                                                  |
| `permit_number`                                                                                                                                                                                                                          | *OptionalNullable[str]*                                                                                                                                                                                                                  | :heavy_minus_sign:                                                                                                                                                                                                                       | The building permit the certificate was issued on                                                                                                                                                                                        |
| `co_number`                                                                                                                                                                                                                              | *OptionalNullable[str]*                                                                                                                                                                                                                  | :heavy_minus_sign:                                                                                                                                                                                                                       | N/A                                                                                                                                                                                                                                      |
| `page`                                                                                                                                                                                                                                   | *Optional[int]*                                                                                                                                                                                                                          | :heavy_minus_sign:                                                                                                                                                                                                                       | N/A                                                                                                                                                                                                                                      |
| `per_page`                                                                                                                                                                                                                               | *Optional[int]*                                                                                                                                                                                                                          | :heavy_minus_sign:                                                                                                                                                                                                                       | N/A                                                                                                                                                                                                                                      |
| `retries`                                                                                                                                                                                                                                | [Optional[utils.RetryConfig]](../../models/utils/retryconfig.md)                                                                                                                                                                         | :heavy_minus_sign:                                                                                                                                                                                                                       | Configuration to override the default retry behavior of the client.                                                                                                                                                                      |

### Response

**[models.CertificateSearchResponse](../../models/certificatesearchresponse.md)**

### Errors

| Error Type                     | Status Code                    | Content Type                   |
| ------------------------------ | ------------------------------ | ------------------------------ |
| errors.HTTPValidationError     | 422                            | application/json               |
| errors.ErrorDetail             | 401, 429                       | application/json               |
| errors.PermitstackDefaultError | 4XX, 5XX                       | \*/\*                          |

## certificate_coverage

Which places we hold certificates for, and how current each is. Any API key can call it,
so a buyer can check a city before adding the dataset, like /v1/jurisdictions.

One row per (source, place); a statewide source (CA HCD) lists each city and county it
reports for, plus one `(no city published)` row per state for its lines that name no city
(reachable with `state=`, not `city=`). `records` counts canonical issued certificates of
occupancy, renewals excluded: exactly what a default search returns, and `data_through` /
`freshness` describe those same certificates. `completion_records`,
`completion_data_through` and `completion_freshness` describe certificates of completion
(kind=completion) on their own. `data_status` says whether the source still publishes
(active / historical_archive / frozen); for a permits-derived source,
`source_data_through` is the newest record of the permits feed the certificates come from,
which bounds an undated source's currency.

### Example Usage

<!-- UsageSnippet language="python" operationID="certificate_coverage" method="get" path="/v1/certificates/coverage" -->
```python
import os
from permitstack import Permitstack


with Permitstack(
    api_key=os.getenv("PERMITSTACK_API_KEY"),
) as p_client:

    res = p_client.certificates_of_occupancy.certificate_coverage()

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

## get_certificate

One certificate. Unstructured source_record is withheld. A non-canonical id (a duplicate of
another source's row) answers with the canonical one, so a stored id never dead-ends.

### Example Usage

<!-- UsageSnippet language="python" operationID="get_certificate" method="get" path="/v1/certificates/{certificate_id}" -->
```python
import os
from permitstack import Permitstack


with Permitstack(
    api_key=os.getenv("PERMITSTACK_API_KEY"),
) as p_client:

    res = p_client.certificates_of_occupancy.get_certificate(certificate_id="bfe3704a-1b15-4849-bec8-f42d46a61857")

    # Handle response
    print(res)

```

### Parameters

| Parameter                                                           | Type                                                                | Required                                                            | Description                                                         |
| ------------------------------------------------------------------- | ------------------------------------------------------------------- | ------------------------------------------------------------------- | ------------------------------------------------------------------- |
| `certificate_id`                                                    | *str*                                                               | :heavy_check_mark:                                                  | N/A                                                                 |
| `retries`                                                           | [Optional[utils.RetryConfig]](../../models/utils/retryconfig.md)    | :heavy_minus_sign:                                                  | Configuration to override the default retry behavior of the client. |

### Response

**[models.CertificateDetail](../../models/certificatedetail.md)**

### Errors

| Error Type                     | Status Code                    | Content Type                   |
| ------------------------------ | ------------------------------ | ------------------------------ |
| errors.HTTPValidationError     | 422                            | application/json               |
| errors.ErrorDetail             | 401, 429                       | application/json               |
| errors.PermitstackDefaultError | 4XX, 5XX                       | \*/\*                          |