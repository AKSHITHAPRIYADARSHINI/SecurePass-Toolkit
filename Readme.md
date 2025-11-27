# SecurePass Toolkit 🔐  
**An Interactive Password Strength & Encryption Toolkit (100% Bash + Whiptail UI)**

SecurePass Toolkit is an educational cybersecurity project built entirely in **Bash**, designed to teach users about password security, entropy, hashing, encryption, and secure passphrase generation.  
It runs natively on **Kali Linux** and uses a simple **terminal-based UI** built with `whiptail`.

---

## 🎯 Project Purpose

This project is created for **educational and learning purposes**—specifically to help beginner and intermediate cybersecurity students understand:

- How password entropy is calculated  
- Why some passwords are stronger than others  
- How hashing works (SHA-256)  
- How to encrypt data with AES-256-CBC  
- How to generate secure passphrases  
- How to interact with Bash-based UI menus  

SecurePass Toolkit acts like a small *password-security mini-lab* on your own Kali machine.

---

## ✨ Features

### 🔹 **Password Strength Check**
- Tests passwords based on:
  - Length  
  - Character variety  
  - Presence of uppercase/lowercase/digits/symbols  
- Displays strength categories:
  - **Very Weak**
  - **Weak**
  - **Moderate**
  - **Strong**
  - **Very Strong**

---

### 🔹 **SHA-256 Hashing**
- Input any password  
- SecurePass converts it into a SHA-256 hash  
- No plaintext password is stored or logged  

---

### 🔹 **AES-256 Encryption**
- Enter any text  
- Encrypt it using `openssl enc -aes-256-cbc`  
- Store encrypted output safely  

---

### 🔹 **Secure Random Passphrase Generator**
- Generate a 20–50-character passphrase  
- Includes full character set  
- Created using `/dev/urandom`  

---

### 🔹 **Whiptail UI**
- Clean menu  
- Easy to navigate  
- 100% terminal friendly  

---

## 📦 Installation

Clone the repository:

```bash
git clone https://github.com/AKSHITHAPRIYADARSHINI/SecurePass-Toolkit.git

cd SecurePass-Toolkit

Make the script executable:

chmod +x securepass.sh

▶️ Usage

Run the program:

./securepass.sh


The UI menu will appear, allowing you to:

Test password strength

Generate hashed passwords

Encrypt text

Generate random passphrases

Exit safely

🛠 Requirements

Already available by default on Kali Linux:

Bash

OpenSSL

Whiptail

Coreutils

Install missing dependency (bc):

sudo apt install bc -y

📚 Educational Value

SecurePass Toolkit teaches:

Practical Bash scripting

Cryptographic concepts

Secure password design

Linux UI automation

Encryption fundamentals

Perfect for students, beginners, CTF learners, and cybersecurity portfolio projects.

📝 Author

Akshitha Priyadarshini Murugan (https://github.com/AKSHITHAPRIYADARSHINI/SecurePass-Toolkit.git)

⭐ Contribute

Feel free to fork the project, submit issues, or suggest improvements.

📌 Final Notes

This tool is meant strictly for educational purposes, not for malicious use.