-- Página oficial para buscar paquetes y librerías de python

https://pypi.org/

-- Trabajo con gráficos

```
import matplotlib.pyplot as plt

def generate_bar_chart(labels, values):
  fig, ax = plt.subplots()
  ax.bar(labels, values)
  plt.show()

def generate_pie_chart(labels, values):
  fig, ax = plt.subplots()
  ax.pie(values, labels=labels)
  ax.axis('equal')
  plt.show()

if __name__ == '__main__':
  labels = ['a', 'b', 'c']
  values = [10, 40, 800]
  # generate_bar_chart(labels, values)
  generate_pie_chart(labels, values)
```

Se usa la librería matplotlib

![[matplotlib.png]]

-- Instalar ORM SQLAlchemy

```
pip install sqlalchemy
```

-- Hacer que una carpeta sea reconocida como un módulo en python, para ello:

   Creamos dentro de la carpeta un archivo llamado `__init__.py` que puede estar vacío o no.

   