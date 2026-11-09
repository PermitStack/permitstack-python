# RecordKind

'violation' (default): violations, citations and orders the agency found. 'complaint': reports it received, and cases with no evidence a violation was found. 'all': both. Complaints are never counted as violations.

## Example Usage

```python
from permitstack.models import RecordKind
value: RecordKind = "violation"
```


## Values

- `"violation"`
- `"complaint"`
- `"all"`
