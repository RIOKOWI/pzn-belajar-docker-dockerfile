package main

import (
	"fmt"
	"net/http"
)


func main (){
	http.HandleFunc("/", HelloServer) // func HelloServer handle url /
	http.ListenAndServe(":8080", nil) // running di port 8080
}

func HelloServer(w http.ResponseWriter, r *http.Request){ // func HelloServer mengirim response & berisi informasi http reuqest
	fmt.Fprintf(w, "Hello Bob"); // kirim Hello Bob jika ada yang response url /
}