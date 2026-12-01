```
import csv

def read_csv(path):
  with open(path, 'r') as csvfile:
    reader = csv.reader(csvfile, delimiter=',')
    header = next(reader)
    data = []
    for row in reader:
      iterable = zip(header, row)
      country_dict = {key: value for key, value in iterable}
      data.append(country_dict)
    return data

if __name__ == '__main__':
  data = read_csv('./app/data.csv')
  print(data[0])
```

La línea *if __name__ == '__main__'* nos permite ejecutar el script desde la consola CLI

La línea *with open(path, 'r') as csvfile:* abre el archivo en modo lectura y una vez que termina de leerlo, lo cierra.

*reader = csv.reader(csvfile, delimiter=',')* especifica el delimitador de los datos, en algunos archivos el la *,* y en otros puede ser *;*

*header = next(reader)* lee el header (nombres de las columnas)

*iterable = zip(header, row)* une las listas header y row en una lista de tuplas donde cada tupla es columna y valor 

  Ejemp: [('Country','Cuba'), ('Population','11000000'), ...]

*country_dict = {key: value for key, value in iterable}* Itera la lista de tuplas anterior y crea dicionarios

   Ejemp: {
                  'Country' : 'Cuba',
                  'Population' : '11000000',
                  ...
                }

*data.append(country_dict)* añade  cada diccionario de los datos de los países a una lista 