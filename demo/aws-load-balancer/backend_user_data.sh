#!/bin/bash

# Update system
apt-get update -y
apt-get install -y golang-go

# Create backend application directory
mkdir -p /opt/backend
cd /opt/backend

# Create a simple Go backend server
cat > main.go << 'EOF'
package main

import (
    "encoding/json"
    "fmt"
    "log"
    "net/http"
    "os"
    "time"
)

type Response struct {
    Message   string    `json:"message"`
    Timestamp time.Time `json:"timestamp"`
    Hostname  string    `json:"hostname"`
}

func healthHandler(w http.ResponseWriter, r *http.Request) {
    hostname, _ := os.Hostname()
    response := Response{
        Message:   "Backend is healthy",
        Timestamp: time.Now(),
        Hostname:  hostname,
    }
    
    w.Header().Set("Content-Type", "application/json")
    json.NewEncoder(w).Encode(response)
}

func apiHandler(w http.ResponseWriter, r *http.Request) {
    hostname, _ := os.Hostname()
    response := Response{
        Message:   "Hello from Backend API!",
        Timestamp: time.Now(),
        Hostname:  hostname,
    }
    
    w.Header().Set("Content-Type", "application/json")
    json.NewEncoder(w).Encode(response)
}

func main() {
    port := os.Getenv("BACKEND_PORT")
    if port == "" {
        port = "8080"
    }

    http.HandleFunc("/health", healthHandler)
    http.HandleFunc("/api", apiHandler)
    
    fmt.Printf("Backend server starting on port %s\n", port)
    log.Fatal(http.ListenAndServe(":"+port, nil))
}
EOF

# Build and run the backend application
export BACKEND_PORT=${backend_port}
go build -o backend main.go

# Create systemd service
cat > /etc/systemd/system/backend.service << EOF
[Unit]
Description=Backend Application
After=network.target

[Service]
Type=simple
User=root
WorkingDirectory=/opt/backend
Environment=BACKEND_PORT=${backend_port}
ExecStart=/opt/backend/backend
Restart=always

[Install]
WantedBy=multi-user.target
EOF

# Start the backend service
systemctl daemon-reload
systemctl enable backend
systemctl start backend
