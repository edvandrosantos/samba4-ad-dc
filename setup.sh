#!/bin/bash

# Autor: Edvandro Amancio

# ==============================
# DOMÍNIO
# ==============================

NOMEDOMINIO=$(whiptail \
    --title "Domínio" \
    --inputbox "Digite o domínio:\n\nExemplo: dominio.local" \
    10 50 \
    3>&1 1>&2 2>&3
)

# Transforma o domínio em maiúsculas para o REALM
REALM="${NOMEDOMINIO^^}"


# ==============================
# NETBIOS
# ==============================

DOMAIN=$(whiptail \
    --title "Domínio NetBIOS" \
    --inputbox "Digite o nome NetBIOS:\n\nExemplo: DOMINIO" \
    10 50 \
    3>&1 1>&2 2>&3
)

DOMAIN="${DOMAIN^^}"


# ==============================
# SENHA DO ADMINISTRADOR
# ==============================

ADMIN_PASSWORD=$(whiptail \
    --title "Senha do Administrador" \
    --passwordbox "Digite a senha do Administrator:" \
    10 50 \
    3>&1 1>&2 2>&3
)


# ==============================
# DNS FORWARDER
# ==============================

DNS_FORWARDER=$(whiptail \
    --title "DNS Forwarder" \
    --inputbox "Digite o DNS Forwarder:\n\nExemplo: 8.8.8.8" \
    10 50 \
    "8.8.8.8" \
    3>&1 1>&2 2>&3
)


# ==============================
# GRAVAR ENV.SH
# ==============================

cat > env.sh <<EOF
REALM=$REALM
DOMAIN=$DOMAIN
ADMIN_PASSWORD=$ADMIN_PASSWORD
DNS_FORWARDER=$DNS_FORWARDER
EOF

chmod 600 env.sh


# ==============================
# RESULTADO
# ==============================

whiptail \
    --title "Configuração concluída" \
    --msgbox "O arquivo env.sh foi configurado com sucesso." \
    8 50

# ==============================
# AJUSTANDO O HOSTNAME
# ==============================
sed -i -E "s/^([[:space:]]*).*hostname.*/\1hostname: $HOSTNAME/" docker-compose.yml


# ==============================
# INICIADO O AD SAMBA
# ==============================
#docker compose up -d --build