-- Convertir objetos a json con  *jsonable_encoder*
 
 Is a function provided by the FastAPI framework's `fastapi.encoders` module. It is used to convert arbitrary Python objects into JSON-serializable representations.

 Ejemp:

```
from fastapi.encoders import jsonable_encoder

data = {
    "name": "John Doe",
    "age": 30,
    "is_active": True,
    "balance": Decimal("1000.50"),
    "timestamp": datetime.datetime.now(),
}

json_data = jsonable_encoder(data)
print(json_data)
```