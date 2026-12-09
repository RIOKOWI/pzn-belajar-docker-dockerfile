# Docker Dockerfile
[https://docs.google.com/presentation/d/1bW0-88g_s54-X_rBLaZ-N2EhW3HngAZSN6UInyBlIn8/edit?slide=id.p#slide=id.p](https://docs.google.com/presentation/d/1bW0-88g_s54-X_rBLaZ-N2EhW3HngAZSN6UInyBlIn8/edit?slide=id.p#slide=id.p)

---

# Repositories in the Same Universe(learning curve)
- [https://github.com/RIOKOWI/pzn-belajar-docker-dasar](https://github.com/RIOKOWI/pzn-belajar-docker-dasar)
- [https://github.com/RIOKOWI/pzn-belajar-docker-dockerfile](https://github.com/RIOKOWI/pzn-belajar-docker-dockerfile)
- [https://github.com/RIOKOWI/pzn-belajar-docker-compose](https://github.com/RIOKOWI/pzn-belajar-docker-compose)

---

# Pengenalan Dockerfile
## Pengenalan Dockerfile
- Pada kelas Docker Dasar, kita sudah banyak belajar bagaimana cara kerja Docker, dari menggunakan Docker Image, sampai membuat Docker Container
- Sekarang bagaimana jika kita ingin membuat Docker Image sendiri?
- Pembuatan Docker Image bisa dilakukan dengan menggunakan instruksi yang kita simpan di dalam file Dockerfile


## Dockerfile
- Dockerfile adalah file text yang berisi semua perintah yang bisa kita gunakan untuk membuat sebuah Docker Image
- Anggap saja semua instruksi untuk, menjalankan aplikasi kita, kita simpan di dalam Dockerfile, nanti Dockerfile tersebut akan dieksekusi sebagai perintah untuk membuat Docker Image


## Docker Build
- Untuk membuat Docker Image dari Dockerfile, kita bisa menggunakan perintah docker build.
- Saat membuat Docker Image dengan docker build, nama image secara otomatis akan dibuat random, dan biasanya kita ingin menambahkan nama/tag pada image nya, kita bisa mengubahnya dengan menambahkan perintah -t
- Misal berikut adalah contoh cara menggunakan docker build :

```docker
docker build -t khannedy/app:1.0.0  folder-dockerfile
docker build -t khannedy/app:1.0.0 -t khannedy/app:latest folder-dockerfile
```

---

# Dockerfile Format
## Dockerfile Format

- Seperti namanya, Dockerfile biasanya dibuat dalam sebuah file dengan nama Dockerfile, tidak memiliki extension apapun
- Walaupun sebenarnya bisa saja kita membuat dengan nama lain, nama direkomendasikan menggunakan nama Dockerfile


## Instruction Format

- Secara sederhana berikut adalah format untuk file Dockerfile :
```docker
# Komentar
INSTRUCTION arguments
```
- `#` digunakan untuk menambah komentar, kode dalam baris tersebut secara otomatis dianggap komentar
- INSTRUCTION adalah perintah yang digunakan di Dockerfile, ada banyak perintah yang tersedia, dan penulisan perintahnya case insensitive, sehingga kita bisa gunakan huruf besar atau kecil. Namun rekomendasinya adalah menggunakan UPPPER CASE
- Arguments adalah data argument untuk INSTRUCTION, yang menyesuaikan dengan jenis INSTRUCTION yang digunakan


---


# From Instruction
## From Instruction
- Saat kita membuat Docker Image, biasanya perintah pertama adalah melakukan build stage dengan instruksi FROM
- FROM digunakan untuk membuat build stage dari image yang kita tentukan
- Biasanya, jarang sekali kita akan membuat Docker Image dari scratch (kosongan), biasanya kita akan membuat Docker Image dari Docker Image lain yang sudah ada
- Untuk menggunakan FROM, kita bisa gunakan perintah :
```docker
FROM image:version
```
- cari docker image : [https://hub.docker.com/](https://hub.docker.com/)

## Kode : FROM Instruction
```docker
# from = ambil dari image yang tersedia, alpine:3 = image:versi image, kalo gak disebutin version akan default nya latest
FROM alpine:3
```

## Kode : Docker Build
```docker
<!-- build = download/build image dari dockerfile, -t = kasih nama tag image nya, rioachyar04/from from = usernamaDockerHub/versionImageKita executeFolder -->
docker build -t rioachyar04/from from
```

contoh di file :
- [from\Dockerfile](from\Dockerfile)
- [script.sh](script.sh)

---

# Run Instruction
## Run Instruction


- RUN adalah sebuah instruksi untuk mengeksekusi perintah di dalam image pada saat build stage. 
- Hasil perintah RUN akan di commit dalam perubahan image tersebut, jadi perintah RUN akan dieksekusi pada saat proses docker build saja, setelah menjadi Docker Image, perintah tersebut tidak akan dijalankan lagi. 
- Jadi ketika kita menjalankan Docker Container dari Image tersebut, maka perintah RUN tidak akan dijalankan lagi.

## Run Instruction Format
- Perintah RUN memiliki 2 format :
- RUN command
- RUN [“executable”, “argument”, “...”]


## Kode : Run Instruction
```docker
RUN mkdir hello # mkdir = buat folder, hello = nama folder nya
RUN echo "hello bob" > "hello/bob.txt" # echo = print teks, > = masukan teks ke, "hello/bob.txt" = file bob.txt di dalam folder hello
RUN cat "hello/bob.txt" # cat = lihat isi dalam file, "hello/bob.txt" = path file yang mau di lihat isinya
```

## Kode : Docker Build
```
docker build -t rioachyar04/run run # buat image baru
```

## Display Output
- Secara default, di docker terbaru tidak akan menampilkan tulisan detail dari build-nya
- Jika kita ingin menampilkan detailnya, kita bisa gunakan perintah --progress=plain
- Selain itu juga docker build juga melakukan cache, jika kita ingin mengulangi lagi tanpa menggunakan cache, kita bisa gunakan perintah --no-cache


contoh di file :
- [run\Dockerfile](run\Dockerfile)
- [script.sh](script.sh)

---

# Command Instruction
## Command Instructio
- CMD atau Command, merupakan instruksi yang digunakan ketika Docker Container berjalan
- CMD tidak akan dijalankan ketika proses build, namun dijalankan ketika Docker Container berjalan
- Dalam Dockerfile, kita tidak bisa menambah lebih dari satu instruksi CMD, jika kita tambahkan lebih dari satu instruksi CMD, maka yang akan digunakan untuk menjalankan Docker Container adalah instruksi CMD yang terakhir


## Command Instruction Format
- Perintah CMD memiliki beberapa format :
- CMD command param param
- CMD [“executable”, “param”, “param”]
- CMD [“param”, “param”], akan menggunakan executable ENTRY POINT, yang akan dibahas di chapter terpisah


## Kode : Command Instruction
```
FROM alpine:3 # biasa ambil image yang udah ada

RUN mkdir hello # mkdir = buat folder, hello = nama folder nya
RUN echo "hello bob" > "hello/bob.txt" # echo = print teks, > = masukan teks ke, "hello/bob.txt" = file bob.txt di dalam folder hello

CMD cat "hello/bob.txt" # CMD = di execute ketika run container saja, cat = lihat isi dalam file, "hello/bob.txt" = path file yang mau di lihat isinya
```

## Kode : Docker Build
```
docker build -t rioachyar04/cmd cmd # buat image baru
```

## Kode : Docker Container
```
docker container create --name cmd rioachyar04/cmd # membuat docker container dengan nama cmd dari/menggunakan image rioachyar04/cmd
# 9d0cd4d195c4c1bafa8ae63b6e6b92a7303b47cd4bfcec6dbac55aca9ea52079 # id container
docker container start cmd # menjalankan container cmd
# cmd # start langsung mati karna cuma perintah cat doang
docker container logs cmd # melihat isi logs container cmd
# hello bob # isi logs container cmd = output dari perintah cat
```


contoh di file :
- [cmd\Dockerfile](cmd\Dockerfile)
- [script.sh](script.sh)

---


# Label Instruction
## Label Instruction
- Instruksi LABEL merupakan instruksi yang digunakan untuk menambahkan metadata ke dalam Docker Image yang kita buat
- Metadata adalah informasi tambahan, misal seperti nama aplikasi, pembuat, website, perusahaan, lisensi dan lain-lain
- Metadata hanya berguna sebagai informasi saja, tidak akan digunakan ketika kita menjalankan Docker Container


## Label Instruction Format
- Berikut adalah format instruksi LABEL
- LABEL <key>=<value>
- LABEL <key1>=<value1> <key2>=<value2> …

## Kode : LABEL Instruction
```docker
FROM alpine:3

LABEL author="Rio Achyar" # memberi label untuk image
LABEL instagram="@rioo.png" github="github.com/RIOKOWI" # memberi label untuk image

RUN mkdir hello
RUN echo "hello bob" > "hello/bob.txt"
RUN cat "hello/bob.txt"
```

## Kode : Docker Build
```
docker build -t rioachyar04/label label # buat image baru
```

## Kode : Inspect Docker Image
```
docker image inspect rioachyar04/label # melihat detail isi image
            "Labels": { # label yang kita set di docker file
                "author": "Rio Achyar",
                "github": "github.com/RIOKOWI",
                "instagram": "@rioo.png"
            }
```

contoh di file :
- [label\Dockerfile](label\Dockerfile)
- [script.sh](script.sh)

---

# Add Instruction
## Add Instruction
- ADD adalah instruksi yang dapat digunakan untuk menambahkan file dari source ke dalam folder destination di Docker Image
- Perintah ADD bisa mendeteksi apakah sebuah file source merupakan file kompres seperti tar.gz, gzip, dan lain-lain. Jika mendeteksi file source adalah berupa file kompress, maka secara otomatis file tersebut akan di extract dalam folder destination
- Perintah ADD juga bisa mendukung banyak penambahan file sekaligus
- Penambahan banyak file sekaligus di instruksi ADD menggunakan Pattern di Go-Lang : [https://pkg.go.dev/path/filepath#Match](https://pkg.go.dev/path/filepath#Match)


## Add Instruction Format
- Instruksi ADD memiliki format sebagai berikut :
- ADD source destination
- Contoh :
- ADD world.txt hello # menambah file world.txt ke folder hello
- ADD *.txt hello # menambah semua file .txt ke folder hello


## Kode : ADD Instruction
```docker
FROM alpine:3

RUN mkdir hello # buat folder hello

ADD texts/*.txt hello # menambahkan/extract(kalo .zip .tar) semua file.txt di dalam folder texts ke dalam folder hello

CMD cat "hello/a.txt"
```


## Kode : Docker Build
```
docker build -t rioachyar04/add add # buat image add

docker container create --name add rioachyar04/add # buat container dari image add
# 3d69db46e1ac2e965ee879a43864b1852d09731ddbf476678c122b8a921e9a8f
docker container start 3d69d # jalanin container(4 digit id container)
# 3d69d
docker container logs 3d69d # lihat logs container(4 digit id container)
# cccec
```


contoh di file :
- [add\Dockerfile](add\Dockerfile)
- [script.sh](script.sh)


---

# Copy Instruction
## Copy Instruction
- COPY adalah instruksi yang dapat digunakan untuk menambahkan file dari source ke dalam folder destination di Docker Image
- Lantas apa bedanya dengan instruksi ADD kalo begitu?
- COPY hanya melakukan copy file saja, sedangkan ADD selain melakukan copy, dia bisa mendownload source dari URL dan secara otomatis melakukan extract file kompres
- Namun best practice nya, sebisa mungkin menggunakan COPY, jika memang butuh melakukan extract file kompres, gunakan perintah RUN dan jalankan aplikasi untuk extract file kompres tersebut



## Copy Instruction Format
- Instruksi COPY memiliki format sebagai berikut :
- COPY source destination
- Contoh :
- COPY world.txt hello # menambah file world.txt ke folder hello
- COPY *.txt hello # menambah semua file .txt ke folder hello


## Kode : COPY Instruction
```docker
FROM alpine:3

RUN mkdir hello

COPY texts/*.txt hello # copy semua file di dalam folder texts ke folder hello

CMD cat "hello/copy.txt" # lihat isi file copy.txt
```

## Kode : Docker Build
```
docker build -t rioachyar04/copy copy

docker container create --name copy rioachyar04/copy
# f81e0a4d27e6ccdaf1ad1116db923eedc2a2175a4663421f90bae52020720189
docker container start copy
# copy
docker container logs copy
# ngopi
```


contoh di file :
- [copy\Dockerfile](copy\Dockerfile)
- [script.sh](script.sh)

---


# .dockerignore File
## .dockerignore File

- Saat kita melakukan ADD atau COPY dari file source, pertama Docker akan membaca file yang bernama .dockerignore
- File .dockerignore ini seperti file .gitignore, dimana kita bisa menyebutkan file-file apa saja yang ingin kita ignore (hiraukan)
- Artinya jika ada file yang kita sebut di dalam file .dockerignore, secara otomatis file tersebut tidak aka di ADD atau di COPY
- File .dockerignore juga mendukung ignore folder atau menggunakan regular expression


## Kode : .dockerignore File
```
# Project Structure

ignore/
├── texts
│   ├── temp
│   ├── a-copy-2.txt
│   ├── a-copy-3.txt
│   ├── a-copy-4.txt
│   ├── a-copy.txt
│   ├── a.txt
│   └── copy.txt
└── Dockerfile



# bisa mention per ekstension file
texts/*.log

# bisa juga langsung 1 folder
texts/temp

```


## Kode : Dockerfile
```
FROM alpine:3

RUN mkdir hello

COPY texts/* hello

CMD ls -l hello # melihat semua file di dalam folder hello
```


## Kode : Docker Build
```
docker build -t rioachyar04/ignore ignore

docker container create --name ignore rioachyar04/ignore
# bff4fc4206e10140783787b008e7b998e0f8f016320760ecf98ff1d525891781
docker container start ignore
# ignore
```


## Kode : Docker Container Logs
```
docker container logs ignore
# total 24
# -rwxr-xr-x    1 root     root             8 Dec  8 09:15 a-copy-2.txt
# -rwxr-xr-x    1 root     root             7 Dec  8 09:15 a-copy-3.txt
# -rwxr-xr-x    1 root     root             5 Dec  8 09:15 a-copy-4.txt
# -rwxr-xr-x    1 root     root             7 Dec  8 09:15 a-copy.txt
# -rwxr-xr-x    1 root     root             5 Dec  8 09:15 a.txt
# -rwxr-xr-x    1 root     root             5 Dec  8 10:00 copy.txt
# tidak ada file.log karna sebelum executr Dockerfile docker membaca dulu .dockerignore
```

contoh di file :
- [ignore\Dockerfile](ignore\Dockerfile)
- [script.sh](script.sh)


---


# Expose Instruction
## Expose Instruction
- EXPOSE adalah instruksi untuk memberitahu bahwa container akan listen port pada nomor dan protocol tertentu
- Instruksi EXPOSE tidak akan mempublish port apapun sebenarnya, Instruksi EXPOSE hanya digunakan sebagai dokumentasi untuk memberitahu yang membuat Docker Container, bahwa Docker Image ini akan menggunakan port tertentu ketika dijalankan menjadi Docker Container


## Expose Instruction Format
- Berikut adalah format untuk instruksi EXPOSE :
- EXPOSE port # default nya menggunakan TCP
- EXPOSE port/tcp
- EXPOSE port/udp


## Kode : Hello World Go-Lang Web
- https://gist.github.com/khannedy/166be48cabb637b5beefc4e7998f2c7e 
- Simpan dalam file main.go


## Kode : Expose Instruction
```
FROM golang:1.18-alpine # image golang dari alpine

RUN mkdir app

COPY main.go app

EXPOSE 8080 # tandain web kita untuk expose port 8080

CMD go run app/main.go
```

## Kode : Docker Build
```
docker build -t rioachyar04/expose expose
```

## Kode : Docker Image Inspect
```
docker image inspect rioachyar04/expose # lihat detail isi image
        "Config": {
            "ExposedPorts": {
                "8080/tcp": {} # port nya 8080 sesuai dengan expose dan default tcp
            },
```

## Kode : Docker Container
```
docker container create --name expose -p 8080:8080 rioachyar04/expose # membuat container dengan expose port 8080:0808. -p 8080:8080 = publis port hostWindows:hostContainer
# dd66ebdb148e9edd098666cb66d180a0e104ff6ab8206929c55f8c31a7b7ea38
docker container start expose 
# expose
```

contoh di file :
- [expose\Dockerfile](expose\Dockerfile)
- [script.sh](script.sh)

---

# Environment Variable Instruction
## Environment Variable Instruction

- ENV adalah instruksi yang digunakan untuk mengubah environment variable, baik itu ketika tahapan build atau ketika jalan dalam Docker Container
- ENV yang sudah di definisikan di dalam Dockerfile bisa digunakan kembali dengan menggunakan sintaks ${NAMA_ENV}
- Environment Variable yang dibuat menggunakan instruksi ENV disimpan di dalam Docker Image dan bisa dilihat menggunakan perintah docker image inspect
- Selain itu, environment variable juga bisa diganti nilainya ketika pembuatan Docker Container dengan perintah docker container create --env key=value


## Environment Variable Instruction Format
- Berikut adalah format untuk instruksi ENV :
- ENV key=value 
- ENV ke1=value1 key2=value2 …


## Kode : Hello World Go-Lang Web dengan Port
- [https://gist.github.com/khannedy/e8574fdd9bebfb433a256e7e89f1d5ca](https://gist.github.com/khannedy/e8574fdd9bebfb433a256e7e89f1d5ca)
- Simpan dalam file main.go

## Kode : ENV Instruction
```
FROM golang:1.18-alpine

ENV APP_PORT=8080 # set default env

RUN mkdir app # membuat folder app saat pertama build image

COPY main.go app # copy file go ke folder app

EXPOSE ${APP_PORT} # expose port make value dari env

CMD go run app/main.go # run perintah go untuk file go
```

## Kode : Docker Build
```
docker build -t rioachyar04/env env # buat image env
```

## Kode : Inspect Docker Image
```
docker image inspect rioachyar04/env # lihat detail image
        "Config": {
            "ExposedPorts": { 
                "8080/tcp": {} # sesuai default valu dari env
            },
            "Env": [
                "PATH=/go/bin:/usr/local/go/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin",
                "GOLANG_VERSION=1.18.10",
                "GOPATH=/go",
                "APP_PORT=8080" # default value env
            ],
            "Cmd": [
                "/bin/sh",
                "-c",
                "go run app/main.go" # perintah run file go
            ],
```

## Kode : Docker Container
```
docker container create --name env --env APP_PORT=9090 -p 9090:9090 rioachyar04/env # membuat container dengan nama env dan set ulang key env jadi 9090 -p 9090:9090 = publish port hostWindows:hostContainer

docker container start env # start container

docker container logs env # lihat logs container
# Run app in port : 9090
```


contoh di file :
- [env\Dockerfile](env\Dockerfile)
- [script.sh](script.sh)

---

# Volume Instruction
## Volume Instruction


- VOLUME merupakan instruksi yang digunakan untuk membuat volume secara otomatis ketika kita membuat Docker Container
- Semua file yang terdapat di volume secara otomatis akan otomatis di copy ke Docker Volume, walaupun kita tidak membuat Docker Volume ketika membuat Docker Container nya
- Ini sangat cocok pada kasus ketika aplikasi kita misal menyimpan data di dalam file, sehingga data bisa secara otomatis aman berada di Docker Volume


## Volume Instruction Format

- Berikut adalah format untuk instruksi VOLUME :
- VOLUME /lokasi/folder
- VOLUME /lokasi/folder1 /lokasi/folder2 …
- VOLUME [“/lokasi/folder1”, “/lokasi/folder2”, “...”]


## Golang Web dengan Write File

- [https://gist.github.com/khannedy/d788b386297caf04b39640bec43f3131](https://gist.github.com/khannedy/d788b386297caf04b39640bec43f3131)
- Simpan dalam file main.go

## Kode : Volume Instruction
```
FROM golang:1.18-alpine

ENV APP_PORT=8080
ENV APP_DATA=/logs # set value untuk volume

RUN mkdir app
RUN mkdir ${APP_DATA} # membuat folder /logs

COPY main.go app

EXPOSE ${APP_PORT}
VOLUME ${APP_DATA} # membuat volume /logs

CMD go run app/main.go
```


## Kode : Docker Build
```
docker build -t rioachyar04/volume volume # buat image volume
```

## Kode : Docker Image Inspect
```
docker image inspect rioachyar04/volume
"Volumes": {
    "/logs": {} # sesuai dengan env
},
```


## Kode : Docker Container
```
docker container logs volume # setelah add beberapa name di url
# Run app in port : 8080
# # DONE Write File : /logs/mbut.txt
# # DONE Write File : /logs/favicon.ico.txt
# # DONE Write File : /logs/rio.txt
# # DONE Write File : /logs/favicon.ico.txt
# # DONE Write File : /logs/achyar.txt
# # DONE Write File : /logs/favicon.ico.txt
```


## Kode : Docker Container Inspect
```
docker container inspect volume # lihat isi detail container

"Mounts": [
    {
        "Type": "volume",
        "Name": "0633e42be587de5dc688e61b9ae64fa23c21fa264ad1d084cdc5ed590acb9e6f", # buat backup volume
        "Source": "/var/lib/docker/volumes/0633e42be587de5dc688e61b9ae64fa23c21fa264ad1d084cdc5ed590acb9e6f/_data",
        "Destination": "/logs",
        "Driver": "local",
        "Mode": "",
        "RW": true,
        "Propagation": ""
    }
],
```


## Kode : Docker Volume
```
docker volume ls # melihat semua isi volume
# DRIVER    VOLUME NAME
# local     0633e42be587de5dc688e61b9ae64fa23c21fa264ad1d084cdc5ed590acb9e6f
# local     dae4752930f9c9e70dbe9f60bbe1b332974c05f4f23b2d7e85c10f681b51ea56
# local     stockflow_postgres_data
```


contoh di file :
- [volume\Dockerfile](volume\Dockerfile)
- [script.sh](script.sh)

---


# Working Directory Instruction
## Working Directory Instruction
- WORKDIR adalah instruksi untuk menentukan direktori / folder untuk menjalankan instruksi RUN, CMD, ENTRYPOINT, COPY dan ADD
- Jika WORKDIR tidak ada, secara otomatis direktorinya akan dibuat, dan selanjutnya setelah kita tentukan lokasi WORKDIR nya, direktori tersebut dijadikan tempat menjalankan instruksi selanjutnya
- Jika lokasi WORKDIR adalah relative path, maka secara otomatis dia akan masuk ke direktori dari WORKDIR sebelumnya
- WORKDIR juga bisa digunakan sebagai path untuk lokasi pertama kali ketika kita masuk ke dalam Docker Container

## Working Directory Instruction Format
- Berikut adalah format untuk instruksi WORKDIR :
- WORKDIR /app # artinya working directory nya adalah /app
- WORKDIR docker # sekarang working directory nya adalah /app/docker
- WORKDIR /home/app # sekarang working directory nya adalah /home/app

## Golang Web Hello World
- [https://gist.github.com/khannedy/9262c7784a9ef65ced9dac712822a853](https://gist.github.com/khannedy/9262c7784a9ef65ced9dac712822a853)
- Simpan dalam file main.go


## Kode : Working Directory Instruction
```
FROM golang:1.18-alpine


WORKDIR /app # buat & tandai working directory ke path /app
COPY main.go /app # copy file ke workdir /app

EXPOSE 8080
CMD go run main.go # tidak usah pakai app/main.go lagi karena workdirnya sudah /app
```
## Kode : Docker Build
```
docker build -t rioachyar04/workdir workdir
```
## Kode : Docker Container
```
docker container create --name workdir -p 8080:8080 rioachyar04/workdir

docker container start workdir

docker exec -i -t workdir /bin/sh # execute container workdir dan masuk ke shell nya
/app # pwd
/app # berada di workdir /app
/app # 


```

contoh di file :
- [workdir\Dockerfile](workdir\Dockerfile)
- [script.sh](script.sh)

---

# User Instruction
## User Instruction
- USER adalah instruksi yang digunakan untuk mengubah user atau user group ketika Docker Image dijalankan
- Secara default, Docker akan menggunakan user root, namun pada beberapa kasus, mungkin ada aplikasi yang tidak ingin jalan dalam user root, maka kita bisa mengubah user nya menggunakan instruksi USER


## User Instruction Format
- Berikut adalah format untuk instruksi USER:
- USER <user> # mengubah user
- USER <user>:<group> # mengubah user dan user group

## Kode : User Instruction
```

FROM golang:1.18-alpine

RUN mkdir /app # buat folder /app

RUN addgroup -S riogroup # buat group
RUN adduser -S -D -h /app rio riogroup # buat user dan tambahin ke group yang sudah ada ke folder /app
RUN chown -R rio:riogroup /app # kasih ownership folder /app ke user dan group rio:riogroup
# default sebelum swith user = root
USER rio # switch user dari root ke rio

# now run all instructions as user rio
COPY main.go /app

EXPOSE 8080
CMD go run /app/main.go
```

## Kode : Docker Build
```
docker build -t rioachyar04/user user
```

## Kode : Docker Container
```
docker container create --name user -p 8080:8080 rioachyar04/user

docker container start user

docker exec -it user /bin/sh # masuk ke shell container
/go $ whoami # cek user saat ini
rio # si rio
/go $ 
```


contoh di file :
- [user\Dockerfile](user\Dockerfile)
- [script.sh](script.sh)

---

# Argument Instruction
## Argument Instruction
Berikut adalah format untuk instruksi ARG:
ARG key # membuat argument variable
ARG key=defaultvalue # membuat argument variable dengan default value jika tidak diisi


## Argument Instruction Format
Berikut adalah format untuk instruksi ARG:
ARG key # membuat argument variable
- ARG key=defaultvalue # membuat argument variable dengan default value jika tidak diisi



## Kode : Argument Instruction
```
FROM golang:1.18-alpine

ARG app=yo

RUN mkdir app
COPY main.go app
RUN mv app/main.go app/${app}.go # pindah dari folder 1 ke 1 lalu rename sesuai value arg


EXPOSE 8080
CMD go run app/${app}.go
```

## Kode : Docker Build
```
docker build -t rioachyar04/arg arg --build-arg app=achyar # build image baru dengan value arg app achyar
```

## Kode : Docker Container
```
docker container create --name arg -p 8080:8080 rioachyar04/arg # buat container

docker container start arg # start container

docker exec -it arg /bin/sh # masuk shell container
# Error response from daemon: container 724f895c1dcb4852fc029e5f71fac21b46c37f9b68653b98f74d4ecf6b676d27 is not running # error karna arg hanya di execute saat di build(run) sedangakn cmd di execute saat container di jalankan

docker container logs arg                            
# stat app/.go: no such file or directory
```


## Kenapa Error?
- Hal ini dikarenakan ARG hanya bisa diakses pada waktu build time, sedangkan CMD itu dijalankan pada saat runtime
- Jadi jika kita ingin menggunakan ARG pada CMD, maka kita perlu memasukkan data ARG tersebut ke ENV


## Kode : Argument dan Environment Instruction
```
FROM golang:1.18-alpine

ARG app=yo

RUN mkdir app
COPY main.go app
RUN mv app/main.go app/${app}.go # pindah dari folder 1 ke 1 lalu rename sesuai value arg


EXPOSE 8080
ENV app=${app} # timpa value arg
CMD go run app/${app}.go

owi> docker exec -it arg /bin/sh # timpa pake env
/go # ls app/
achyar.go # seperti custom arg yang di awal build
/go # 
```


contoh di file :
- [arg\Dockerfile](arg\Dockerfile)
- [script.sh](script.sh)

---


# Health Check Instruction
## Health Check Instruction
- HEALTHCHECK adalah instruksi yang digunakan untuk memberi tahu Docker bagaimana untuk mengecek apakah Container masih berjalan dengan baik atau tidak
- Jika terdapat HEALTHCHECK, secara otomatis Container akan memili status health, dari awalnya bernilai starting, jika sukses maka bernilai healthy, jika gagal akan bernilai unhealty


## Health Check Instruction Format
- Berikut adalah format untuk instruksi HEALTHCHECK :
- HEALTHCHECK NONE # artinya disabled health check
- HEALTHCHECK [OPTIONS] CMD command 
- OPTIONS :
    - --interval=DURATION (default: 30s)
    - --timeout=DURATION (default: 30s)
    - --start-period=DURATION (default: 0s)
    - --retries=N (default: 3)


## Simple Golang Web dengan Health Check
- [https://gist.github.com/khannedy/08d52d1d9b7b41b34535df85509417b4](https://gist.github.com/khannedy/08d52d1d9b7b41b34535df85509417b4)
- Simpan dalam file main.go


## Kode : Health Check Instruction
```
FROM golang:1.18-alpine

RUN apk --no-cache add curl

RUN mkdir app

COPY main.go app

HEALTHCHECK --interval=5s --start-period=5s CMD curl -f http://localhost:8080/health # mulai app 5 detik lalu hit url setiap 5 detik sekali untuk health check

CMD go run app/main.go # run file.go
```

## Kode : Docker Build
```
docker build -t rioachyar04/health health
```

## Kode : Docker Container
```
docker container create --name health -p 8080:8080 rioachyar04/health

docker container start health

docker container ls # starting     
# CONTAINER ID   IMAGE                COMMAND                  CREATED              STATUS                           PORTS                                         NAMES
# 4ac7daca5211   rioachyar04/health   "/bin/sh -c 'go run …"   About a minute ago   Up 1 second (health: starting)   0.0.0.0:8080->8080/tcp, [::]:8080->8080/tcp   health
docker container ls # healthy
# CONTAINER ID   IMAGE                COMMAND                  CREATED              STATUS                   PORTS                                         NAMES
# 4ac7daca5211   rioachyar04/health   "/bin/sh -c 'go run …"   About a minute ago   Up 7 seconds (healthy)   0.0.0.0:8080->8080/tcp, [::]:8080->8080/tcp   health
docker container ls # unhealthyy after > 5 counter
# CONTAINER ID   IMAGE                COMMAND                  CREATED              STATUS                      PORTS                                         NAMES
# 4ac7daca5211   rioachyar04/health   "/bin/sh -c 'go run …"   About a minute ago   Up 43 seconds (unhealthy)   0.0.0.0:8080->8080/tcp, [::]:8080->8080/tcp   health

```

## Kode : Docker Container Inspect
```
docker container inspect health
# "Health": {
#                 "Status": "unhealthy",
#                 "FailingStreak": 22,
#                 "Log": [
#                     {
#                         "Start": "2026-12-09T00:31:17.128688555Z",
#                         "End": "2026-12-09T00:31:17.329095199Z",
#                         "ExitCode": 22,
#                         "Output": "  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current\n                                 Dload  Upload   Total   Spent    Left  Speed\n\r  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0\r  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0\ncurl: (22) The requested URL returned error: 500\n"
#                     },
#                     {
#                         "Start": "2026-12-09T00:31:22.331181863Z",
#                         "End": "2026-12-09T00:31:22.538635413Z",
#                         "ExitCode": 22,
#                         "Output": "  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current\n                                 Dload  Upload   Total   Spent    Left  Speed\n\r  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0\r  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0\ncurl: (22) The requested URL returned error: 500\n"
#                     },
#                     {
#                         "Start": "2026-12-09T00:31:27.539675917Z",
#                         "End": "2026-12-09T00:31:27.637927846Z",
#                         "ExitCode": 22,
#                         "Output": "  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current\n                                 Dload  Upload   Total   Spent    Left  Speed\n\r  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0\r  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0\ncurl: (22) The requested URL returned error: 500\n"
#                     },
#                     {
#                         "Start": "2026-12-09T00:31:32.639149597Z",
#                         "End": "2026-12-09T00:31:32.847673358Z",
#                         "ExitCode": 22,
#                         "Output": "  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current\n                                 Dload  Upload   Total   Spent    Left  Speed\n\r  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0\r  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0\ncurl: (22) The requested URL returned error: 500\n"
#                     },
#                     {
#                         "Start": "2026-12-09T00:31:37.849577928Z",
#                         "End": "2026-12-09T00:31:37.976227565Z",
#                         "ExitCode": 22,
#                         "Output": "  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current\n                                 Dload  Upload   Total   Spent    Left  Speed\n\r  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0\r  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0\ncurl: (22) The requested URL returned error: 500\n"
#                     }
#                 ]
#             }
#         },
```


contoh di file :
- [health\Dockerfile](health\Dockerfile)
- [script.sh](script.sh)

---

# Entrypoint Instruction
## Entrypoint Instruction
- ENTRYPOINT adalah instruksi untuk menentukan executable file yang akan dijalankan oleh container
- Biasanya ENTRYPOINT itu erat kaitannya dengan instruksi CMD
- Saat kita membuat instruksi CMD tanpa executable file, secara otomatis CMD akan menggunakan ENTRYPOINT

## Entrypoint Instruction Format
- Berikut adalah format untuk instruksi ENTRYPOINT:
- ENTRYPOINT [“executable”, “param1”, “param2”]
- ENTRYPOINT executable param1 param2
- Saat menggunakan CMD [“param1”, “param2”], maka param tersebut akan dikirim ke ENTRYPOINT


## Kode : Entrypoint Instruction
```
FROM golang:1.18-alpine


RUN mkdir /app/

COPY main.go /app/

EXPOSE 8080
ENTRYPOINT [ "go", "run" ]
CMD [ "/app/main.go" ] # setiap cmd di execute entry point juga di execute : go run /app/main.go
```

## Kode : Docker Build
```
docker build -t rioachyar04/entry entry
```

## Kode : Docker Container
```
docker container create --name entry -p 8080:8080 rioachyar04/entry

docker container start entry

docker container logs entry
```


contoh di file :
- [entry\Dockerfile](entry\Dockerfile)
- [script.sh](script.sh)

---

# Multi Stage Build
## Masalah Dengan Image Size
- Saat kita membuat Dockerfile dari base image yang besar, secara otomatis ukuran Image nya pun akan menjadi besar juga
- Oleh karena itu, usahakan selalu gunakan base image yang memang kita butuhkan saja, jangan terlalu banyak menginstall fitur di Image padahal tidak kita gunakan



## Kode : Image Size
```
docker image ls 
                                                                                i Info →   U  In UseIMAGE                        ID             DISK USAGE   CONTENT SIZE   EXTRA
postgres:17                  41d7a92bda0e        471MB             0B    U   
postgres:latest              5a77e74790db        477MB             0B        
redis:latest                 0b4b83cd8025        140MB             0B    U   
rioachyar04/add:latest       790d4a71b2d2       8.46MB             0B    U   
rioachyar04/arg:latest       a4d7a17481c1        330MB             0B    U   
rioachyar04/cmd:latest       649921a28d24       8.46MB             0B    U   
rioachyar04/copy:latest      694cb998149d       8.46MB             0B    U   
rioachyar04/entry:latest     02c79f48517c        330MB             0B    U   
rioachyar04/env:latest       cc007d2a59f1        330MB             0B    U   
rioachyar04/expose:latest    87e3276bcbfa        330MB             0B    U   
rioachyar04/from:latest      444018b91268       8.46MB             0B        
rioachyar04/health:latest    52ab8dfccd09        332MB             0B    U   
rioachyar04/ignore:latest    29e6a2282539       8.46MB             0B    U   
rioachyar04/label:latest     0844babbf614       8.46MB             0B        
rioachyar04/run:latest       68caf65bbdf1       8.46MB             0B        
rioachyar04/user:latest      a19eca1426bb        330MB             0B    U   
rioachyar04/volume:latest    adc5973ed436        330MB             0B    U   
rioachyar04/workdir:latest   53f2f5a560ef        330MB             0B    U   
stockflow-backend:latest     b7f0179d3d13       38.4MB             0B    U   
stockflow-frontend:latest    00404b693b00       69.4MB             0B    U   
```


## Contoh Solusi Dengan Image Size Besar
- Sebelumnya kita menggunakan bahasa pemrograman Go-Lang untuk membuat web sederhana.
- Sebenarnya, Go-Lang memiliki fitur untuk melakukan kompilasi kode program Go-Lang menjadi binary file, sehingga tidak membutuhkan Image Go-Lang lagi
- Kita bisa melakukan proses kompilasi di laptop kita, lalu file binary nya yang kita simpan di Image, dan cukup gunakan base image Linux Alpine misal nya
- Namun pada kasus Go-Lang, kita di rekomendasikan melakukan kompilasi file binary di sistem operasi yang sama, pada kasus ini saya menggunakan Mac, sedangkan ingin menggunakan Image Alpine, jadi tidak bisa saya lakukan


## Multi Stage Build
- Docker memiliki fitur Multi Stage Build, dimana dalam Dockerfile, kita bisa membuat beberapa Build Stage atau tahapan build
- Seperti kita tahu, bahwa di awal build, biasanya kita menggunakan instruksi FROM, dan di dalam Dockerfile, kita bisa menggunakan beberapa instruksi FROM
- Setiap Instruksi FROM, artinya itu adalah build stage
- Hal build stage terakhir adalah build stage yang akan dijadikan sebagai Image
- Artinya, kita bisa memanfaatkan Docker build stage ini untuk melakukan proses kompilasi kode program Go-Lang kita


## Kode : Multi Stage Build
```
# STAGE 1
FROM golang:1.18-alpine as builder # harus pakai alias kalo mau di compile
WORKDIR /app/ # buat folder absolute path
COPY main.go . # copy file ke folder . (/app/)
RUN go build -o /app/main /app/main.go # compile /app/main.go menjadi /app/main buat di pakai di stage berikutnya

# STAGE 2
FROM alpine:3 # image yang lebih kecil ukurannya
WORKDIR /app/ # membuat folder absolute path
COPY --from=builder /app/main /app/ # copy dari stage 1 (builder) /app/main (yang sudah di compile di stage 1) ke folder stage 2 (/app/)
CMD /app/main # tinggal execute di container file compile dari stage 1 yang ada di folder stage 2
```


## Kode : Docker Build
```
docker build -t rioachyar04/multi multi
```

## Kode : Docker Image & Container
```
docker container create --name multi -p 8080:8080 rioachyar04/multi

docker container start multi

docker exec -it multi /bin/sh
/app # ps aux
PID   USER     TIME  COMMAND
    1 root      0:00 /app/main # dari stage 1 yang udah di compile ke stage 2
   14 root      0:00 /bin/sh
   22 root      0:00 ps aux
/app # 
```
- dari 300mb++ jadi 14an mb doang

contoh di file :
- [multi\Dockerfile](multi\Dockerfile)
- [script.sh](script.sh)

---


# Docker Hub Registry
## Docker Hub Registry

- Setelah kita selesai membuat Image, selanjutnya hal yang biasa dilakukan adalah mengupload Image tersebut ke Docker Registry
- Salah satu Docker Registry yang gratis contohnya adalah Docker Hub
- [https://hub.docker.com/](https://hub.docker.com/)


## Kode : Docker Push
```
PS C:\Users\owi\pzn-belajar-docker-dockerfile> docker login -u rioachyar04

Password: 

Login Succeeded
PS C:\Users\owi\pzn-belajar-docker-dockerfile> docker image push rioachyar04/multi
Using default tag: latest
The push refers to repository [docker.io/rioachyar04/multi]
7634654f4809: Pushed 
23011285834d: Pushed 
f06a042ab2cd: Mounted from library/alpine 
latest: digest: sha256:55bc155bcca1ee086c35ac139374aff49853715eba450c66fa7a3d667c9606cf size: 945
PS C:\Users\owi\pzn-belajar-docker-dockerfile> 
```


---


# Digital Ocean Container Registry
## Digital Ocean Container Registry


- Digital Ocean adalah salah satu cloud provider yang populer, dan memiliki fitur Docker Registry bernama Container Registry
- Terdapat Free Version untuk ukuran sampai 500MB yang bisa kita gunakan
- https://www.digitalocean.com/products/container-registry 
- Silahkan buat Container Registry terlebih dahulu

## Docker Config
- Berbeda dengan Docker Hub yang kita diperlukan melakukan login ketika ingin melakukan push ke Registry
- Di Digital Ocean, kita akan menggunakan Docker Config untuk mengirim Image ke Digital Ocean Container Registry
- Ini lebih mudah karena kita bisa dengan gampang push Image dari manapun selama menggunakan config file yang sama


## Download Docker Credentia
[https://docs.google.com/presentation/d/1bW0-88g_s54-X_rBLaZ-N2EhW3HngAZSN6UInyBlIn8/edit?slide=id.g125a9a30bb3_0_981#slide=id.g125a9a30bb3_0_981](https://docs.google.com/presentation/d/1bW0-88g_s54-X_rBLaZ-N2EhW3HngAZSN6UInyBlIn8/edit?slide=id.g125a9a30bb3_0_981#slide=id.g125a9a30bb3_0_981)


## Konfigurasi Docker Config

- Secara default, Docker akan membaca config yang terdapat di $HOME/.docker
- Di dalamnya terdapat file config.json yang berisi konfigurasi credential yang sudah kita gunakan ketika login ke Docker Hub
- Agar tidak mengganggu, khusus untuk Digital Ocean, kita akan buat folder terpisah, misal .docker-digital-ocean
- Selanjunya file creadential yang sudah di download, silahkan ganti namanya menjadi config.json dan simpan di folder .docker-digital-ocean tersebut


## Docker Push 
- Jika kita menggunakan perintah docker push, secara default itu akan melakukan push ke Container Registry yang teregistrasi di $HOME/.docker
- Karena kita menggunakan lokasi yang berbeda untuk Digital Ocean, jadi ketika melakukan push, kita perlu mengubah default config nya menggunaka perintah :

```
docker --config /lokasi/folder/config/ push image 
```


## Kode : Docker Push ke Digital Ocean
```
CC gw di tolak
```

## Digital Ocean Container Registry
[]()




