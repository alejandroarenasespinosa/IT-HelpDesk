#!/bin/bash

DIR_SCRIPT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

while true; do
    echo ""
    echo "===== GESTOR UBUNTU - NEXORA SOLUTIONS (CON ACL) ====="
    echo "1. Usuarios y Grupos (script)"
    echo "2. Contraseñas (script)"
    echo "3. Consultar / Modificar permisos (chmod)"
    echo "4. Cambiar propietario y grupo (chown)"
    echo "5. Firewall UFW"
    echo "6. TCP/IP (interfaces y ping)"
    echo "7. DNS (servidores y resolución)"
    echo "8. Gestión ACL (setfacl / getfacl)"
    echo "9. Salir"
    read -p "Elige una opción: " op

    case "$op" in
        1)
            bash "$DIR_SCRIPT/adm_users_group.sh"
            ;;
        2)
            bash "$DIR_SCRIPT/adm_passwd.sh"
            ;;
        3)
            read -p "Ruta del archivo o directorio: " ruta
            if [ -e "$ruta" ]; then
                ls -ld "$ruta"
                read -p "Nuevos permisos (ej. 755, 640): " perm
                sudo chmod "$perm" "$ruta"
                ls -ld "$ruta"
            else
                echo "No existe la ruta."
            fi
            ;;
        4)
            read -p "Ruta del archivo o directorio: " ruta
            if [ -e "$ruta" ]; then
                read -p "Nuevo usuario propietario: " dueno
                read -p "Nuevo grupo propietario: " grp
                sudo chown "$dueno:$grp" "$ruta"
                ls -ld "$ruta"
            else
                echo "No existe la ruta."
            fi
            ;;
        5)
            echo "a) Estado  b) Activar  c) Desactivar  d) Permitir puerto  e) Bloquear puerto"
            read -p "Elige: " fop
            case "$fop" in
                a) sudo ufw status verbose ;;
                b) sudo ufw enable ;;
                c) sudo ufw disable ;;
                d)
                    read -p "Puerto/proto (ej. 80/tcp o 22): " pto
                    sudo ufw allow "$pto"
                    ;;
                e)
                    read -p "Puerto/proto (ej. 80/tcp o 22): " pto
                    sudo ufw deny "$pto"
                    ;;
                *) echo "Opción no válida" ;;
            esac
            ;;
        6)
            ip -br addr
            read -p "¿Hacer ping? (s/n): " resp
            if [ "$resp" = "s" ]; then
                read -p "Destino (ej. 8.8.8.8 o google.com): " dest
                ping -c 4 "$dest"
            fi
            ;;
        7)
            resolvectl status 2>/dev/null || cat /etc/resolv.conf
            read -p "Dominio a consultar (ej. ubuntu.com): " dom
            host "$dom" 2>/dev/null || nslookup "$dom" 2>/dev/null || getent hosts "$dom"
            ;;
        8)
            bash "$DIR_SCRIPT/acl_manager.sh"
            ;;
        9)
            echo "¡Hasta luego!"
            exit 0
            ;;
        *)
            echo "Opción incorrecta."
            ;;
    esac
done
