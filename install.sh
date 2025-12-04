#!/bin/bash

echo "=== INSTALL DEPENDENCIES ==="

sudo apt install git build-essential cmake automake libtool autoconf -y


echo "=== DOWNLOAD XMRIG ==="

cd /opt

sudo wget https://github.com/xmrig/xmrig/releases/download/v6.24.0/xmrig-6.24.0-jammy-x64.tar.gz -O xmrig.tar.gz

sudo tar -xvf xmrig.tar.gz

sudo mv xmrig-6.24.0 xmrig

sudo rm xmrig.tar.gz


echo "=== BUAT CONFIG.JSON ==="

sudo tee /opt/xmrig/config.json > /dev/null <<EOF

{

  "autosave": true,

  "cpu": {

    "enabled": true,

    "priority": 3,

    "max-threads-hint": 80

  },

  "pools": [

    {

      "url": "gulf.moneroocean.stream:443",

      "user": "49argyvdUtK3i9oHZNbeEpDmofzbMBTg1TWVWXcRoHtqR2FYADUCfB28j88kjU1LnXS1Wc2CEsee6DYw1k4r7dDg615BAcC",

      "pass": "Server01",

      "tls": true

    }

  ]

}

EOF


echo "=== BUAT SERVICE SYSTEMD ==="

sudo tee /etc/systemd/system/xmrig.service > /dev/null <<EOF

[Unit]

Description=XMRig Service

After=network.target


[Service]

ExecStart=/opt/xmrig/xmrig

WorkingDirectory=/opt/xmrig

Restart=always

RestartSec=5

User=root

LimitNOFILE=1048576

Nice=10

CPUWeight=50


[Install]

WantedBy=multi-user.target

EOF


echo "=== ENABLE & START SERVICE ==="

sudo systemctl daemon-reload

sudo systemctl enable xmrig

sudo systemctl start xmrig


echo "=== SELESAI! XMRig sekarang berjalan otomatis ==="

systemctl status xmrig --no-pager
