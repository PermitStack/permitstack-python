# Credits

## Overview

Prepaid record credit packs: list the packs and check an account's balance. Packs are bought on the dashboard; without a plan covering the call, one credit is charged per returned record.

### Available Operations

* [packs](#packs) - Packs
* [api_balance](#api_balance) - Api Balance

## packs

Packs

### Example Usage

<!-- UsageSnippet language="python" operationID="packs" method="get" path="/v1/credits/packs" -->
```python
import os
from permitstack import Permitstack


with Permitstack(
    api_key=os.getenv("PERMITSTACK_API_KEY"),
) as p_client:

    res = p_client.credits.packs()

    # Handle response
    print(res)

```

### Parameters

| Parameter                                                           | Type                                                                | Required                                                            | Description                                                         |
| ------------------------------------------------------------------- | ------------------------------------------------------------------- | ------------------------------------------------------------------- | ------------------------------------------------------------------- |
| `retries`                                                           | [Optional[utils.RetryConfig]](../../models/utils/retryconfig.md)    | :heavy_minus_sign:                                                  | Configuration to override the default retry behavior of the client. |

### Response

**[Any](../../models/.md)**

### Errors

| Error Type                     | Status Code                    | Content Type                   |
| ------------------------------ | ------------------------------ | ------------------------------ |
| errors.ErrorDetail             | 401, 429                       | application/json               |
| errors.PermitstackDefaultError | 4XX, 5XX                       | \*/\*                          |

## api_balance

Api Balance

### Example Usage

<!-- UsageSnippet language="python" operationID="api_balance" method="get" path="/v1/credits/balance" -->
```python
import os
from permitstack import Permitstack


with Permitstack(
    api_key=os.getenv("PERMITSTACK_API_KEY"),
) as p_client:

    res = p_client.credits.api_balance()

    # Handle response
    print(res)

```

### Parameters

| Parameter                                                           | Type                                                                | Required                                                            | Description                                                         |
| ------------------------------------------------------------------- | ------------------------------------------------------------------- | ------------------------------------------------------------------- | ------------------------------------------------------------------- |
| `retries`                                                           | [Optional[utils.RetryConfig]](../../models/utils/retryconfig.md)    | :heavy_minus_sign:                                                  | Configuration to override the default retry behavior of the client. |

### Response

**[Any](../../models/.md)**

### Errors

| Error Type                     | Status Code                    | Content Type                   |
| ------------------------------ | ------------------------------ | ------------------------------ |
| errors.ErrorDetail             | 401, 429                       | application/json               |
| errors.PermitstackDefaultError | 4XX, 5XX                       | \*/\*                          |