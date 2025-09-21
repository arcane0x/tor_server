#!/bin/bash
echo "🛑 Stopping Apache + Tor hidden service..."
sudo systemctl stop apache2
sudo systemctl stop tor
echo "✅ Server stopped."

# remove tor & apache2
# sudo systemctl stop tor apache2 && sudo apt purge -y tor tor-geoipdb apache2 apache2-utils apache2-bin apache2-data && sudo rm -rf /var/lib/tor/my_hidden_service /var/www/html/* /etc/apache2 /etc/tor/torrc.bak && sudo apt autoremove -y

