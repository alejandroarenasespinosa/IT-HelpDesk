#!/bin/bash

echo "===== GESTOR DE CONTRASEÑAS ====="
echo "1. Generar una contraseña"
echo "2. Generar varias contraseñas"
echo "3. Cambiar contraseña de un usuario"
echo "4. Consultar estado de contraseña"
echo "5. Bloquear o desbloquear contraseña"
echo "6. Consultar política de caducidad"
echo "7. Configurar política de caducidad"
echo "8. Obligar a cambiar contraseña"

read -p "Elige una opción: " opcion

if [ "$opcion" -eq 1 ]; then
    echo "1. Hexadecimal"
    echo "2. Base64"
    read -p "Elige formato: " formato
    read -p "Número de bytes: " bytes
    if [ "$formato" -eq 1 ]; then
        contrasena=$(openssl rand -hex "$bytes")
        echo "Contraseña: $contrasena"
    elif [ "$formato" -eq 2 ]; then
        contrasena=$(openssl rand -base64 "$bytes")
        echo "Contraseña: $contrasena"
    else
        echo "Formato incorrecto"
    fi
elif [ "$opcion" -eq 2 ]; then
    read -p "¿Cuántas contraseñas quieres generar? " cantidad
    read -p "Número de bytes por contraseña: " bytes
    for ((i=1; i<=cantidad; i++)); do
        contrasena=$(openssl rand -hex "$bytes")
        echo "Contraseña $i: $contrasena"
    done
elif [ "$opcion" -eq 3 ]; then
    read -p "Nombre del usuario: " usuario
    if id "$usuario"; then
        sudo passwd "$usuario"
    else
        echo "El usuario no existe"
    fi
elif [ "$opcion" -eq 4 ]; then
    read -p "Nombre del usuario: " usuario
    if id "$usuario"; then
        sudo passwd -S "$usuario"
    else
        echo "El usuario no existe"
    fi
elif [ "$opcion" -eq 5 ]; then
    read -p "Nombre del usuario: " usuario
    if id "$usuario"; then
        echo "1. Bloquear contraseña"
        echo "2. Desbloquear contraseña"
        read -p "Elige una opción: " accion
        if [ "$accion" -eq 1 ]; then
            sudo passwd -l "$usuario"
        elif [ "$accion" -eq 2 ]; then
            sudo passwd -u "$usuario"
        else
            echo "Opción incorrecta"
        fi
    else
        echo "El usuario no existe"
    fi
elif [ "$opcion" -eq 6 ]; then
    read -p "Nombre del usuario: " usuario
    if id "$usuario"; then
        sudo chage -l "$usuario"
    else
        echo "El usuario no existe"
    fi
elif [ "$opcion" -eq 7 ]; then
    read -p "Nombre del usuario: " usuario
    if id "$usuario"; then
        read -p "Días máximos de validez: " maximo
        read -p "Días mínimos entre cambios: " minimo
        read -p "Días de aviso: " aviso
        sudo chage -M "$maximo" "$usuario"
        sudo chage -m "$minimo" "$usuario"
        sudo chage -W "$aviso" "$usuario"
        echo "Política de caducidad:"
        sudo chage -l "$usuario"
    else
        echo "El usuario no existe"
    fi
elif [ "$opcion" -eq 8 ]; then
    read -p "Nombre del usuario: " usuario
    if id "$usuario"; then
        sudo chage -d 0 "$usuario"
        echo "Cambio de contraseña obligatorio configurado"
    else
        echo "El usuario no existe"
    fi
else
    echo "Opción incorrecta"
fi
