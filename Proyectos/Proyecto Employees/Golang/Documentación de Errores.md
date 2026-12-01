

-- Error al intentar importar un paquete que sólo tiene una interfaz que quieres implementar

```
package services

import (
	useCases "employees/core/departments/application/ports/in"	
)

type ChangeDepartmentManagerService struct {
}

func NewChangeDepartmentManagerService() *ChangeDepartmentManagerService {
	return &ChangeDepartmentManagerService{}
}

func (changeDepartmentManagerService *ChangeDepartmentManagerService) ChangeDepartmentManager(idDep string, idMan int) (string, error) {
	return "Lisandro Carcases Llacer", nil
}
```

En el código anterior, correspondiente a la clase *ChangeDepartmentManagerService* yo estaba intentando importar el paquete donde se encontraba la interfaz *ChangeDepartmentManagerUseCase* y me estaba indicando el error *"employees/core/departments/application/ports/in" imported as useCases and not used*. Esto sucede porque en Golang a diferencia de otros lenguajes no es necesario indicar explícitamente que una clase (struct) implementa una interfaz, sólo es necesario que implemente el método y ya, y por eso razón ni siquiera hay que importar la interfaz, básicamente donde implementes la interfaz no es importante, donde único importa es al momento que usas la instancia de tu clase en una variable o parámetro que ha sido definido como el tipo de la interfaz, ahí sí el compilador checa que tu clase cumpla con la definición de la interfaz. Por tal razón para quitar el error lo único que hice fue quitar el import (...)