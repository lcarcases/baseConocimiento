
-- Razones por la que el motor puede dejar de usar un índice

![[razones_motor_deja_usar_indice.png]]

-- Evitar usar *!=* y *<>* en columnas con índices porque esto puede evitar que el motor no use el índice en la columna

![[evitar_usar_distinto_columnas_indice.png]]

-- La función SUBSTRING puede suprimir el uso de índices

![[substring_puede_suprimir_uso_indice.png]]

