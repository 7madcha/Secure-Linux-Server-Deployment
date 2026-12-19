# Reconstructed private-CA TLS procedure

This anonymized procedure follows documented CP07. Existing-file guards were added during portfolio review; they are not a claim about the historical commands. It is explanatory, not recovered configuration or an execution transcript. Infrastructure identifiers have been anonymized for privacy. No commands below were executed for the portfolio; no keys or certificates were generated/exported. Use only a separate, private lab after adapting paths and verifying existing-file conflicts.

## Server key and request - Ubuntu

Read the real address privately and choose a new protected lab directory. Do not overwrite an existing deployment:

```bash
read -rp 'Lab server IP: ' SERVER_IP
if sudo test -e /etc/nginx/tls/server.key || sudo test -e /etc/nginx/tls/server.csr; then
  printf 'Existing server key/request found; no files changed. Use a separate lab.\n' >&2
else
  sudo install -d -m 700 /etc/nginx/tls
  sudo openssl req -new -newkey rsa:2048 -noenc \
    -keyout /etc/nginx/tls/server.key \
    -out /etc/nginx/tls/server.csr \
    -subj "/CN=$SERVER_IP" \
    -addext "subjectAltName=IP:$SERVER_IP"
  sudo chmod 600 /etc/nginx/tls/server.key
fi
```

The documented unattended Nginx key is unencrypted at rest with root-only permissions. Never copy its contents into documentation or screenshots.

## Signing authority - separate Windows Git Bash context

Work in a private CA directory outside any repository/sync release folder. The CA name below is fictional. Do not rerun over existing files.

```bash
if [ -e lab-ca.key ] || [ -e lab-ca.crt ]; then
  printf 'Existing CA files found; no files changed. Use a separate lab.\n' >&2
else
  umask 077
  openssl genpkey -algorithm RSA -pkeyopt rsa_keygen_bits:3072 \
    -aes-256-cbc -out lab-ca.key
  MSYS2_ARG_CONV_EXCL='*' openssl req -new -x509 \
    -key lab-ca.key -sha256 -days 365 \
    -subj '/CN=Portfolio Lab Root CA' \
    -addext 'basicConstraints=critical,CA:TRUE,pathlen:0' \
    -addext 'keyUsage=critical,keyCertSign,cRLSign' \
    -out lab-ca.crt
fi
```

Enter a strong CA-key passphrase interactively; never place it in a command or portfolio file. In the source workflow only the CSR moved to the signing context; the server private key stayed on Ubuntu.

## Extensions, signing and certificate-file validation

In the private signing context, after transferring only the public CSR:

```bash
read -rp 'Lab server IP: ' SERVER_IP
if [ -e server.ext ] || [ -e server.crt ]; then
  printf 'Existing extension/certificate files found; no files changed.\n' >&2
else
cat > server.ext <<EOF
basicConstraints=critical,CA:FALSE
keyUsage=critical,digitalSignature,keyEncipherment
extendedKeyUsage=serverAuth
subjectAltName=IP:$SERVER_IP
EOF
openssl x509 -req -in server.csr -CA lab-ca.crt \
  -CAkey lab-ca.key -CAcreateserial -out server.crt \
  -days 180 -sha256 -extfile server.ext
openssl verify -CAfile lab-ca.crt -purpose sslserver \
  -verify_ip "$SERVER_IP" server.crt
fi
```

Do not invent a successful result. Certificate-file validation checks a different stage from a live TLS connection. See [OpenSSL verification](https://docs.openssl.org/3.0/man1/openssl-verify/).

## Nginx and client validation

Transfer the signed public server certificate to Ubuntu, retain the server key there, and adapt nginx.conf.example. Validate configuration and actual listeners before reloading a reviewed deployment. Check global/default-server protocol policy as well as the site block: protocol selection can depend on the default server before SNI selection. See [Nginx server selection](https://nginx.org/en/docs/http/server_names.html#virtual_server_selection).

For a live check, use the private CA as a trust anchor and verify the actual IP identity. Filter output to protocol/cipher/verification fields so certificate/session identifiers are not exported. The private capture guide provides exact commands.

The source describes installing only the public root in the current Windows user's trust store. Such trust changes affect the account and should be removed when the lab ends. A Schannel best-effort revocation test is explicitly a lab exception, not a replacement for revocation/lifecycle management. No `-k` bypass is a valid trust test.

No successful verification, browser trust or negotiated protocol is claimed from these reconstructed commands; those historical outcomes remain documented but uncaptured.
