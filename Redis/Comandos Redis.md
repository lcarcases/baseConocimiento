-- Accedir a la consola

 `redis-cli

-- Obtener las keys que empiecen con cierto patrón

  `KEYS my_pattern:*

  Ejemp

  `KEYS suri:fertilizantes*

-- Borrar todas las keys que empiecen con cierto patrón:

  `redis-cli KEYS suri:fertilizantes* | xargs redis-cli DEL

  **Nota:** El comando anterior lo ejecutas desde fuera del CLI de redis, lo vas a ejecutar
            en el CLI de linux.