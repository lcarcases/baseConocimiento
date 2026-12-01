
-- Descargar una rama y cambiarse a ella

   `git checkout --track origin/<nombre_rama>

   Ejemp:

    `git checkout --track origin/desplegar-eks

-- Poner cambios que tenemos en nuestro staging area al stash:

```
git stash
```

-- Poner mis cambios en el stash con un mensaje para identificarlos mejor al momento
    de restaurarlos.

```
git stash save "Branch: my-feature-branch"
```

ó

```
git stash push -m "Branch: my-feature-branch"
```

-- Listar los stash que tienes hasta el momento

```
git stash list
```

-- Recuperar código que previamente habíamos mandado al stash:

git stash pop [id_stash]

Ejemp:

```
git stash pop 1
```

![[Pasted image 20240803144901.png]]

-- Traerse los cambios en master hacía tu rama, para mantener tu rama actualizada con los últimos cambios de master:

Desde tu rama ejecutas el siguiente comando

```
git merge master
```

El comando anterior te  agrupa todos los cambios (commit) de master y te genera un commit en tu rama con dichos cambios y ya con esto tu rama se mantiene actualizada con master.

-- Rebase

Al igual que en el caso anterior, el Rebase es otra de las posibles estrategias de integración entre ramas, y en este caso viene a solventar las contraprestaciones que veíamos en el caso del Merge 💡

Así pues, al integrar los cambios mediante un rebase, estaremos respetando y manteniendo el histórico real de commits, ordenados cronológicamente y sin que se añadan merge commits que lo ensucien 👌

Claro está, esta deconstrucción de nuestra rama y su posterior reconstrucción con los commits de la otra rama repercutirá en radicalmente en el sentido de que ahora la rama en el repositorio remoto no tendrá nada que ver con lo que tengamos en la rama local, lo que nos obligará a forzar el push para sobrescribir la versión remota 🔪

Este tipo de push deben de tratarse con mucho cuidado ⚠️ ya que si forzamos la reescritura de la rama remota, estaremos afectando de forma encadenada a cualquier persona que estuviera trabajando sobre esta misma rama: Ahora será su histórico local el que no coincida con el que hemos subido a remoto, además de que estaremos borrando cualquier código que otros compañeros hubieran subido a remoto y que no tuviéramos actualizado

```
git rebase master
```

Al ejecutar en nuestra rama el rebase con main/master, nos estaremos trayendo los cambios que hubiera en esa rama para, después de ‘descomponer’ la nuestra, ir aplicando de forma ordenada los commits de ambas ramas.

A diferencia de lo que veíamos con el Merge, en este caso podríamos decir que el beneficio de utilizar el Rebase es que el histórico de commits queda mucho más limpio y ordenado, pero a costa de mayor complejidad en la resolución de conflictos

-- El siguiente comando, revierte el último commit de tu rama actual, para ello respeta el histórico  y crea un nuevo commit en tu rama donde git revierte los cambios  hechos en tu último commit.

```
git revert @
```

-- El siguiente comando, elimina el último commit pero también lo elimina del histórico

```
git reset HEAD~
```

-- Si se te olvidó añadir algo en tu último commit puedes usar el siguiente comando:

```
git commit --amend --no-edit
```

El comando anterior te añade tus cambios al útimo commit de la rama en la que estás parado, el *--no-edit* es para que mantenga el mismo mensaje de commit y que no te pida escribir un nuevo mensaje.

-- Si necesitas traerte a una rama por ejemplo , master un commit en particular de otra rama puedes usar el siguiente comando

```
git cherry-pick bdec9ab
```

Si al momento de ejecutar el comando anterior estás en la rama master, lo que hace git, es traerse los cambios del commit *bdec9ab* que está en otra rama , a la rama master.

-- Mostrar los commit que hemos hecho a nuestra rama:

```
git log --online
```

-- El siguiente comando te muestra quienes han hecho cambios en un archivo determinado y en cual commit

```
git blame README.md
```

-- Generar nuevo token (Password) con el que te identificas al momento de subir commits

https://docs.github.com/es/github/authenticating-to-github/keeping-your-account-and-data-secure/creating-a-personal-access-token

Setting -> Developer Settings ->Personal Access Token


-- Inicializando nuevo projecto de git:

```
# Step 1: Initialize Git
git init

# Step 2: Stage files
git add .

# Step 3: Commit files
git commit -m "Initial commit"

# Step 4: Add remote (replace with your repository URL)
git remote add origin https://github.com/yourusername/my-project.git

# Step 5: Push code to the remote repository
git push -u origin master

# Step 6: Branch 'master' set up to track remote branch 'master' from 'origin'.
git branch --set-upstream-to=origin/master

# Step 7: Fetches and merges changes from the remote `master` branch into your current branch, even if their histories are unrelated.

git pull origin master --allow-unrelated-histories

# Step 8: Push our initial commit
git push
```