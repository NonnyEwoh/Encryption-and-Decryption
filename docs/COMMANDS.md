# Command Reference

Commands from the activity, collected for convenient reference. Run them in your Kali Linux terminal, not in Git Bash on Windows unless the relevant Linux tools and environment are available.

## OpenSSL — symmetric

```bash
echo "Confidential data belongs to me." > secret_message.txt
openssl enc -aes-256-cbc -salt -in secret_message.txt -out secret_message.enc
rm secret_message.txt
openssl enc -aes-256-cbc -d -in secret_message.enc -out decrypted_message.txt
cat decrypted_message.txt
```

## GPG — asymmetric

```bash
gpg --full-generate-key
echo "This file is protected with my public key." > public_protected.txt
gpg --encrypt --recipient "YOUR NAME OR KEY ID" public_protected.txt
rm public_protected.txt
gpg --output decrypted_public.txt --decrypt public_protected.txt.gpg
cat decrypted_public.txt
gpg --list-keys
```

Replace `YOUR NAME OR KEY ID` with your own GPG identity. Do not include passwords or private keys in command logs or repository files.
