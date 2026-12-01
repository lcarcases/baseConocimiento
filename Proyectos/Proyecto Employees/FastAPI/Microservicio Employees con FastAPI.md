

-- Inicializando el proyecto:

**Nota:** Todos los pasos a continuación se ejecutan desde la carpeta de nuestro proyecto python/employess

1. Creamos nuestro ambiente virtual 

```
python3 -m venv venv
```

2. Activamos nuestro entorno virtual:

```
source venv/bin/activate
```

3. Instalamos FastAPI

```
pip install fastapi
```

   Para checar la versión que tenemos instalada, en tu proyecto (venv) ejecutamos:

```
pip show fastapi
```

4. Instalamos uvicorn

```
pip install uvicorn
```

5. Para poder interactúar con nuestra api, ejecutamos el siguiente comando:

```
uvicorn application:app --reload
```

**Nota:** --reload es para que se reflejen los cambios que hagamos sin que tengamos que reiniciar la app.

-- Para acceder a la documentación de nuestro api, accedemos al siguiente link:

http://127.0.0.1:8000/docs#/

-- Instalar SQLAlchemy para la interacción con BDs

```
pip install sqlalchemy
```

-- Instalar el drive *psycopg2* que nos permite interactúar con una BD postgres

Pre-requisito: 

 Tener instalado en tu sistema linux *libpq-dev*, para ello ejecuta el siguiente comando:

```
sudo apt-get install libpq-dev
```

Una vez instalado *libpq-dev* en caso de que no lo tengas, en tu proyecto de FastAPI dentro de tu entorno virtual, ejecutas el siguiente comando:

```
pip install psycopg2
      ó
pip install psycopg2-binary
```

Para verificar que fue correctamente instalado, ejecutamos el siguiente comando en la consola de nuestro proyecto:

```
python3 -c "import psycopg2; print(psycopg2.__version__)"
```

Con el comando anterior, nos debe salir un output como la siguiente:

   *2.9.6 (dt dec pq3 ext lo64)*

-- Veriricar los paquetes que tenemos instalados:

```
pip list
```

-- Instalar el paquete de gestor de inyección de dependecias *dependency-injector*:

```
pip install dependency-injector
```

  Para checar la versión ejecutamos:

```
pip show dependency-injector 
```


-- Borrar cache:

```
find . -name "*.pyc" -delete
```

```
rm -r __pycache__
```


-- Configurar el Debugger para debuguear nuestra aplicación python:

  Pre-requisitos: Tener instalado en VSCode el plugin oficial para Pyhton de Microsoft

  1. Creamos el archivo launch.json con la siguiente configuración:

```
{
  "version": "0.2.0",
  "configurations": [
      {
        "name": "FastAPI Debug",
        "type": "python",
        "request": "launch",
        "module": "uvicorn",
        "args":["application:app", "--host", "localhost", "--port", "8000", "--reload"],
        "console": "integratedTerminal"
     }
   ]
}
```

El archivo anterior radica en /employees/.vscode/launch.json. Observemos con en el atributo
args ponemos la ruta del archivo donde definimos nuestras rutas que es el punto de entrada a nuestra aplicación (*app = FastApi()*), en nuestro caso *application:app*

 2. Seleccionamos en el debugger *FastAPI Debug* que fue el nombre que le asignamos en el archivo de configuración

![[debugger.png]]

3. Damos click en botón de Play para comenzar a debuggear


-- Endpoint para el caso de uso cambiar empleado de departamento:

http://localhost:8000/change/employee/10001/department/d007/fromDate/22-06-2023