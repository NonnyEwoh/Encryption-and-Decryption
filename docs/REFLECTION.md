# Reflection Questions and Answers

These answers follow the explanations in the Activity 3 handout.

## 1. What's the difference in setup between symmetric and asymmetric encryption?

- **Symmetric encryption** uses one password or key for both encryption and decryption. It only requires setting a password; a key pair or identity setup is not needed.
- **Asymmetric encryption** uses two keys: a public key to encrypt and a private key to decrypt. A key pair must first be generated, an identity (name/email) is configured, and the private key should be protected with a passphrase.

## 2. Which one is better for personal file protection, and why?

Symmetric encryption is usually more practical for quick personal file protection on one's own machine because it is simple, fast, and does not require key-pair setup. Asymmetric encryption is useful for securely sharing files, long-term protection, authenticity, and non-repudiation when identity verification is needed.

## 3. Why is key management important in asymmetric encryption?

Asymmetric encryption depends on keeping the private key secret and ensuring that the public key being used is correct and trusted. If the private key is lost, the owner may be unable to decrypt protected files; if it is exposed, another person may be able to impersonate the owner. Using an incorrect public key can also compromise secure communication. Good key management helps maintain confidentiality, trust, and control.
