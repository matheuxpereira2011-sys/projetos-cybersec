
#!/bin/bash

# ==========================================
# FLIPPER PHONE v0.2
# Terminal Edition
# ==========================================

VERSION="0.2"

GREEN='\033[0;32m'
CYAN='\033[0;36m'
BLUE='\033[0;34m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
WHITE='\033[1;37m'
RESET='\033[0m'

FILES="./flipper_phone_files"

mkdir -p "$FILES"

loading() {
    echo -ne "${CYAN}$1 "
    for i in {1..20}; do
        echo -ne "█"
        sleep 0.035
    done
    echo -e "${GREEN} OK${RESET}"
}

header() {
    clear
    echo -e "${CYAN}"
    echo "╔══════════════════════════════════════╗"
    echo "║                                      ║"
    echo "║           FLIPPER PHONE              ║"
    printf "║               v%-21s ║\n" "$VERSION"
    echo "║                                      ║"
    echo "╠══════════════════════════════════════╣"
    echo -e "${RESET}"
}

pause() {
    echo
    read -p "Pressione ENTER para continuar..."
}

unsupported() {
    echo
    echo -e "${RED}FUNÇÃO NÃO SUPORTADA!${RESET}"
    echo -e "${YELLOW}Talvez a merda do seu dispositivo"
    echo "não tenha esse módulo KKKKK${RESET}"
    pause
}

module() {
    local name="$1"
    local description="$2"
    local info="$3"

    while true; do
        header
        echo -e "${GREEN} $name ${RESET}"
        echo "--------------------------------------"
        echo "$description"
        echo
        echo "[1] Executar módulo"
        echo "[2] Informações"
        echo "[0] Voltar"
        echo
        read -p "FLIPPER > " option

        case "$option" in
            1)
                loading "Inicializando módulo"
                unsupported
                ;;
            2)
                header
                echo -e "${CYAN}$info${RESET}"
                pause
                ;;
            0) break ;;
            *) echo "Opção inválida"; sleep 1 ;;
        esac
    done
}

file_manager() {
    while true; do
        header
        echo -e "${GREEN}FILE MANAGER${RESET}"
        echo "--------------------------------------"
        echo "[1] Listar arquivos"
        echo "[2] Criar arquivo"
        echo "[3] Excluir arquivo"
        echo "[0] Voltar"
        read -p "FLIPPER > " op

        case "$op" in
            1)
                ls -lah "$FILES"
                pause
                ;;
            2)
                read -p "Nome do arquivo: " name
                if [[ "$name" =~ ^[a-zA-Z0-9_.-]+$ ]]; then
                    touch "$FILES/$name"
                    echo "Arquivo criado!"
                else
                    echo "Nome inválido."
                fi
                pause
                ;;
            3)
                read -p "Nome do arquivo: " name
                if [[ "$name" =~ ^[a-zA-Z0-9_.-]+$ ]] &&
                   [ -f "$FILES/$name" ]; then
                    rm -- "$FILES/$name"
                    echo "Arquivo excluído!"
                else
                    echo "Arquivo não encontrado."
                fi
                pause
                ;;
            0) break ;;
            *) echo "Opção inválida"; sleep 1 ;;
        esac
    done
}

settings() {
    while true; do
        header
        echo -e "${GREEN}CONFIGURAÇÕES${RESET}"
        echo "--------------------------------------"
        echo "[1] Informações do sistema"
        echo "[2] Testar interface"
        echo "[3] Ver versão"
        echo "[0] Voltar"
        read -p "FLIPPER > " op

        case "$op" in
            1)
                uname -a
                pause
                ;;
            2)
                loading "Testando interface"
                echo "Terminal operacional!"
                pause
                ;;
            3)
                echo "Flipper Phone v$VERSION"
                pause
                ;;
            0) break ;;
            *) echo "Opção inválida"; sleep 1 ;;
        esac
    done
}

while true; do
    header

    echo -e "${GREEN}DEVICE STATUS${RESET}"
    echo "STATUS: ONLINE"
    echo "DEVICE: LINUX TERMINAL"
    echo "INTERFACE: CLI"
    echo "--------------------------------------"

    echo -e "${WHITE}"
    echo "[01] Sub-GHz"
    echo "[02] RFID 125 kHz"
    echo "[03] NFC 13.56 MHz"
    echo "[04] Infrared"
    echo "[05] Bluetooth LE"
    echo "[06] Wi-Fi"
    echo "[07] GPIO"
    echo "[08] BadUSB"
    echo "[09] iButton"
    echo "[10] U2F"
    echo "[11] USB HID"
    echo "[12] File Manager"
    echo "[13] Settings"
    echo "[14] About"
    echo "[00] Shutdown"
    echo -e "${RESET}"

    echo "--------------------------------------"
    read -p "FLIPPER PHONE > " choice

    case "$choice" in
        1|01)
            module "SUB-GHZ" "Diagnóstico de rádio frequência." \
            "Frequência: depende do hardware
Status: módulo não detectado"
            ;;
        2|02)
            module "RFID" "Interface RFID 125 kHz." \
            "Frequência: 125 kHz
Status: leitor não detectado"
            ;;
        3|03)
            module "NFC" "Interface NFC." \
            "Frequência: 13.56 MHz
Status: módulo não detectado"
            ;;
        4|04)
            module "INFRARED" "Gerenciamento de controles IR." \
            "Funções: biblioteca de códigos IR
Status: transmissor não detectado"
            ;;
        5|05)
            module "BLUETOOTH LE" "Diagnóstico Bluetooth." \
            "Protocolo: BLE
Status: adaptador não verificado"
            ;;
        6|06)
            module "WI-FI" "Diagnóstico de rede." \
            "Funções: informações de interfaces
Status: adaptador não verificado"
            ;;
        7|07)
            module "GPIO" "Interface eletrônica." \
            "Protocolos: UART / SPI / I2C
Status: GPIO não detectado"
            ;;
        8|08)
            module "BADUSB" "Visualizador de scripts USB." \
            "Modo: simulação
Execução: desativada"
            ;;
        9|09)
            module "IBUTTON" "Interface iButton." \
            "Status: leitor não detectado"
            ;;
        10)
            module "U2F" "Autenticação de segurança." \
            "Status: dispositivo não detectado"
            ;;
        11)
            module "USB HID" "Diagnóstico USB HID." \
            "Status: dispositivo não detectado"
            ;;
        12)
            file_manager
            ;;
        13)
            settings
            ;;
        14)
            header
            echo "FLIPPER PHONE v$VERSION"
            echo "Terminal Edition"
            echo "Sistema: Bash"
            echo "Interface: CLI"
            echo "Desenvolvedor: Nexus"
            pause
            ;;
        0|00)
            clear
            echo -e "${RED}Desligando Flipper Phone...${RESET}"
            sleep 1
            echo "Até a próxima, Operador!"
            exit 0
            ;;
        *)
            echo -e "${RED}Opção inválida!${RESET}"
            sleep 1
            ;;
    esac
done

