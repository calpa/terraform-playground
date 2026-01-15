#!/bin/bash

# Update system
apt-get update -y
apt-get install -y golang-go nginx

# Create frontend application directory
mkdir -p /opt/frontend
cd /opt/frontend

# Create a simple Go frontend server
cat > main.go << 'EOF'
package main

import (
    "encoding/json"
    "fmt"
    "html/template"
    "log"
    "net/http"
    "net/url"
    "os"
    "time"
)

type BackendResponse struct {
    Message   string    `json:"message"`
    Timestamp time.Time `json:"timestamp"`
    Hostname  string    `json:"hostname"`
}

func homeHandler(w http.ResponseWriter, r *http.Request) {
    backendURL := os.Getenv("BACKEND_URL")
    
    // Call backend API
    resp, err := http.Get(backendURL + "/api")
    var backendData BackendResponse
    if err == nil && resp.StatusCode == 200 {
        defer resp.Body.Close()
        json.NewDecoder(resp.Body).Decode(&backendData)
    } else {
        backendData = BackendResponse{
            Message:   "Backend unavailable",
            Timestamp: time.Now(),
            Hostname:  "unknown",
        }
    }

    // HTML template
    tmpl := `
<!DOCTYPE html>
<html>
<head>
    <title>Frontend Application</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 40px; }
        .container { max-width: 800px; margin: 0 auto; }
        .header { background: #f4f4f4; padding: 20px; border-radius: 5px; }
        .backend-info { background: #e8f5e8; padding: 15px; margin: 20px 0; border-radius: 5px; }
        .timestamp { color: #666; font-size: 0.9em; }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>Frontend Application</h1>
            <p>This is the frontend application running on AWS with load balancer.</p>
        </div>
        
        <div class="backend-info">
            <h2>Backend API Response:</h2>
            <p><strong>Message:</strong> {{.Message}}</p>
            <p><strong>Backend Hostname:</strong> {{.Hostname}}</p>
            <p class="timestamp"><strong>Timestamp:</strong> {{.Timestamp.Format "2006-01-02 15:04:05"}}</p>
        </div>
        
        <div>
            <h2>Architecture:</h2>
            <ul>
                <li>Frontend served by Application Load Balancer (ALB)</li>
                <li>Backend API accessed through Network Load Balancer (NLB)</li>
                <li>Auto-healing and traffic distribution</li>
            </ul>
        </div>
    </div>
</body>
</html>`

    t := template.Must(template.New("home").Parse(tmpl))
    t.Execute(w, backendData)
}

func main() {
    port := os.Getenv("FRONTEND_PORT")
    if port == "" {
        port = "80"
    }

    http.HandleFunc("/", homeHandler)
    
    fmt.Printf("Frontend server starting on port %s\n", port)
    log.Fatal(http.ListenAndServe(":"+port, nil))
}
EOF

# Build and run the frontend application
export FRONTEND_PORT=${frontend_port}
export BACKEND_URL=${backend_url}
go build -o frontend main.go

# Create systemd service
cat > /etc/systemd/system/frontend.service << EOF
[Unit]
Description=Frontend Application
After=network.target

[Service]
Type=simple
User=root
WorkingDirectory=/opt/frontend
Environment=FRONTEND_PORT=${frontend_port}
Environment=BACKEND_URL=${backend_url}
ExecStart=/opt/frontend/frontend
Restart=always

[Install]
WantedBy=multi-user.target
EOF

# Start the frontend service
systemctl daemon-reload
systemctl enable frontend
systemctl start frontend
