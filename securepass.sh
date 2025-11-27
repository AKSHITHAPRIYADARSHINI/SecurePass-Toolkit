#!/bin/bash

# SecurePass EDU
# 100% Bash | Cybersecurity Password & Encryption Trainer (Safe for Education)

set -e

REQUIRED_TOOLS=(whiptail openssl)

for tool in "${REQUIRED_TOOLS[@]}"; do
    if ! command -v $tool >/dev/null 2>&1; then
        echo "Missing dependency: $tool"
        exit 1
    fi
done

REPORT="securepass_report_$(date +%Y%m%d_%H%M%S).txt"

log() {
    echo "[$(date +%T)] $1" | tee -a "$REPORT"
}

##############################################
# 1. Password Entropy Analyzer (Updated)
##############################################
password_entropy() {
    PASS=$(whiptail --title "Password Strength Test" --passwordbox "Enter a password to analyze:" 10 60 3>&1 1>&2 2>&3)
    [ -z "$PASS" ] && return

    LENGTH=${#PASS}
    CHARSET=0
    DESC="Character Sets Used:\n"

    [[ "$PASS" =~ [a-z] ]] && CHARSET=$((CHARSET+26)) && DESC+="• Lowercase letters\n"
    [[ "$PASS" =~ [A-Z] ]] && CHARSET=$((CHARSET+26)) && DESC+="• Uppercase letters\n"
    [[ "$PASS" =~ [0-9] ]] && CHARSET=$((CHARSET+10)) && DESC+="• Numbers\n"
    [[ "$PASS" =~ [\!\@\#\$\%\^\&\*\(\)\_\-\=\+\?\.\,] ]] && CHARSET=$((CHARSET+32)) && DESC+="• Special characters\n"

    # Pure bash entropy approximation:
    if [ $CHARSET -le 26 ]; then
        BITS_PER_CHAR=4
    elif [ $CHARSET -le 52 ]; then
        BITS_PER_CHAR=5
    elif [ $CHARSET -le 62 ]; then
        BITS_PER_CHAR=6
    else
        BITS_PER_CHAR=6
    fi

    ENTROPY=$((LENGTH * BITS_PER_CHAR))

    # Strength classification
    if [ $ENTROPY -lt 40 ]; then
        STRENGTH="Weak"
    elif [ $ENTROPY -lt 60 ]; then
        STRENGTH="Moderate"
    elif [ $ENTROPY -lt 80 ]; then
        STRENGTH="Strong"
    else
        STRENGTH="Very Strong"
    fi

    log "Password tested (hidden). Entropy = $ENTROPY bits, Strength = $STRENGTH"

    whiptail --title "Password Strength Result" --msgbox \
"Password Strength: $STRENGTH

Estimated Entropy: $ENTROPY bits
Password Length: $LENGTH

$DESC

How to improve:
• Use 10–14+ characters
• Mix upper, lower, numbers & symbols
• Avoid patterns or dictionary words" 20 70
}

##############################################
# 2. Hash Password (SHA-256)
##############################################
hash_password() {
    PASS=$(whiptail --title "Password Hashing" --passwordbox "Enter a password to hash (SHA-256):" 10 60 3>&1 1>&2 2>&3)
    [ -z "$PASS" ] && return

    HASH=$(echo -n "$PASS" | sha256sum | awk '{print $1}')
    log "Password hashed. Hash: $HASH"

    whiptail --title "Hash Output" --msgbox "SHA-256 Hash:\n\n$HASH" 12 60
}

##############################################
# 3. Encrypt a File (AES-256)
##############################################
encrypt_file() {
    FILE=$(whiptail --title "Encrypt File" --inputbox "Enter path to file you want to encrypt:" 10 60 3>&1 1>&2 2>&3)

    [ ! -f "$FILE" ] && whiptail --msgbox "File not found!" 8 60 && return

    OUT="${FILE}.enc"

    if openssl enc -aes-256-cbc -salt -in "$FILE" -out "$OUT"; then
        log "Encrypted: $FILE -> $OUT"
        whiptail --msgbox "File encrypted successfully:\n$OUT" 10 60
    else
        whiptail --msgbox "Encryption failed." 8 60
    fi
}

##############################################
# 4. Decrypt a File
##############################################
decrypt_file() {
    FILE=$(whiptail --title "Decrypt File" --inputbox "Enter .enc file to decrypt:" 10 60 3>&1 1>&2 2>&3)

    [ ! -f "$FILE" ] && whiptail --msgbox "File not found!" 8 60 && return

    OUT="${FILE%.enc}.dec"

    if openssl enc -aes-256-cbc -d -in "$FILE" -out "$OUT"; then
        log "Decrypted: $FILE -> $OUT"
        whiptail --msgbox "File decrypted successfully:\n$OUT" 10 60
    else
        whiptail --msgbox "Decryption failed (wrong password?)." 8 60
    fi
}

##############################################
# 5. Generate Secure Passphrase
##############################################
generate_passphrase() {
    PASS=$(openssl rand -base64 18)
    log "Generated secure passphrase."

    whiptail --title "Passphrase Generator" --msgbox \
"Secure Passphrase:\n\n$PASS\n\nStore it safely." 12 60
}

##############################################
# Main Menu
##############################################
main_menu() {
    while true; do
        CHOICE=$(whiptail --title "SecurePass EDU" --menu "Select a training module:" 20 70 12 \
        1 "Password Strength Analyzer" \
        2 "Hash a Password (SHA-256)" \
        3 "Encrypt a File (AES-256)" \
        4 "Decrypt a File" \
        5 "Generate Secure Passphrase" \
        6 "Exit Program" 3>&1 1>&2 2>&3)

        case "$CHOICE" in
            1) password_entropy ;;
            2) hash_password ;;
            3) encrypt_file ;;
            4) decrypt_file ;;
            5) generate_passphrase ;;
            6) break ;;
        esac
    done
}

##############################################
# Start Program
##############################################
whiptail --title "SecurePass EDU" --msgbox "Welcome!\nThis is a safe cybersecurity learning toolkit focused on encryption & password safety." 12 60

main_menu

echo "Report saved: $REPORT"
