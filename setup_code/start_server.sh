#!/bin/bash
echo "🌙 Starting Apache + Tor hidden service..."
sudo systemctl start apache2
sudo systemctl start tor
echo "✅ Server started. Your onion link is:"
sudo cat /var/lib/tor/my_hidden_service/hostname
