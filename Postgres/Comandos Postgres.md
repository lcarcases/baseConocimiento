
-- Tutoriales

    https://www.youtube.com/watch?v=ENrtKDNizv8 
    
-- Conocer la versión que tienes instalada: 

```
psql -V
```

-- Ingresar a la consola de postgres, en este caso con el usuario postgres 

```
sudo -u postgres psql 
```

-- Salir de la consola de postgres: 

      `\q 

- Crear una password para un usario existente:

    `\password postgres

   **Nota:** El usuario postgres por defecto viene sin password pero en el DBeaver hasta que no le di un password no me dejaba conectarme a las DBs.

- Listar usuario postgres=#
 
    `\du 
    
- Inciar postgres 

    `sudo systemctl start postgresql 
       ó
    `sudo service postgresql restart 

- Reiniciar postgres:

   `sudo systemctl restart postgresql

- Conocer el status 

     `systemctl status postgresql 
   
   ` sudo service postgresql status 
   
- Listar los postgres que tengo instaldos, el puerto donde se ejecutan, y si estan activos o no 

 `sudo pg_lsclusters 
 
 -- Desinstalar postgres
 
https://medium.com/@mr.firdaus/how-to-remove-postgressql-on-ubuntu-18-04-c39459e72f29 

https://askubuntu.com/questions/1010442/how-to-uninstall-the-postgresql 

-- Crear BD, usuarios , etc

   https://medium.com/coding-blocks/creating-user-database-and-adding-access-on-postgresql-8bfcd2f4a91e 
   
```
create database mydb; 
```

 https://www.postgresqltutorial.com/postgresql-list-users/ 

  Esto lo haces desde postgres=# 
  
-- Crear un usuario: 
     
     `postgres=# create user myuser with encrypted password 'mypass'; 
     
 **Nota:** En laravel escribes el password sin encriptar tal como lo ingresate en el comando de arriba 
     
-- Dar todos los permisos al usuario: 
     
      `postgres=# grant all privileges on database mydb to myuser; 
      
-- Listar BDs: 

    `\l 

- Seleccionar BD y listar sus tablas: 

   https://stackoverflow.com/questions/769683/postgresql-show-tables-in-postgresql 
   
   1-) Seleccionar BD: 
   
   `\c database_name 
   
   2-) Listar tablas: 
   
     `\dt 
     
-- Configurar postgres para que permita conexiones mas allá de la máquina local 127.0.0.1 ^3fbe3a

  https://www.bigbinary.com/blog/configure-postgresql-to-allow-remote-connection 
  
  **Nota**: con el comando`netstat -nlt` podemos ver desde cuales ips son accesibles los puertos de nuestro server, 0.0.0.0:5432 significa que el puerto 5432 está accesible desde cualquier ip. Esto se logra con los pasos 1-) y 2-) que se describen a continaución 
  
  1-) En el archivo */etc/postgresql/12/main/postgresql.conf* poner la siguiente configuracion: 
      
      `listen_addresses = '*' 
      
  Con esta configuración postgres va a permitir el acceso desde cualquier ip , incluso una ip de un contenedor que esté ejecutándose localmente
  
   **Nota:** Si no encuentras el archivo postgresql.conf, el siguiente comando te dá la ruta 
      `sudo -u postgres psql -c 'SHOW config_file'  ^6fa1fe

 2-) En el archivo */etc/postgresql/12/main/pg_hba.conf* poner la siguiente configuracion (la primera linea es para ipv4, la segunda para ipv6): 
 
    `host all all 0.0.0.0/0 md5 
    `host all all ::/0 md5 

   Con esto garantizamos que cualquier BD de postgres sea accesible desde cualquier ip 

-- Ejecutar un script sql con consultas sql sobre una BD postgres: 
     `psql -U postgres -h 127.0.0.1 -d workflow -f workflow.sql 
     
     Referencia: https://kb.objectrocket.com/postgresql/how-to-run-an-sql-file-in-postgres-846 
     
-- Solucionar el error de que no encuentra o está vacío el drectorio var/lib/pgsql/data: 

    http://oracle-solution.blogspot.com/2017/12/varlibpgsqldata-is-missing-or-empty-in.html
     
 -- Hacer un dump de una BD: 
 
```
 pg_dump -U postgres -W -h localhost nombre_base_datos > nombre_archivo.sql
```

  Ejem: A continuación salvamos una BD llamada seguridad en el archivo *seguridad.sql* que se encuentra en nuestro localhost. *-W* es para que nos pida el password de acceso para el usuario postgres, *-h* es para indicar el servidor donde vive nuestra BD, en este caso es localhost. 

 
 `pg_dump -U postgres -W -h localhost seguridad > seguridad.sql 

   
Posteriormente para recuperar nuevamente la BD ejecutamos el siguiente comando: 

```
psql -h servidor_base_datos -p 5432 -U postgres -f nombre_del_archivo_del_dump.sql nombre_bd_donde_se_restaura
```



   Ejem: A continuación restablecemos o hacemos una copia de la BD seguridad que le hicimos un dump en el archivo *seguridad.sql* hacia la BD seguridad_testing 
   
  `psql -h localhost -p 5432 -U postgres -f seguridad.sql seguridad_testing 

   ó
    
  `psql -h localhost -p 5432 -U postgres -f Employees.sql employess

-- Hacer un dump de sólo el esquema de ciertas tablas, sin los datos, sólo el esquema:

`pg_dump -U postgres -W -h localhost seguridad -t tabla1 -t rol -t tabla2 -t tablaN  --schema-only > nombre_dump.sql

Ejemp:

`pg_dump -U postgres -W -h localhost seguridad -t aplicacion -t rol -t accion -t modulo -t submodulo -t user_rol -t rol_accion --schema-only > seguridad.sql`