#!/bin/bash

echo "===== ADMINISTRACION DE USUARIOS Y GRUPOS ====="
echo "1. Crear un usuario"
echo "2. Eliminar un usuario"
echo "3. Crear un grupo"
echo "4. Añadir usuario a un grupo"
echo "5. Eliminar usuario de un grupo"
echo "6. Consultar usuario"
echo "7. Listar usuarios y grupos"
echo "8. Crear multiples usuarios"

read -p "Elige una opcion: " opcion

if [ "$opcion" = "1" ]; then
    read -p "Nombre del usuario: " usuario
    sudo adduser "$usuario"
elif [ "$opcion" = "2" ]; then
    read -p "Nombre del usuario: " usuario
    read -p "¿Eliminar tambien su carpeta personal? (s/n): " respuesta
    if [ "$respuesta" = "s" ]; then
        sudo deluser --remove-home "$usuario"
    elif [ "$respuesta" = "n" ]; then
        sudo deluser "$usuario"
    else
        echo "Opcion incorrecta"
    fi
elif [ "$opcion" = "3" ]; then
    read -p "Nombre del grupo: " grupo
    sudo groupadd "$grupo"
elif [ "$opcion" = "4" ]; then
    read -p "Nombre del usuario: " usuario
    read -p "Nombre del grupo: " grupo
    sudo usermod -aG "$grupo" "$usuario"
elif [ "$opcion" = "5" ]; then
    read -p "Nombre del usuario: " usuario
    read -p "Nombre del grupo: " grupo
    sudo gpasswd -d "$usuario" "$grupo"
elif [ "$opcion" = "6" ]; then
    read -p "Nombre del usuario: " usuario
    id "$usuario"
elif [ "$opcion" = "7" ]; then
    echo "===== USUARIOS ====="
    cat /etc/passwd
    echo "===== GRUPOS ====="
    cat /etc/group
elif [ "$opcion" = "8" ]; then
    read -p "¿Cuantos usuarios quieres crear? " cantidad
    if [[ "$cantidad" =~ ^[1-9][0-9]*$ ]]; then
        for ((i=1; i<=cantidad; i++)); do
            echo "Creando usuario numero $i"
            read -p "Nombre del usuario: " usuario
            sudo adduser "$usuario"
        done
    else
        echo "Debes introducir un numero entero positivo."
    fi
else
    echo "Opcion incorrecta"
fi
