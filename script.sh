FROM alpine:3 # from = ambil dari image yang tersedia, alpine:3 = image:versi image, kalo gak disebutin version akan default nya latest

docker build -t rioachyar04/from from # build = download/build image dari dockerfile, -t = kasih nama tag image nya, rioachyar04/from from = usernamaDockerHub/versionImageKita executeFolder

docker image ls # melihat semua image yang sudah ada
# REPOSITORY           TAG       IMAGE ID       CREATED        SIZE
# rioachyar04/from     latest    444018b91268   4 days ago     8.46MB
# stockflow-frontend   latest    00404b693b00   13 days ago    69.4MB
# stockflow-backend    latest    b7f0179d3d13   13 days ago    38.4MB
# <none>               <none>    1cb2eb6f150f   13 days ago    38.4MB
# <none>               <none>    b4d6669407c2   13 days ago    69.4MB
# <none>               <none>    28cd0fe02d8b   13 days ago    38.4MB
# postgres             latest    5a77e74790db   2 weeks ago    477MB
# postgres             17        41d7a92bda0e   2 weeks ago    471MB
# redis                latest    0b4b83cd8025   6 months ago   140MB


# RUN INSTRUCTION
FROM alpine:3 # biasa ambil image yang udah ada

RUN mkdir hello # mkdir = buat folder, hello = nama folder nya
RUN echo "hello bob" > "hello/bob.txt" # echo = print teks, > = masukan teks ke, "hello/bob.txt" = file bob.txt di dalam folder hello
RUN cat "hello/bob.txt" # cat = lihat isi dalam file, "hello/bob.txt" = path file yang mau di lihat isinya

docker build -t rioachyar04/run run # buat image baru
# [+] Building 6.7s (9/9) FINISHED                                               docker:desktop-linux
#  => [internal] load build definition from Dockerfile                                           0.1s
#  => => transferring dockerfile: 134B                                                           0.0s
#  => [internal] load metadata for docker.io/library/alpine:3                                    2.9s
#  => [auth] library/alpine:pull token for registry-1.docker.io                                  0.0s
#  => [internal] load .dockerignore                                                              0.1s
#  => => transferring context: 2B                                                                0.0s
#  => CACHED [1/4] FROM docker.io/library/alpine:3@sha256:69447917796609cfd4bc55d0e4989e3115495  0.0s
#  => [2/4] RUN mkdir hello                                                                      0.4s
#  => [3/4] RUN echo "hello bob" > "hello/bob.txt"                                               1.5s
#  => [4/4] RUN cat "hello/bob.txt"                                                              0.9s
#  => exporting to image                                                                         0.4s 
#  => => exporting layers                                                                        0.3s
#  => => writing image sha256:e3218338c65e643b5de407b08c64898eec46a8071efac8edbc4800e93bb84e11   0.0s
#  => => naming to docker.io/rioachyar04/run                                                     0.0s

# View build details: docker-desktop://dashboard/build/desktop-linux/desktop-linux/yl3ngn7cdsexvpca0nyy5s4bz

docker image rm rioachyar04/run # hapus image run
# Untagged: rioachyar04/run:latest
# Deleted: sha256:e3218338c65e643b5de407b08c64898eec46a8071efac8edbc4800e93bb84e11


docker build -t rioachyar04/run run --progress=plain --no-cache # --progress=plain = lihat isi detail progress nya, --no-cache = jangan di cache saat build

#0 building with "desktop-linux" instance using docker driver

#1 [internal] load build definition from Dockerfile
#1 transferring dockerfile: 134B 0.0s done
#1 DONE 0.0s

#2 [auth] library/alpine:pull token for registry-1.docker.io
#2 DONE 0.0s

#3 [internal] load metadata for docker.io/library/alpine:3
#3 DONE 1.6s

#4 [internal] load .dockerignore
#4 transferring context: 2B done
#4 DONE 0.0s

#5 [1/4] FROM docker.io/library/alpine:3@sha256:69447917796609cfd4bc55d0e4989e311549510ca3c5ee4eb768e25dce5f78bc
#5 CACHED

#6 [2/4] RUN mkdir hello
#6 DONE 0.5s

#7 [3/4] RUN echo "hello bob" > "hello/bob.txt"
#7 DONE 0.3s

#8 [4/4] RUN cat "hello/bob.txt"
8 0.280 hello bob # output dari command --progress=plain
#8 DONE 0.3s

#9 exporting to image
#9 exporting layers 0.1s done
#9 writing image sha256:68caf65bbdf10bbb5f725dc9aa6f8dd5f1250795095a602929fb9cc5e6c2c8ec done
#9 naming to docker.io/rioachyar04/run done
#9 DONE 0.2s

# View build details: docker-desktop://dashboard/build/desktop-linux/desktop-linux/uggmbjihcahtjetv2zb4e178h
