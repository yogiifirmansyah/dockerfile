package main

import (
	"fmt"
	"log"
	"net/http"
	"os"
	"path/filepath"
	"strings"
)

var dataDir string

func main() {
	port := os.Getenv("APP_PORT")
	if port == "" {
		port = "8080" // default kalau APP_PORT tidak diset
	}

	dataDir = os.Getenv("APP_DATA")
	if dataDir == "" {
		dataDir = "data" // default folder penyimpanan
	}

	// pastikan folder data ada
	if err := os.MkdirAll(dataDir, 0755); err != nil {
		log.Fatalf("failed to create data dir %q: %v", dataDir, err)
	}

	fmt.Println("Run app in port:", port)
	http.HandleFunc("/", HelloServer)
	log.Printf("starting server on :%s", port)
	if err := http.ListenAndServe(":"+port, nil); err != nil {
		log.Fatalf("server failed: %v", err)
	}
}

func HelloServer(w http.ResponseWriter, r *http.Request) {
	// ambil nama dari path, contoh: /john -> "john"
	name := strings.TrimPrefix(r.URL.Path, "/")
	if name == "" {
		name = "World"
	}

	// respon ke client
	fmt.Fprintf(w, "Hello %s\n", name)

	// sanitasi nama file dan buat path
	filename := filepath.Base(name)
	file := filepath.Join(dataDir, filename+".txt")

	dataString := "Hello " + name
	// tulis file (os.WriteFile tersedia Go 1.16+)
	if err := os.WriteFile(file, []byte(dataString), 0644); err != nil {
		http.Error(w, "Internal Server Error", http.StatusInternalServerError)
		log.Printf("failed to write file %q: %v", file, err)
		return
	}
	log.Println("Done Write File:", file)
}
