#!/bin/bash

while true; do
    echo ""
    echo "=========================================="
    echo "   AMPLIACIÓN GRUPO 4 - PERMISOS ACL"
    echo "=========================================="
    echo "1. Consultar ACL (getfacl)"
    echo "2. Asignar/modificar ACL a un usuario (setfacl -m u:...)"
    echo "3. Asignar/modificar ACL a un grupo (setfacl -m g:...)"
    echo "4. Configurar ACL por defecto en directorio (setfacl -d -m ...)"
    echo "5. Eliminar ACL de un usuario o grupo (setfacl -x ...)"
    echo "6. Eliminar todas las ACL (setfacl -b)"
    echo "7. Volver al menú principal"
    read -p "Elige una opción: " op

    case "$op" in
        1)
            read -p "Ruta del archivo o directorio: " ruta
            if [ -e "$ruta" ]; then
                getfacl "$ruta"
            else
                echo "La ruta no existe."
            fi
            ;;
        2)
            read -p "Ruta del archivo o directorio: " ruta
            if [ -e "$ruta" ]; then
                read -p "Nombre del usuario: " usr
                read -p "Permisos (ej. r, rw, rwx, ---): " perm
                sudo setfacl -m "u:${usr}:${perm}" "$ruta"
                echo "ACL actualizada:"
                getfacl "$ruta"
            else
                echo "La ruta no existe."
            fi
            ;;
        3)
            read -p "Ruta del archivo o directorio: " ruta
            if [ -e "$ruta" ]; then
                read -p "Nombre del grupo: " grp
                read -p "Permisos (ej. r, rx, rwx, ---): " perm
                sudo setfacl -m "g:${grp}:${perm}" "$ruta"
                echo "ACL actualizada:"
                getfacl "$ruta"
            else
                echo "La ruta no existe."
            fi
            ;;
        4)
            read -p "Ruta del directorio: " ruta
            if [ -d "$ruta" ]; then
                read -p "¿Usuario (u) o Grupo (g)? [u/g]: " tipo
                read -p "Nombre de usuario o grupo: " nombre
                read -p "Permisos por defecto (ej. rwx, rx): " perm
                sudo setfacl -d -m "${tipo}:${nombre}:${perm}" "$ruta"
                echo "ACL por defecto aplicada:"
                getfacl "$ruta"
            else
                echo "La ruta no es un directorio válido."
            fi
            ;;
        5)
            read -p "Ruta del archivo o directorio: " ruta
            if [ -e "$ruta" ]; then
                read -p "¿Usuario (u) o Grupo (g)? [u/g]: " tipo
                read -p "Nombre de usuario o grupo: " nombre
                sudo setfacl -x "${tipo}:${nombre}" "$ruta"
                echo "ACL actualizada:"
                getfacl "$ruta"
            else
                echo "La ruta no existe."
            fi
            ;;
        6)
            read -p "Ruta del archivo o directorio: " ruta
            if [ -e "$ruta" ]; then
                sudo setfacl -b "$ruta"
                echo "Todas las ACL eliminadas:"
                getfacl "$ruta"
            else
                echo "La ruta no existe."
            fi
            ;;
        7)
            exit 0
            ;;
        *)
            echo "Opción no válida."
            ;;
    esac
done
