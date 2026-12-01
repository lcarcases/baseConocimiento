
-- Conocer versión de mongo

```
  mongo --version
```

-- Saber donde está instalado mongoDB

```
which mongod
```

-- Exportar una BD Mongo

Desde la ruta donde se encuentra nustro mongoDB instalado (Ejemp: */usr/bin*), ejecutamos el siguiente comando:

```
mongodump --db <nombre_tu_base_datos> --out /path/to/backup
```

Ejemp:

```
mongodump --db ap_supervision_pd --out /home/utic/Descargas
```

El comando anterior no genera un sólo archivo, en lugar de esto, genera una carpeta con el nombre de la BD que estamos exportando y contiene más de un archivo, esta carpeta la debemos copiar a la compu donde vamos hacer el import.

-- Restaurando una BD mongo

Una vez que ya tenemos nuestra carpeta previamente exportada en la nueva máquina, procedemos a importarla, nos colocamos en la ruta donde tenemos instalado mongo (*/usr/bin*) y ejecutamos el siguiente comando:

```
mongorestore --db <nombre_tu_base_datos> "ruta_donde_tienes_la_carpeta_que_exportaste"
```

Ejemp:

```
mongorestore --db ap_supervision_pd "/home/lisandro/Documents/Obsidian Vault/Arquitectura de Microservicios/resources/ap_supervision_pd"
```

**Nota:** MongoDB te crea la BD en caso de que no exista. La ruta la puse entre comillas porque contiene espacios. Adicional a esto, la ruta carpeta exportada y que tienes que importar está en la ruta *Arquitectura de Microservicios/resources*. 