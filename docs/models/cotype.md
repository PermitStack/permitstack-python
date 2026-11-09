# CoType

'change' = re-issued for an existing building's new owner, use or occupant load; 'revision' = a revised certificate. Neither certifies new units: their dwelling units are in units_existing, so min_units counts newly certified units.

## Example Usage

```python
from permitstack.models import CoType
value: CoType = "final"
```


## Values

- `"final"`
- `"temporary"`
- `"partial"`
- `"unknown"`
- `"change"`
- `"revision"`
