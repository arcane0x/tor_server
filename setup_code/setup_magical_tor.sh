#!/bin/bash

# ===========================
# Ultimate Magical Tor Hidden Service Setup
# ===========================

echo "Updating system..."
sudo apt update -y && sudo apt upgrade -y

echo "Installing Tor and Apache..."
sudo apt install -y tor tor-geoipdb apache2

# Hidden service directory
HIDDEN_SERVICE_DIR="/var/lib/tor/my_hidden_service"

# Check if directory exists
if [ -d "$HIDDEN_SERVICE_DIR" ]; then
    echo "Hidden service directory already exists. Using existing keys to preserve your .onion address..."
else
    echo "Creating hidden service directory at $HIDDEN_SERVICE_DIR..."
    sudo mkdir -p $HIDDEN_SERVICE_DIR
    sudo chown -R debian-tor:debian-tor $HIDDEN_SERVICE_DIR
    sudo chmod 700 $HIDDEN_SERVICE_DIR
fi

# Backup existing torrc
TORRC_FILE="/etc/tor/torrc"
echo "Backing up current torrc..."
sudo cp $TORRC_FILE "${TORRC_FILE}.bak"

# Add hidden service config if not already present
if ! grep -q "HiddenServiceDir $HIDDEN_SERVICE_DIR" $TORRC_FILE; then
    echo "Configuring Tor hidden service..."
    sudo bash -c "cat >> $TORRC_FILE" <<EOL

# Hidden service configuration
HiddenServiceDir $HIDDEN_SERVICE_DIR
HiddenServicePort 80 127.0.0.1:8080
EOL
else
    echo "Tor hidden service already configured in torrc."
fi

# Restart Tor
echo "Restarting Tor..."
sudo systemctl restart tor

# Configure Apache to use port 8080
echo "Configuring Apache..."
sudo sed -i 's/Listen 80/Listen 8080/' /etc/apache2/ports.conf
sudo systemctl restart apache2
# sudo systemctl enable apache2

# Create ultimate magical fantasy homepage
echo "Creating ultimate magical fantasy homepage..."
FANTASY_HTML="/var/www/html/index.html"
sudo bash -c "cat > $FANTASY_HTML" <<'EOL'
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>✨ Realm of Shadows ✨</title>
<style>
body {
    margin: 0;
    padding: 0;
    height: 100vh;
    overflow: hidden;
    display: flex;
    flex-direction: column;
    justify-content: center;
    align-items: center;
    font-family: 'Papyrus', fantasy;
    color: #e0e0ff;
    background: linear-gradient(0deg, #0a0a1a, #000022);
    animation: bgPulse 20s infinite alternate;
}
@keyframes bgPulse {
    0% { background: linear-gradient(0deg, #0a0a1a, #000022); }
    50% { background: linear-gradient(0deg, #1a0a3a, #000033); }
    100% { background: linear-gradient(0deg, #0a0a1a, #000022); }
}
h1 {
    font-size: 3em;
    color: #ffcc00;
    text-shadow: 0 0 10px #ffcc00, 0 0 20px #ffcc00, 0 0 30px #ffcc00;
    animation: glow 2s infinite alternate;
    cursor: default;
}
h1:hover {
    text-shadow: 0 0 20px #ffdd33, 0 0 40px #ffdd33, 0 0 60px #ffdd33;
}
p {
    font-size: 1.5em;
    margin-top: 20px;
    text-shadow: 0 0 5px #aaaaff;
    text-align: center;
    max-width: 600px;
    animation: floatText 3s ease-in-out infinite alternate;
    cursor: default;
}
@keyframes glow {
    from { text-shadow: 0 0 10px #ffcc00; }
    to { text-shadow: 0 0 20px #ffdd33; }
}
@keyframes floatText {
    0% { transform: translateY(0px); }
    100% { transform: translateY(-15px); }
}
.star, .rune {
    position: absolute;
    border-radius: 50%;
}
.star {
    width: 2px;
    height: 2px;
    background: white;
    animation: twinkle 2s infinite alternate;
}
@keyframes twinkle {
    0% { opacity: 0.2; }
    100% { opacity: 1; }
}
.rune {
    font-size: 20px;
    color: #ff88ff;
    font-weight: bold;
    opacity: 0.7;
}
</style>
</head>
<body>
<h1>🌌 Welcome, Traveler 🌌</h1>
<p>You have entered the mystical realm hidden within the shadows of the Tor network.<br>
May your journey through the enchanted web be safe and magical.</p>

<script>
// Floating stars
for(let i=0; i<100; i++){
    let star = document.createElement('div');
    star.className = 'star';
    star.style.top = Math.random() * window.innerHeight + 'px';
    star.style.left = Math.random() * window.innerWidth + 'px';
    star.style.width = star.style.height = Math.random()*3 + 1 + 'px';
    star.style.animationDuration = (Math.random()*3 + 1) + 's';
    document.body.appendChild(star);
}

// Magical particles following mouse
let particles = [];
document.addEventListener('mousemove', e => {
    for(let i=0; i<3; i++){
        let p = document.createElement('div');
        p.style.position = 'absolute';
        p.style.width = p.style.height = (Math.random()*4 + 2) + 'px';
        p.style.background = 'radial-gradient(circle, #ffccff, #8800ff)';
        p.style.borderRadius = '50%';
        p.style.left = e.pageX + 'px';
        p.style.top = e.pageY + 'px';
        p.style.pointerEvents = 'none';
        document.body.appendChild(p);
        particles.push(p);
        setTimeout(()=>{ p.remove(); particles.shift(); }, 1000);
    }
});

// Floating magical runes
const runeChars = ["✦","✧","❂","☽","☾","★","☀"];
for(let i=0; i<20; i++){
    let rune = document.createElement('div');
    rune.className = 'rune';
    rune.innerText = runeChars[Math.floor(Math.random()*runeChars.length)];
    rune.style.top = Math.random()*window.innerHeight + 'px';
    rune.style.left = Math.random()*window.innerWidth + 'px';
    document.body.appendChild(rune);

    let angle = Math.random()*2*Math.PI;
    let speed = 0.3 + Math.random()*0.7;

    function animateRune() {
        let top = parseFloat(rune.style.top);
        let left = parseFloat(rune.style.left);
        rune.style.top = top + Math.sin(angle)*speed + 'px';
        rune.style.left = left + Math.cos(angle)*speed + 'px';
        requestAnimationFrame(animateRune);
    }
    animateRune();
}
</script>
</body>
</html>
EOL

# Wait for Tor to generate the hostname (if first run)
echo "Waiting for Tor to ensure .onion address is available..."
sleep 10

# Display the .onion address
if [ -f "$HIDDEN_SERVICE_DIR/hostname" ]; then
    echo "Your permanent Tor hidden service is available at:"
    sudo cat $HIDDEN_SERVICE_DIR/hostname
else
    echo "Error: .onion hostname not found. Check Tor logs with: sudo journalctl -u tor -f"
fi

echo "Setup complete! Your Apache server runs on port 8080 and is accessible via Tor."
echo "⚠️ Keep the $HIDDEN_SERVICE_DIR directory intact to preserve your .onion address."
