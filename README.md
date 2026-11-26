# File Encryption & Decryption on Kali Linux

A GitHub-ready documentation project for **Activity 3: File Encryption & Decryption on Kali Linux**.

This activity demonstrates:

- Symmetric encryption and decryption with OpenSSL using AES-256-CBC.
- Asymmetric encryption and decryption with GPG using a public/private key pair.
- The differences between symmetric and asymmetric encryption.

## Repository structure

```text
kali-file-encryption-github/
├── README.md
├── .gitignore
├── LICENSE
├── evidence/
│   ├── openssl/
│   └── gpg/
├── screenshots/
│   ├── openssl/
│   └── gpg/
├── docs/
│   ├── REFLECTION.md
│   └── COMMANDS.md
└── scripts/
    └── activity-checklist.sh
```

## Requirements

- Kali Linux
- OpenSSL
- GPG
- Git and Git Bash (for uploading this project to GitHub)
- A terminal for running the activity

Check that the tools are installed:

```bash
openssl version
gpg --version
git --version
```

## Part 1 — Symmetric encryption with OpenSSL

Run these commands in a working directory. The activity uses a sample message; you can replace it with your own non-sensitive test text.

1. Create the original text file:

   ```bash
   echo "Confidential data belongs to me." > secret_message.txt
   ```

2. Encrypt it with AES-256-CBC:

   ```bash
   openssl enc -aes-256-cbc -salt -in secret_message.txt -out secret_message.enc
   ```

   Enter a strong test password when prompted. Do not put passwords in this repository, screenshots, shell history, or evidence files.

3. Remove the original file, as required by the activity:

   ```bash
   rm secret_message.txt
   ```

4. Decrypt the encrypted file:

   ```bash
   openssl enc -aes-256-cbc -d -in secret_message.enc -out decrypted_message.txt
   ```

   Enter the same password used during encryption.

5. Verify the recovered content:

   ```bash
   cat decrypted_message.txt
   ```

**Evidence to save:** a screenshot showing `secret_message.enc`, and a screenshot showing the successful decryption and the output of `cat decrypted_message.txt`. Do not show the password.

## Part 2 — Asymmetric encryption with GPG

1. Generate a personal GPG key pair:

   ```bash
   gpg --full-generate-key
   ```

   Follow the prompts:
   - Choose **RSA and RSA** (option 1, if that option is displayed).
   - Choose 2048 or 4096 bits.
   - For validity, press Enter to select no expiration if that is your choice.
   - Enter your own name and email address.
   - Set a strong passphrase.

2. Create a second test message:

   ```bash
   echo "This file is protected with my public key." > public_protected.txt
   ```

3. Encrypt it for your own GPG identity:

   ```bash
   gpg --encrypt --recipient "YOUR NAME OR KEY ID" public_protected.txt
   ```

   Replace the recipient placeholder with the name or key ID associated with your own key. This creates `public_protected.txt.gpg`.

4. Remove the original file:

   ```bash
   rm public_protected.txt
   ```

5. Decrypt the encrypted file:

   ```bash
   gpg --output decrypted_public.txt --decrypt public_protected.txt.gpg
   ```

6. Verify the recovered content:

   ```bash
   cat decrypted_public.txt
   ```

7. List your public keys:

   ```bash
   gpg --list-keys
   ```

**Evidence to save:** a screenshot of `gpg --list-keys`, a screenshot showing `public_protected.txt.gpg`, and a screenshot showing successful decryption and the recovered message.

> **Key safety:** Never upload your private key, secret keyring, passphrase, or unencrypted sensitive files to GitHub. Do not put private-key exports in `evidence/` or `screenshots/`. The key listing should show only public-key information; review screenshots before committing.

## Evidence and screenshots

Place your own genuine terminal screenshots in the matching folders:

- `screenshots/openssl/` — encrypted file and successful OpenSSL decryption.
- `screenshots/gpg/` — public key listing, encrypted `.gpg` file, and successful GPG decryption.
- `evidence/openssl/` and `evidence/gpg/` — optional text logs or redacted command output.

Use descriptive filenames, for example:

```text
screenshots/openssl/01-encrypted-file.png
screenshots/openssl/02-decryption-result.png
screenshots/gpg/01-public-key-list.png
screenshots/gpg/02-encrypted-file.png
screenshots/gpg/03-decryption-result.png
```

The folders are intentionally supplied empty. Add your own screenshots after completing the commands; no sample screenshots or fabricated results are included.

## Reflection

See [`docs/REFLECTION.md`](docs/REFLECTION.md) for the three reflection questions and answers based on the activity handout.

## Upload this project to GitHub using Git Bash

1. Extract this ZIP file.
2. Open Git Bash inside the extracted `kali-file-encryption-github` folder.
3. Configure Git if you have not already:

   ```bash
   git config --global user.name "Your Name"
   git config --global user.email "you@example.com"
   ```

4. Initialize and commit the project:

   ```bash
   git init
   git add .
   git status
   git commit -m "Document Kali Linux file encryption activity"
   ```

5. Create an **empty** repository on GitHub (do not initialize it with a README if you already have this README).
6. Connect your local folder to the GitHub repository. Replace the URL with your repository URL:

   ```bash
   git branch -M main
   git remote add origin https://github.com/YOUR-USERNAME/YOUR-REPOSITORY.git
   git push -u origin main
   ```

If `origin` already exists, inspect it with `git remote -v` and update it with `git remote set-url origin YOUR-REPOSITORY-URL` rather than adding it again.

## Completion checklist

- [ ] OpenSSL encrypted the test file.
- [ ] Original OpenSSL plaintext file was removed.
- [ ] OpenSSL decryption recovered the expected message.
- [ ] GPG key pair was generated.
- [ ] GPG encrypted the second test file for the selected recipient.
- [ ] Original GPG plaintext file was removed.
- [ ] GPG decryption recovered the expected message.
- [ ] Public key listing was captured.
- [ ] Required screenshots were added and reviewed for secrets.
- [ ] Reflection questions were answered.
- [ ] Repository was committed and pushed to GitHub.

## Source

The activity steps and reflection prompts in this repository are organized from the supplied **Activity 3 solution.pdf** (4 pages). This repository is a documentation template; complete the practical work and add your own evidence before submission.
