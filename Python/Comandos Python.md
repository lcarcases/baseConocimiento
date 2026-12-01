-- Conocer la version de python que tengo instalada:

```
python3 --version
```

-- Instalar el gestor de paquetes PIP

```
sudo apt install -y python3-pip
```

Luego verificamos su instalación con 

```
pip3 -V
```


-- Instalar dependencias para entorno profesional

```
sudo apt install -y build-essential libssl-dev libffi-dev python3-dev
```

1.  **libssl-dev**: This is the development package for OpenSSL, which is a widely-used cryptographic library that provides support for secure communication over computer networks. It includes functions for encryption, decryption, digital signatures, and more. The `libssl-dev` package is necessary when you want to build and install Python packages that rely on OpenSSL, as it provides the header files and libraries required for compilation.
    
2.  **libffi-dev**: This is the development package for libffi, a library that enables programs to call functions dynamically provided by shared libraries. It is commonly used in Python to interface with external libraries and invoke C functions. The `libffi-dev` package is needed when you want to build and install Python packages that utilize libffi, as it provides the necessary files for compilation.
    
3.  **python3-dev**: This is the development package for Python 3. It contains the header files and static libraries required for building Python extension modules written in C or C++. When you need to install Python packages that involve C/C++ extensions or require compilation, the `python3-dev` package is essential as it provides the necessary development files.




-- Configurando VSCode para trabajar con Phyton

   1. En VSCode instalar la extensión para Python de Microsoft que es la oficial

-- Instalar un paquete con pip

```
pip3 install matplotlib
```

-- Desinstalar un paquete con pip

```
pip uninstall matplotlib
```

  
  Para una versión en particular hacemos uso de 

```
pip3 install matplotlib==3.5.0
```

-- Conocer las librerías que tenemos instalado en nuestra computadora

```
pip3 freeze
```

-- Instalar entornos virtuales en pyhton 

```
sudo apt install -y python3-venv
```

 La utlidad anterior nos permite aislar paquetes o dependencias por proyectos. Para ello nos paramos en la carpeta de nuestro proyecto y ejecutamos el siguiente comando:

```
python3 -m venv env 
```

El comando anterior nos crea una carpeta */env* en nuestro proyecto. Luego procedemos a activar el ambiente, para ello en la misma carpeta raíz de nuestro proyecto, ejecutamos el siguiente comando:

```
source env/bin/activate
```

![[crear_ambiente_virtual_python.png]]

En la imagen anterior vemos como una vez que activamos nuestro ambiente virtual hasta adelante nos aparece el indicativo de que estamos en un ambiente virtual con la leyenda *(env)*

Para salir de nuestro ambiente virtual ejecutamos el siguiente comando:

```
deactivate
```

En la imagen siguiente vemos como cuando tenemos nuestro ambiente activado todas las rutas son relativas a nuestro proyecto y ya no nos aparecen los paquetes globales con *pip3 freeze* , en este caso sólo nos aparecerían los paquetes instalados para este proyecto y cada paquete que instalemos será local al proyecto del que tenemos activado su ambiente

![[ambiente_env.png]]

-- Gestionando dependencias con el archivo *Requirements.txt*

*Requirements.txt* es el archivo que gestiona todas las dependencias y en que versiones se necesitan. Es como el *composer.json* de laravel. Para llenar este archivo con podemos ejecutar el siguiente comando:

```
pip3 freeze > requirements.txt
```

Luego para intalar las dependencias contenidas en este archivo ejecutamos el siguiente comando:

```
pip3 install -r requirements.txt
```

-- Solicitudes HTTP con requests:

Vamos a usar la librería *requests*, que es na biblioteca HTTP para el lenguaje de programación Python.

```
pip3 install requests
```

-- Instalar el servidor de aplicaciones *Uvicorn*

```
pip3 install "uvicorn[standard]"
```

Luego desde el entorno virtual de nuestro proyecto le pedimos *uvicorn* que lance nuestra apliación

```
uvicorn <module>:<app> --reload
```

Ejemp:

```
uvicorn main:app --reload
```

El reload le indica a *uvicorn* que recargue nuestra aplicación cada vez que haya algún cambio

![[cargando_app_con_uvicorn.png]]

Para levantar nuestra app en un puerto en particular, ejecutamos el siguiente comando

```
uvicorn <module>:<app> --port <port_number>
```

Ejemp:

```
uvicorn main:app --port 8013
```

