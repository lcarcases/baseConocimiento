-- Trabajo con Cron Jobs

https://www.digitalocean.com/community/tutorials/how-to-use-cron-to-automate-tasks-ubuntu-1804-es

-- Añadir rutas de los bin (ejecutables) de nuestras aplicaciones al shell initialization file (*/.bashrc*). En este caso vamos a añadir el ejecutable del programa phpenv

The error message indicates that the `phpenv` command is not found in the system's PATH. To resolve this issue, you need to add the `/home/utic/.phpenv/bin` directory to your PATH variable.

To add the `phpenv` directory to the PATH in Ubuntu, you can follow these steps:

1. Open your shell initialization file. This file could be one of the following, depending on your shell:
    
    - For Bash shell: `~/.bashrc`
    - For Zsh shell: `~/.zshrc`
    - For Fish shell: `~/.config/fish/config.fish`
2. Open the file using a text editor. For example, to edit the `.bashrc` file, you can run:
    
    bashCopy code
    
    `nano ~/.bashrc`
    
3. Add the following line to the file:
    
    bashCopy code
    
    `export PATH="$HOME/.phpenv/bin:$PATH"`
    
    This line adds the `phpenv` directory to the beginning of the PATH variable.
    
4. Save the changes and exit the text editor. In nano, you can press Ctrl+O to save and Ctrl+X to exit.
    
5. To apply the changes, either restart your terminal or run the following command to reload the shell configuration:
    
    bashCopy code
    
    `source ~/.bashrc`
    
6. After reloading the shell configuration, you should be able to use the `phpenv` command without encountering the "not found" error.


-- Checar la memoria que ocupan nuestros procesos

Ejecutamos el comando:

```
smem -r
```

![[smem.png]]

En la imagen anterior filtramos todos los proceso de chrome que se están ejecutando, cada fila del resultado corresponde a una pestaña de chorme que está abierta y que pudiéramos matar con *kill -9 PID*  para recuperar cierta Mm.

-- Instalar o actualizar una aplicación mediante su *.deb*

```
sudo dpkg -i nombre_programa.deb
```

Ejemplo (VSCode)

```
sudo dpkg -i code_1.81.1-1691620686_amd64.deb
```


-- Añadir una llave al ssh agent para dejar de tener que poner la llave cada vez que te conectas a un servidor remoto.

Normalmente cuando te conectas a un servidor remoto vía ssh debes colocar tu llave, tal como se ve a continuación:

```
ssh -i ADT_Test.pem ec2-user@54.175.248.154
```

Lo anterior lo podemos evitar añadiendo nuestra llave al ssh agent, de la siguiente manera

```
ssh-add ADT_Test.pem
```

Con lo anterior ya podemos acceder a nuestro server remoto de la siguiente manera:

```
ssh ec2-user@54.175.248.154
```

Ahora bien, si queremos compartir las llaves cacheadas dentro de nuestro ssh agent de nuestra máquina local, con el servidor remoto ya que desde ese servidor remoto (Bastion) nos vamos a conectar a otro server que usa la misma llave, podemos hacer uso de la opción *-A*.

```
ssh -A ec2-user@54.175.248.154
```

Con el comando anterior ya no tenemos que copiar nuestra llave al servidor remoto porque se comparte en automático al ssh agent del servidor remoto y una vez dentro del bastión nos podemos conectar al servidor remoto privado de manera transparente

```
ssh ec2-user@192.168.0.31
```

192.168.0.31 es la ip de nuestro server privado al cual nos conectamos mediante el bastión.

-- Matar un proceso con el mouse dando click en la ventana que está trabada

```
xkill
```

-- Listar los procesos que se están ejecutando

```
ps afux
```
