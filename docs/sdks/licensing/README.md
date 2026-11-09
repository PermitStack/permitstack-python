# Licensing

## Overview

Contractor licence records as public state licence boards publish them: licence number, type, class, status and dates. Look one up by number and state, or list the licences linked to a contractor. Contractor licensing add-on, $19/mo on Developer; included in Business and Scale. Bond, liability insurance, workers' comp and discipline fields need Contractor licensing Pro (only some boards publish them): Contractor licensing Pro add-on, $29/mo on Developer or Business; included in Scale. No phone, email or street address is returned here.

### Available Operations

* [get_contractor_licenses](#get_contractor_licenses) - Get Contractor Licenses
* [lookup_license](#lookup_license) - Lookup License

## get_contractor_licenses

Licences the public licence boards publish for one contractor.

A licence is linked by the contractor's licence number in the board's issuing state (the
names must also agree -- licence-number spaces collide across boards -- except in
Washington L&I's roster, where a number on one row is enough), or by the contractor's exact
normalised name in its state where that name is unique in the board's roster. A
registration (record_kind "registration") is linked by name only. No fuzzy matching. Bond,
insurance, workers' comp and discipline are Licensing Pro fields. Contact data is not part
of this dataset.

### Example Usage

<!-- UsageSnippet language="python" operationID="get_contractor_licenses" method="get" path="/v1/contractors/{contractor_id}/licenses" -->
```python
import os
from permitstack import Permitstack


with Permitstack(
    api_key=os.getenv("PERMITSTACK_API_KEY"),
) as p_client:

    res = p_client.licensing.get_contractor_licenses(contractor_id="28b5de10-36f3-4baa-b1ce-fa0fe084b89f")

    # Handle response
    print(res)

```

### Parameters

| Parameter                                                           | Type                                                                | Required                                                            | Description                                                         |
| ------------------------------------------------------------------- | ------------------------------------------------------------------- | ------------------------------------------------------------------- | ------------------------------------------------------------------- |
| `contractor_id`                                                     | *str*                                                               | :heavy_check_mark:                                                  | N/A                                                                 |
| `retries`                                                           | [Optional[utils.RetryConfig]](../../models/utils/retryconfig.md)    | :heavy_minus_sign:                                                  | Configuration to override the default retry behavior of the client. |

### Response

**[models.ContractorLicensesResponse](../../models/contractorlicensesresponse.md)**

### Errors

| Error Type                     | Status Code                    | Content Type                   |
| ------------------------------ | ------------------------------ | ------------------------------ |
| errors.FeatureLockedError      | 403                            | application/json               |
| errors.HTTPValidationError     | 422                            | application/json               |
| errors.ErrorDetail             | 401, 429                       | application/json               |
| errors.PermitstackDefaultError | 4XX, 5XX                       | \*/\*                          |

## lookup_license

One licence number in one issuing state, as every roster we hold for that state
publishes it, plus the contractors in our permit data carrying that licence number.

### Example Usage

<!-- UsageSnippet language="python" operationID="lookup_license" method="get" path="/v1/licenses/lookup" -->
```python
import os
from permitstack import Permitstack


with Permitstack(
    api_key=os.getenv("PERMITSTACK_API_KEY"),
) as p_client:

    res = p_client.licensing.lookup_license(license_number="<value>", state="Louisiana")

    # Handle response
    print(res)

```

### Parameters

| Parameter                                                           | Type                                                                | Required                                                            | Description                                                         |
| ------------------------------------------------------------------- | ------------------------------------------------------------------- | ------------------------------------------------------------------- | ------------------------------------------------------------------- |
| `license_number`                                                    | *str*                                                               | :heavy_check_mark:                                                  | Licence number as issued (spaces, dashes and case are ignored)      |
| `state`                                                             | *str*                                                               | :heavy_check_mark:                                                  | 2-letter issuing state                                              |
| `retries`                                                           | [Optional[utils.RetryConfig]](../../models/utils/retryconfig.md)    | :heavy_minus_sign:                                                  | Configuration to override the default retry behavior of the client. |

### Response

**[models.LicenseLookupResponse](../../models/licenselookupresponse.md)**

### Errors

| Error Type                     | Status Code                    | Content Type                   |
| ------------------------------ | ------------------------------ | ------------------------------ |
| errors.FeatureLockedError      | 403                            | application/json               |
| errors.HTTPValidationError     | 422                            | application/json               |
| errors.ErrorDetail             | 401, 429                       | application/json               |
| errors.PermitstackDefaultError | 4XX, 5XX                       | \*/\*                          |