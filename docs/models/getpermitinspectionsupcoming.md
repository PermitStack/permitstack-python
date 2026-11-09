# GetPermitInspectionsUpcoming

Future-dated (still scheduled) inspections: exclude (the default, except with result=SCHEDULED), include, or only (soonest first).

## Example Usage

```python
from permitstack.models import GetPermitInspectionsUpcoming
value: GetPermitInspectionsUpcoming = "exclude"
```


## Values

- `"exclude"`
- `"include"`
- `"only"`
