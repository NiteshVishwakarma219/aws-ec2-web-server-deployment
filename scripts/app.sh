#!/bin/bash

# Update system
sudo apt update -y

# Install Node.js (example app layer)
sudo apt install nodejs -y
sudo apt install npm -y

# Create simple app
cat <<EOF > app.js
const http = require('http');

http.createServer((req, res) => {
    res.write("Hello from App Tier");
    res.end();
}).listen(8080);
EOF

# Run app
node app.js &