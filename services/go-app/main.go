// Placeholder service: reports whether it can reach the rest of the stack.
package main

import (
	"encoding/json"
	"log"
	"net"
	"net/http"
	"time"
)

var dependencies = []string{"postgres:5432", "redis:6379", "temporal:7233", "openbao:8200"}

func reachable(addr string) bool {
	conn, err := net.DialTimeout("tcp", addr, 2*time.Second)
	if err != nil {
		return false
	}
	conn.Close()
	return true
}

func main() {
	http.HandleFunc("GET /healthz", func(w http.ResponseWriter, r *http.Request) {
		w.Write([]byte("ok\n"))
	})
	http.HandleFunc("GET /{$}", func(w http.ResponseWriter, r *http.Request) {
		status := map[string]bool{}
		for _, addr := range dependencies {
			status[addr] = reachable(addr)
		}
		w.Header().Set("Content-Type", "application/json")
		json.NewEncoder(w).Encode(map[string]any{"service": "go-app", "reachable": status})
	})
	log.Fatal(http.ListenAndServe(":8080", nil))
}
