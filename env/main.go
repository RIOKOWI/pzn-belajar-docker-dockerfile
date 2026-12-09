package main

import (
    "fmt"
    "net/http"
    "os"
)

func main() {
    port := os.Getenv("APP_PORT") // ambil value port dari env Dockerfile
    fmt.Println("Run app in port : " + port) // untuk log go run di port berapa
    http.HandleFunc("/", HelloServer) // function untuk handle url /
    http.ListenAndServe(":" + port, nil) // nampilin port
}

func HelloServer(w http.ResponseWriter, r *http.Request) {
    fmt.Fprintf(w, "Hello Bob") // tampilin hello bob   
}