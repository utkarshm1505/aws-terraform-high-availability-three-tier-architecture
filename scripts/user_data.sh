
#!/bin/bash
set -euxo pipefail

dnf install -y python3

mkdir -p /opt/ecommerce
mkdir -p /etc/ecommerce

cat > /opt/ecommerce/app.py <<'APP_PY'
${app_source}
APP_PY

cat > /opt/ecommerce/requirements.txt <<'REQUIREMENTS'
${requirements_source}
REQUIREMENTS

python3 -m venv /opt/ecommerce/venv

/opt/ecommerce/venv/bin/pip install --upgrade pip
/opt/ecommerce/venv/bin/pip install --no-cache-dir -r /opt/ecommerce/requirements.txt
/opt/ecommerce/venv/bin/pip install --no-cache-dir cryptography

cat > /etc/ecommerce/ecommerce.env <<'ENVVARS'
DB_HOST=${db_host}
DB_NAME=${db_name}
DB_USER=${db_username}
DB_PASSWORD=${db_password}
ENVVARS

chmod 600 /etc/ecommerce/ecommerce.env

cat > /etc/systemd/system/ecommerce.service <<'SERVICE'
[Unit]
Description=E-commerce demo Flask application
After=network-online.target
Wants=network-online.target

[Service]
Type=simple
WorkingDirectory=/opt/ecommerce
EnvironmentFile=/etc/ecommerce/ecommerce.env
ExecStart=/opt/ecommerce/venv/bin/python /opt/ecommerce/app.py
Restart=always
RestartSec=5

[Install]
WantedBy=multi-user.target
SERVICE

systemctl daemon-reload
systemctl enable ecommerce
systemctl restart ecommerce
