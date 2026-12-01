# Gestor Ubuntu – Nexora Solutions

Conjunto de scripts en Bash con menús interactivos para administrar un sistema Ubuntu desde la terminal: usuarios, grupos, contraseñas, permisos, ACL, firewall y red.

## Estructura del proyecto

```
.
├── gestor_ubuntu.sh      # Menú principal (punto de entrada)
├── adm_users_group.sh    # Administración de usuarios y grupos
├── adm_passwd.sh         # Gestión de contraseñas
└── acl_manager.sh        # Gestión de permisos ACL
```

> Los cuatro archivos deben estar en la **misma carpeta**, ya que `gestor_ubuntu.sh` localiza al resto con su propia ruta.

## Requisitos

- Ubuntu (o derivada de Debian) con Bash.
- Usuario con permisos de `sudo`.
- Paquetes/herramientas utilizadas:

| Herramienta | Uso | Instalación (si falta) |
|---|---|---|
| `acl` (`getfacl`, `setfacl`) | Gestión de ACL | `sudo apt install acl` |
| `openssl` | Generación de contraseñas | `sudo apt install openssl` |
| `ufw` | Firewall | `sudo apt install ufw` |
| `iproute2` (`ip`) | Información de red | Incluido por defecto |
| `resolvectl`, `host`/`nslookup` | Consultas DNS | `sudo apt install bind9-host dnsutils` |

## Instalación y uso

```bash
# Dar permisos de ejecución
chmod +x gestor_ubuntu.sh adm_users_group.sh adm_passwd.sh acl_manager.sh

# Lanzar el menú principal
./gestor_ubuntu.sh
```

Cada script también puede ejecutarse de forma independiente (por ejemplo `./acl_manager.sh`).

---

## 1. `gestor_ubuntu.sh` – Menú principal

Muestra un menú en bucle hasta que se elige **Salir**.

| Opción | Función | Comando(s) |
|---|---|---|
| 1 | Usuarios y grupos | Ejecuta `adm_users_group.sh` |
| 2 | Contraseñas | Ejecuta `adm_passwd.sh` |
| 3 | Consultar/modificar permisos | `ls -ld`, `chmod` |
| 4 | Cambiar propietario y grupo | `chown usuario:grupo` |
| 5 | Firewall UFW | `ufw status / enable / disable / allow / deny` |
| 6 | TCP/IP | `ip -br addr`, `ping -c 4` |
| 7 | DNS | `resolvectl status`, `host` / `nslookup` / `getent hosts` |
| 8 | Gestión ACL | Ejecuta `acl_manager.sh` |
| 9 | Salir | — |

**Notas:**
- En las opciones 3 y 4 se comprueba que la ruta exista y se muestra el resultado con `ls -ld`.
- En el firewall (opción 5) los puertos se indican como `80/tcp` o simplemente `22`.
- En DNS, si `resolvectl` no está disponible, se muestra `/etc/resolv.conf`.

---

## 2. `adm_users_group.sh` – Usuarios y grupos

| Opción | Función | Comando |
|---|---|---|
| 1 | Crear un usuario | `adduser` |
| 2 | Eliminar un usuario (con o sin carpeta personal) | `deluser [--remove-home]` |
| 3 | Crear un grupo | `groupadd` |
| 4 | Añadir usuario a un grupo | `usermod -aG` |
| 5 | Eliminar usuario de un grupo | `gpasswd -d` |
| 6 | Consultar usuario | `id` |
| 7 | Listar usuarios y grupos | `cat /etc/passwd` y `/etc/group` |
| 8 | Crear múltiples usuarios | Bucle con `adduser` |

La opción 8 valida que la cantidad sea un entero positivo.

---

## 3. `adm_passwd.sh` – Contraseñas

| Opción | Función | Comando |
|---|---|---|
| 1 | Generar una contraseña (hexadecimal o Base64) | `openssl rand -hex / -base64` |
| 2 | Generar varias contraseñas (hexadecimal) | `openssl rand -hex` |
| 3 | Cambiar contraseña de un usuario | `passwd` |
| 4 | Consultar estado de la contraseña | `passwd -S` |
| 5 | Bloquear o desbloquear contraseña | `passwd -l / -u` |
| 6 | Consultar política de caducidad | `chage -l` |
| 7 | Configurar política de caducidad | `chage -M / -m / -W` |
| 8 | Obligar a cambiar la contraseña en el próximo inicio de sesión | `chage -d 0` |

**Notas:**
- Las opciones 3–8 verifican primero que el usuario exista (`id`).
- En la opción 7 se piden: días máximos de validez, días mínimos entre cambios y días de aviso.
- El "número de bytes" de la generación aleatoria no equivale al número de caracteres: en hexadecimal cada byte produce 2 caracteres.

---

## 4. `acl_manager.sh` – Permisos ACL

Submenú en bucle para gestionar listas de control de acceso (ACL).

| Opción | Función | Comando |
|---|---|---|
| 1 | Consultar ACL | `getfacl` |
| 2 | Asignar/modificar ACL a un usuario | `setfacl -m u:usuario:permisos` |
| 3 | Asignar/modificar ACL a un grupo | `setfacl -m g:grupo:permisos` |
| 4 | Configurar ACL por defecto en un directorio | `setfacl -d -m` |
| 5 | Eliminar ACL de un usuario o grupo | `setfacl -x` |
| 6 | Eliminar todas las ACL | `setfacl -b` |
| 7 | Volver al menú principal | `exit 0` |

**Ejemplos de permisos:** `r`, `rw`, `rwx`, `rx`, `---`.

**Notas:**
- Tras cada modificación se muestra la ACL resultante con `getfacl`.
- La opción 4 solo acepta directorios; los archivos y subdirectorios nuevos heredarán la ACL por defecto.
- En las opciones 4 y 5 se indica el tipo con `u` (usuario) o `g` (grupo).

---

## Ejemplo de uso rápido

```text
$ ./gestor_ubuntu.sh

===== GESTOR UBUNTU - NEXORA SOLUTIONS (CON ACL) =====
1. Usuarios y Grupos (script)
...
Elige una opción: 8

   AMPLIACIÓN GRUPO 4 - PERMISOS ACL
...
Elige una opción: 2
Ruta del archivo o directorio: /srv/proyecto
Nombre del usuario: maria
Permisos (ej. r, rw, rwx, ---): rwx
```

## Advertencias de seguridad

- Estos scripts ejecutan operaciones **administrativas con `sudo`** (borrar usuarios, cambiar propietarios, activar/desactivar el firewall…). Úsalos con precaución, preferiblemente en un entorno de pruebas.
- Desactivar UFW o bloquear el puerto 22 por SSH puede dejarte sin acceso remoto al equipo.
- Eliminar un usuario con su carpeta personal es **irreversible**.
- Las contraseñas generadas se muestran por pantalla en texto plano; no las dejes en el historial ni en registros compartidos.

## Posibles mejoras

- Validar que el usuario o grupo existan antes de aplicar ACL, `usermod` o `gpasswd`.
- Hacer que `adm_users_group.sh` y `adm_passwd.sh` se repitan en bucle y ofrezcan opción de volver al menú.
- Mostrar solo los nombres de usuario en el listado (en vez de volcar `/etc/passwd` completo).
- Añadir generación de contraseñas con letras, números y símbolos legibles.
- Aplicar ACL de forma recursiva (`setfacl -R`) como opción.

## Autoría

Proyecto académico – Nexora Solutions (Ampliación Grupo 4: permisos ACL).