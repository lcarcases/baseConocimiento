
-- Error: TypeError: 'ABCMeta' object is not subscriptable 

El error  anterior suele ocurrir cuando tienes algún typo, intentas manejar un objeto de forma incorrecta (tratar de acceder un entero como un arreglo ) o estás usando un tipo de datos o librería que no existe en tu versión actual de phyton. En este caso me ocurrió porque
estuve usando *AbstractContextManager* que ya está deprecada en lugar de *ContextManager* en las nuevas versiones de python. El siguiente código me generaba el error:

```
    @contextmanager
    def session(self) -> Callable[..., AbstractContextManager[Session]]:
        session: Session = self.sessionFactory()
        try: 
            yield session
        except Exception:
            session.rollback()
            raise
        finally:
            session.close()
```

El siguiente código ya no me da error:

```
    @contextmanager
    def session(self) -> Callable[..., ContextManager[Session]]:
        session: Session = self.sessionFactory()
        try: 
            yield session
        except Exception:
            session.rollback()
            raise
        finally:
            session.close()
```


-- Recuerda que cuando cambias el archivo donde contruías tu app (*app = FastApi()*) , es la ruta de ese archivo la que tienes que poner en *uvicorn*, de igual forma recuerda actualizar
el atributo *args* en el  archivo *.vscode* para el tema del debugger:

Por ejemplo:

Si antes contruías tu app en la ruta *core.departments.infraestructure.adapters.input.web.ChangeEmployeeDepartmentAdapter:app* levantabas tu aplicación de la siguiente manera:


```
uvicorn core.departments.infraestructure.adapters.input.web.ChangeEmployeeDepartmentAdapter:app --reload
```

y el atributo *args* de tu .vscode para el tema del degug se veía así:

```
"args": ["core.departments.infraestructure.adapters.input.web.ChangeEmployeeDepartmentAdapter:app", "--host", "localhost", "--port", "8000", "--reload"],
```

Una vez que cambias la construcción de tu app al archivo *application.py*

Para levantar tu servidor recuerda que ahora es:

```
uvicorn application:app --reload
```

y el atributo *args* de tu .vscode para el tema del degug quedaría así:

```
"args": ["core.departments.infraestructure.adapters.input.web.ChangeEmployeeDepartmentAdapter:app", "--host", "localhost", "--port", "8000", "--reload"],
```

-- Recuerda que para debugear no puedes tener tu uvicorn ejecutándose para que no entre en conflicto con el uvicorn que se va a ejecutar cuando levantes tu debuger


-- Error *<dependency_injector.wiring.Provide object at ...>* al momento de injectar las dependencias haciendo uso de la librería *dependency_injection*

Me sucedió que durante la inyección de dependencias en mis rutas, en el archivo *ChangeEmployeeDepartmentAdapter*.py con ruta *core/departments/infraestructure/adapters/input/web/ChangeEmployeeDepartmentAdapter*:

```
@self.router.get("/test")
@inject
def test(
test: Test = Depends(Provide[Container.test]),):
return test.test()
```

El *Depends* no me estaba inyectando las dependencias, por ejemplo, para el código anterior, en lugar de instanciarme la clase *Test*, me estaba instanciando la clase *Provide* de la librería *dependency_injection*. La razón por la que estaba sucediendo eso era porque sólo había puesto el archivo **__init__.py**  en la carpeta *web* y para que la inyección de pependencia funcione correctamente hay que colocar ese archivo en todas las carpetas padres del archivo en cuestión (ChangeEmployeeDepartmentAdapter.py), o sea, tuve que indicar que las carpetas padres también fueran consideradas como paquetes, para ello, tuve que crear el archivo  **__init__.py** en cada una de las siguientes carpetas padres (core, departments, infraestructure, adapters, input) y lógicamente la carpeta *web* que es donde reside el archivo *ChangeEmployeeDepartmentAdapter*. 

Adicionalmente a esto verifica que estés haciendo bien el *wiring* en tu clase *Container*:

```
wiring_config = containers.WiringConfiguration(packages=["core"])
```

En mi caso puse que el wiring lo hiciera a toda la carpeta *core*. Recordemos que el wiring le indica a la librería de inyección de dependencias a que nivel, scope o alcance va aplicar las inyecciones de clases. Puedes especificar un módulo (.py) específico o un paquete entero (carpeta de tu proyecto)

Finalmente una vez corregido todo lo anterior la librería me inyectar las clases sin problemas.

**Nota:** Recuerda que el archivo **__init__.py** le indica a python que la carpeta donde reside se va a considerar un paquete.

-- El intérprete no te reconoce un módulo que ya instalaste en tu entorno virtual:

Me sucedió que el intérprete no reconocía el módulo *psycopg2* que permite interactúar con una Bd postgres, me daba el error *ModuleNotFoundError: No module named 'psycopg2'* y si estaba instalado , intenté borrar la caché del proyecto y nada, lo único que me funcionó fue borrar mi entorno virtual (la carpeta venv) , volverlo a crear e instalar todas mis dependencias desde cero, una vez que hice esto ya no me salió ese error.

-- Error *TypeError: __init__() got an unexpected keyword argument 'sessionFactory'* al momento de injectar la clase *employeeDepartmentRepository*

En la clase *Container* teníamos lo siguiente:
```
employeeDepartmentRepository = providers.Factory(
                                            EmployeeDepartmentRepository,
                                            sessionFactory = db.provided.session
                                          )
```

*sessionFactory* con doble s, pero en el constructor del *EmployeeDepartmentRepository* aparecía con una *s*, tal cual se ve a continuación

Clase *EmployeeDepartmentRepository*
```
def __init__(self, sesionFactory: Callable[..., ContextManager[Session]]) -> None:

  super().__init__()
  self.sesionFactory = sesionFactory
```

Lo anterior estaba provocando el error porque tanto en el Container como en el *EmployeeDepartmentRepository* se tienen que llamar igual, para corregir el error, actualicé *sesionFactory* con una *s* a *sessionFactory* con doble *ss* en *EmployeeDepartmentRepository* y ya con esto se corrigió el error.