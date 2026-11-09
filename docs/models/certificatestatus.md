# CertificateStatus

Default: issued + expired (both were issued). 'pending' = CO applications not yet issued.

## Example Usage

```python
from permitstack.models import CertificateStatus
value: CertificateStatus = "issued"
```


## Values

- `"issued"`
- `"expired"`
- `"pending"`
- `"void"`
- `"unknown"`
- `"all"`
