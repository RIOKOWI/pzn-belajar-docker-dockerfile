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



# CMD INSTRCUTION

FROM alpine:3 # biasa ambil image yang udah ada

RUN mkdir hello # mkdir = buat folder, hello = nama folder nya
RUN echo "hello bob" > "hello/bob.txt" # echo = print teks, > = masukan teks ke, "hello/bob.txt" = file bob.txt di dalam folder hello
CMD cat "hello/bob.txt" # CMD = di execute ketika run container saja, cat = lihat isi dalam file, "hello/bob.txt" = path file yang mau di lihat isinya


docker build -t rioachyar04/cmd cmd # buat image baru


docker image inspect rioachyar04/cmd # inspect = melihat isi detail image
# [
#     {
#         "Id": "sha256:649921a28d2452ac6db5a7a3e0d208c605960e980877da989f8e37c041fd6428",
#         "RepoTags": [
#             "rioachyar04/cmd:latest"
#         ],
#         "RepoDigests": [],
#         "Comment": "buildkit.dockerfile.v0",
#         "Created": "2026-12-08T07:37:36.668824272Z",
#         "Config": {
#             "Env": [
#                 "PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin"
#             ],
            "Cmd": [ # di execute pada saat container di run
                "/bin/sh",
                "-c",
                "cat \"hello/bob.txt\""
            ],
#             "WorkingDir": "/",
#             "ArgsEscaped": true
#         },
#         "Architecture": "amd64",
#         "Os": "linux",
#         "Size": 8460347,
#         "GraphDriver": {
#             "Data": {
#                 "LowerDir": "/var/lib/docker/overlay2/ulcdbnz86hsho56hjlxxthcrs/diff:/var/lib/docker/overlay2/a42ae637213d05cdfbc6d4d568a4dffbce9d7c9412bdd75e2d61f12be9dc5a3a/diff",
#                 "MergedDir": "/var/lib/docker/overlay2/jwzb46lw2l5bmmmf6jsmtx9tz/merged",
#                 "UpperDir": "/var/lib/docker/overlay2/jwzb46lw2l5bmmmf6jsmtx9tz/diff",
#                 "WorkDir": "/var/lib/docker/overlay2/jwzb46lw2l5bmmmf6jsmtx9tz/work"
#             },
#             "Name": "overlay2"
#         },
#         "RootFS": {
#             "Type": "layers",
#             "Layers": [
#                 "sha256:f06a042ab2cdded37f93960b6115f8f9353d0fdb3648c09731744a180e847cd7",
#                 "sha256:f3cb3d4d46a76f777ba7a805abdfcb6c53c7126b54912859feb6deed61cacba3",
#                 "sha256:bc4ea0c5ce1243ba5ce8f5477a526682a0dcbc3f6c633496f39a663abc65da96"
#             ]
#         },
#         "Metadata": {
#             "LastTagTime": "2026-12-08T07:50:54.253607293Z"
#         }
#     }
# ]


docker container create --name cmd rioachyar04/cmd # membuat docker container dengan nama cmd dari/menggunakan image rioachyar04/cmd
# 9d0cd4d195c4c1bafa8ae63b6e6b92a7303b47cd4bfcec6dbac55aca9ea52079 # id container
docker container start cmd # menjalankan container cmd
# cmd # start langsung mati karna cuma perintah cat doang
docker container logs cmd # melihat isi logs container cmd
# hello bob # isi logs container cmd = output dari perintah cat




# LABEL INSTRUCTION

FROM alpine:3

LABEL author="Rio Achyar" # memberi label untuk image
LABEL instagram="@rioo.png" github="github.com/RIOKOWI" # memberi label untuk image

RUN mkdir hello
RUN echo "hello bob" > "hello/bob.txt"
RUN cat "hello/bob.txt"



docker build -t rioachyar04/label label # buat image baru
# [+] Building 2.9s (9/9) FINISHED                                               docker:desktop-linux
#  => [internal] load build definition from Dockerfile                                           0.1s
#  => => transferring dockerfile: 222B                                                           0.0s
#  => [internal] load metadata for docker.io/library/alpine:3                                    2.0s
#  => [auth] library/alpine:pull token for registry-1.docker.io                                  0.0s
#  => [internal] load .dockerignore                                                              0.2s
#  => => transferring context: 2B                                                                0.0s
#  => [1/4] FROM docker.io/library/alpine:3@sha256:69447917796609cfd4bc55d0e4989e311549510ca3c5  0.0s
#  => CACHED [2/4] RUN mkdir hello                                                               0.0s
#  => CACHED [3/4] RUN echo "hello bob" > "hello/bob.txt"                                        0.0s
#  => CACHED [4/4] RUN cat "hello/bob.txt"                                                       0.0s
#  => exporting to image                                                                         0.2s
#  => => exporting layers                                                                        0.0s
#  => => writing image sha256:0844babbf614228b4f7cc819a6402006cdbd37b61b3dc6064e6709d82c5d832c   0.0s
#  => => naming to docker.io/rioachyar04/label                                                   0.1s

# View build details: docker-desktop://dashboard/build/desktop-linux/desktop-linux/6l3hi8mmliuxfa1diqkzf1ncy


docker image inspect rioachyar04/label # melihat detail isi image
# [
#     {
#         "Id": "sha256:0844babbf614228b4f7cc819a6402006cdbd37b61b3dc6064e6709d82c5d832c",
#         "RepoTags": [
#             "rioachyar04/label:latest"
#         ],
#         "RepoDigests": [],
#         "Comment": "buildkit.dockerfile.v0",
#         "Created": "2026-12-08T07:37:36.999463576Z",
#         "Config": {
#             "Env": [
#                 "PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin"
#             ],
#             "Cmd": [
#                 "/bin/sh"
#             ],
#             "WorkingDir": "/",
            "Labels": { # label yang kita set di docker file
                "author": "Rio Achyar",
                "github": "github.com/RIOKOWI",
                "instagram": "@rioo.png"
            }
#         },
#         "Architecture": "amd64",
#         "Os": "linux",
#         "Size": 8460347,
#         "GraphDriver": {
#             "Data": {
#                 "LowerDir": "/var/lib/docker/overlay2/jwzb46lw2l5bmmmf6jsmtx9tz/diff:/var/lib/docker/overlay2/ulcdbnz86hsho56hjlxxthcrs/diff:/var/lib/docker/overlay2/a42ae637213d05cdfbc6d4d568a4dffbce9d7c9412bdd75e2d61f12be9dc5a3a/diff",
#                 "MergedDir": "/var/lib/docker/overlay2/qe69torhs2n0pfxt232vot94p/merged",
#                 "UpperDir": "/var/lib/docker/overlay2/qe69torhs2n0pfxt232vot94p/diff",
#                 "WorkDir": "/var/lib/docker/overlay2/qe69torhs2n0pfxt232vot94p/work"
#             },
#             "Name": "overlay2"
#         },
#         "RootFS": {
#             "Type": "layers",
#             "Layers": [
#                 "sha256:f06a042ab2cdded37f93960b6115f8f9353d0fdb3648c09731744a180e847cd7",
#                 "sha256:f3cb3d4d46a76f777ba7a805abdfcb6c53c7126b54912859feb6deed61cacba3",
#                 "sha256:bc4ea0c5ce1243ba5ce8f5477a526682a0dcbc3f6c633496f39a663abc65da96",
#                 "sha256:8098e07c91d59c00e36c9f87582d8e5b0e71b57bad27d378161a5ccde582a719"
#             ]
#         },
#         "Metadata": {
#             "LastTagTime": "2026-12-08T09:00:38.788905577Z"
#         }
#     }
# ]



# ADD INSTRCTION


FROM alpine:3

RUN mkdir hello # buat folder hello

ADD texts/*.txt hello # menambahkan/extract(kalo .zip .tar) semua file.txt di dalam folder texts ke dalam folder hello

CMD cat "hello/a.txt"

docker build -t rioachyar04/add add # buat image add

docker container create --name add rioachyar04/add # buat container dari image add
# 3d69db46e1ac2e965ee879a43864b1852d09731ddbf476678c122b8a921e9a8f
docker container start 3d69d # jalanin container(4 digit id container)
# 3d69d
docker container logs 3d69d # lihat logs container(4 digit id container)
# cccec



# COPY INSTRUCTION

FROM alpine:3

RUN mkdir hello

COPY texts/*.txt hello # copy semua file di dalam folder texts ke folder hello

CMD cat "hello/copy.txt" # lihat isi file copy.txt

docker build -t rioachyar04/copy copy

docker container create --name copy rioachyar04/copy
# f81e0a4d27e6ccdaf1ad1116db923eedc2a2175a4663421f90bae52020720189
docker container start copy
# copy
docker container logs copy
# ngopi



# .dockerignore FILE

FROM alpine:3

RUN mkdir hello

COPY texts/* hello

CMD ls -l hello # melihat semua file di dalam folder hello

docker build -t rioachyar04/ignore ignore

docker container create --name ignore rioachyar04/ignore
# bff4fc4206e10140783787b008e7b998e0f8f016320760ecf98ff1d525891781
docker container start ignore
# ignore
docker container logs ignore
# total 24
# -rwxr-xr-x    1 root     root             8 Dec  8 09:15 a-copy-2.txt
# -rwxr-xr-x    1 root     root             7 Dec  8 09:15 a-copy-3.txt
# -rwxr-xr-x    1 root     root             5 Dec  8 09:15 a-copy-4.txt
# -rwxr-xr-x    1 root     root             7 Dec  8 09:15 a-copy.txt
# -rwxr-xr-x    1 root     root             5 Dec  8 09:15 a.txt
# -rwxr-xr-x    1 root     root             5 Dec  8 10:00 copy.txt
# tidak ada file.log karna sebelum executr Dockerfile docker membaca dulu .dockerignore



# EXPOSE INSTRUCTION


FROM golang:1.18-alpine # image golang dari alpine

RUN mkdir app

COPY main.go app

EXPOSE 8080 # tandain web kita untuk expose port 8080

CMD go run app/main.go


docker build -t rioachyar04/expose expose

docker container create --name expose -p 8080:8080 rioachyar04/expose # membuat container dengan expose port 8080:0808.-p 8080:8080 = publis port hostWindows:hostContainer
# dd66ebdb148e9edd098666cb66d180a0e104ff6ab8206929c55f8c31a7b7ea38
docker container start expose 
# expose


docker image inspect rioachyar04/expose # lihat detail isi image
# [
#     {
#         "Id": "sha256:1a10ea0ebe24c1fe1d47ee43b137fd7765d0bb5d8c86c3a0cc1798c8abaa1a21",
#         "RepoTags": [
#             "rioachyar04/expose:latest"
#         ],
#         "RepoDigests": [],
#         "Comment": "buildkit.dockerfile.v0",
#         "Created": "2026-12-08T13:23:36.966691553Z",
        "Config": {
            "ExposedPorts": {
                "8080/tcp": {} # port nya 8080 sesuai dengan expose dan default tcp
            },
#             "Env": [
#                 "PATH=/go/bin:/usr/local/go/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin",
#                 "GOLANG_VERSION=1.18.10",
#                 "GOPATH=/go"
#             ],
#             "Cmd": [
#                 "/bin/sh",
#                 "-c",
#                 "go run app/main.go"
#             ],
#             "WorkingDir": "/go",
#             "ArgsEscaped": true
#         },
#         "Architecture": "amd64",
#         "Os": "linux",
#         "Size": 329708051,
#         "GraphDriver": {
#             "Data": {
#                 "LowerDir": "/var/lib/docker/overlay2/pgfhrnfkcctf1u8o22uyv1mm4/diff:/var/lib/docker/overlay2/7ed8160e0ada027136fa8b0a42ac29d585a432db3df46f75abff14669a61346c/diff:/var/lib/docker/overlay2/abe3728d212741da905a01d3f922bf779b4f6dcba9385bf27404906f7a1d15c9/diff:/var/lib/docker/overlay2/1b2e30f4c8f7703345fd57533052ea6617032389677479d98b9602e23062a168/diff:/var/lib/docker/overlay2/fbb6ae5e1d9c42dd39678ee67b09784e1477b7aa6f4338d7d2a9d71ff62e51a3/diff",
#                 "MergedDir": "/var/lib/docker/overlay2/ery7fmd3x5ubdls22y15rgas9/merged",
#                 "UpperDir": "/var/lib/docker/overlay2/ery7fmd3x5ubdls22y15rgas9/diff",
#                 "WorkDir": "/var/lib/docker/overlay2/ery7fmd3x5ubdls22y15rgas9/work"
#             },
#             "Name": "overlay2"
#         },
#         "RootFS": {
#             "Type": "layers",
#             "Layers": [
#                 "sha256:8e012198eea15b2554b07014081c85fec4967a1b9cc4b65bd9a4bce3ae1c0c88",
#                 "sha256:c1bfd5512d718483d16e52460f7d75a85ffc3eea48b7cdb6493fa72bd2ba1c6d",
#                 "sha256:c23db623ee980d5bb2aff19716a3a440161f3c46fc704caef71d7dbaffbcef2c",
#                 "sha256:4ad1c2ef216c4579aa1750dc297ac668d995ff136b233e8cc88fa8de6214d7eb",
#                 "sha256:db0c1123d979f2f42c48656fc1339ef0f39768169c2a02f1049de4271c4d3420",
#                 "sha256:a44e75b0c490888329064d6e0b54b1a1fe6aac077aaed567a61cd4b39ca25b61"
#             ]
#         },
#         "Metadata": {
#             "LastTagTime": "2026-12-08T13:23:37.373590063Z"
#         }
#     }
# ]


docker container ls
# CONTAINER ID   IMAGE                COMMAND                  CREATED         STATUS         PORTS                                         NAMES
# 786206fdf85b   rioachyar04/expose   "/bin/sh -c 'go run …"   2 minutes ago   Up 2 minutes   0.0.0.0:8080->8080/tcp, [::]:8080->8080/tcp   expose




# ENV INSTRUCTION

FROM golang:1.18-alpine

ENV APP_PORT=8080 # set default env

RUN mkdir app # membuat folder app saat pertama build image

COPY main.go app # copy file go ke folder app

EXPOSE ${APP_PORT} # expose port make value dari env

CMD go run app/main.go # run perintah go untuk file go


docker build -t rioachyar04/env env # buat image env


docker image inspect rioachyar04/env # lihat detail image

# [
#     {
#         "Id": "sha256:cc007d2a59f1ff93a3e0536b15bf8b077ead5866fd63bbcfdf33b1fbf4df9fbc",
#         "RepoTags": [
#             "rioachyar04/env:latest"
#         ],
#         "RepoDigests": [],
#         "Comment": "buildkit.dockerfile.v0",
#         "Created": "2026-12-08T19:46:45.75791595Z",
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
#             "WorkingDir": "/go",
#             "ArgsEscaped": true
#         },
#         "Architecture": "amd64",
#         "Os": "linux",
#         "Size": 329708136,
#         "GraphDriver": {
#             "Data": {
#                 "LowerDir": "/var/lib/docker/overlay2/u8vccn5rq6hikodb1czlh7psm/diff:/var/lib/docker/overlay2/7ed8160e0ada027136fa8b0a42ac29d585a432db3df46f75abff14669a61346c/diff:/var/lib/docker/overlay2/abe3728d212741da905a01d3f922bf779b4f6dcba9385bf27404906f7a1d15c9/diff:/var/lib/docker/overlay2/1b2e30f4c8f7703345fd57533052ea6617032389677479d98b9602e23062a168/diff:/var/lib/docker/overlay2/fbb6ae5e1d9c42dd39678ee67b09784e1477b7aa6f4338d7d2a9d71ff62e51a3/diff",
#                 "MergedDir": "/var/lib/docker/overlay2/76nhihl7luiqwzifmyn587f3z/merged",
#                 "UpperDir": "/var/lib/docker/overlay2/76nhihl7luiqwzifmyn587f3z/diff",
#                 "WorkDir": "/var/lib/docker/overlay2/76nhihl7luiqwzifmyn587f3z/work"
#             },
#             "Name": "overlay2"
#         },
#         "RootFS": {
#             "Type": "layers",
#             "Layers": [
#                 "sha256:8e012198eea15b2554b07014081c85fec4967a1b9cc4b65bd9a4bce3ae1c0c88",
#                 "sha256:c1bfd5512d718483d16e52460f7d75a85ffc3eea48b7cdb6493fa72bd2ba1c6d",
#                 "sha256:c23db623ee980d5bb2aff19716a3a440161f3c46fc704caef71d7dbaffbcef2c",
#                 "sha256:4ad1c2ef216c4579aa1750dc297ac668d995ff136b233e8cc88fa8de6214d7eb",
#                 "sha256:71e8d087a16a1d3529a5f4434886eaf6d3c90d3c0f9e55980654ab94565c4e3b",
#                 "sha256:df8d40b91bd133213d1b848a2304db4a7c4b81bd95e3c9a513e11e26aae38caa"
#             ]
#         },
#         "Metadata": {
#             "LastTagTime": "2026-12-08T19:46:45.919526753Z"
#         }
#     }
# ]


docker container create --name env --env APP_PORT=9090 -p 9090:9090 rioachyar04/env # membuat container dengan nama env dan set ulang key env jadi 9090 -p 9090:9090 = publish port hostWindows:hostContainer

docker container start env # start container

docker container logs env # lihat logs container
# Run app in port : 9090



# VOLUME INSTRUCTION

FROM golang:1.18-alpine

ENV APP_PORT=8080
ENV APP_DATA=/logs # set value untuk volume

RUN mkdir app
RUN mkdir ${APP_DATA} # membuat folder /logs

COPY main.go app

EXPOSE ${APP_PORT}
VOLUME ${APP_DATA} # membuat volume /logs

CMD go run app/main.go



docker build -t rioachyar04/volume volume # buat image volume


docker image inspect rioachyar04/volume
# [
#     {
#         "Id": "sha256:adc5973ed4362cb0eb0c6793bed35540226210d309d6884681a6a02d02fecc95",
#         "RepoTags": [
#             "rioachyar04/volume:latest"
#         ],
#         "RepoDigests": [],
#         "Comment": "buildkit.dockerfile.v0",
#         "Created": "2026-12-08T20:25:32.027851208Z",
#         "Config": {
#             "ExposedPorts": {
#                 "8080/tcp": {}
#             },
#             "Env": [
#                 "PATH=/go/bin:/usr/local/go/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin",
#                 "GOLANG_VERSION=1.18.10",
#                 "GOPATH=/go",
#                 "APP_PORT=8080",
#                 "APP_DATA=/logs"
#             ],
#             "Cmd": [
#                 "/bin/sh",
#                 "-c",
#                 "go run app/main.go"
#             ],
            "Volumes": {
                "/logs": {} # sesuai dengan env
            },
#             "WorkingDir": "/go",
#             "ArgsEscaped": true
#         },
#         "Architecture": "amd64",
#         "Os": "linux",
#         "Size": 329708472,
#         "GraphDriver": {
#             "Data": {
#                 "LowerDir": "/var/lib/docker/overlay2/6xnjdmdqvna0unen2p3umummd/diff:/var/lib/docker/overlay2/v7ns8i1xd26lxba5tiyqrjthk/diff:/var/lib/docker/overlay2/7ed8160e0ada027136fa8b0a42ac29d585a432db3df46f75abff14669a61346c/diff:/var/lib/docker/overlay2/abe3728d212741da905a01d3f922bf779b4f6dcba9385bf27404906f7a1d15c9/diff:/var/lib/docker/overlay2/1b2e30f4c8f7703345fd57533052ea6617032389677479d98b9602e23062a168/diff:/var/lib/docker/overlay2/fbb6ae5e1d9c42dd39678ee67b09784e1477b7aa6f4338d7d2a9d71ff62e51a3/diff",
#                 "MergedDir": "/var/lib/docker/overlay2/fab3s2yylc0kc7okdhvysun8v/merged",
#                 "UpperDir": "/var/lib/docker/overlay2/fab3s2yylc0kc7okdhvysun8v/diff",
#                 "WorkDir": "/var/lib/docker/overlay2/fab3s2yylc0kc7okdhvysun8v/work"
#             },
#             "Name": "overlay2"
#         },
#         "RootFS": {
#             "Type": "layers",
#             "Layers": [
#                 "sha256:8e012198eea15b2554b07014081c85fec4967a1b9cc4b65bd9a4bce3ae1c0c88",
#                 "sha256:c1bfd5512d718483d16e52460f7d75a85ffc3eea48b7cdb6493fa72bd2ba1c6d",
#                 "sha256:c23db623ee980d5bb2aff19716a3a440161f3c46fc704caef71d7dbaffbcef2c",
#                 "sha256:4ad1c2ef216c4579aa1750dc297ac668d995ff136b233e8cc88fa8de6214d7eb",
#                 "sha256:fc103cf9aa84f219191af4d63e99d0219420ffec7641f33b4b766c9cab19951f",
#                 "sha256:6034b3e803e7a3d740268cdc27b2faabcedebf762ff33d2b22bad131f7a017be",
#                 "sha256:126f1db3aa717fea13c2bad71bafe51a0736e226e480239150190faac77b5760"
#             ]
#         },
#         "Metadata": {
#             "LastTagTime": "2026-12-08T20:25:32.145151308Z"
#         }
#     }
# ]



docker container create --name volume -p 8080:8080 rioachyar04/volume

docker container start volume 

docker container logs volume # setelah add beberapa name di url
# Run app in port : 8080
# # DONE Write File : /logs/mbut.txt
# # DONE Write File : /logs/favicon.ico.txt
# # DONE Write File : /logs/rio.txt
# # DONE Write File : /logs/favicon.ico.txt
# # DONE Write File : /logs/achyar.txt
# # DONE Write File : /logs/favicon.ico.txt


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
        

docker volume ls # melihat semua isi volume
# DRIVER    VOLUME NAME
# local     0633e42be587de5dc688e61b9ae64fa23c21fa264ad1d084cdc5ed590acb9e6f
# local     dae4752930f9c9e70dbe9f60bbe1b332974c05f4f23b2d7e85c10f681b51ea56
# local     stockflow_postgres_data




# WORKING DIRECTORY INSTRUCTION
FROM golang:1.18-alpine


WORKDIR /app # buat & tandai working directory ke path /app
COPY main.go /app # copy file ke workdir /app

EXPOSE 8080
CMD go run main.go # tidak usah pakai app/main.go lagi karena workdirnya sudah /app


docker build -t rioachyar04/workdir workdir

docker container create --name workdir -p 8080:8080 rioachyar04/workdir

docker container start workdir

docker exec -i -t workdir /bin/sh # execute container workdir dan masuk ke shell nya
/app # pwd
/app # berada di workdir /app
/app # 





# USER INSTRCUTIONS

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


docker build -t rioachyar04/user user

docker container create --name user -p 8080:8080 rioachyar04/user

docker container start user

docker exec -it user /bin/sh # masuk ke shell container
/go $ whoami # cek user saat ini
rio # si rio
/go $ 



# ARGUMENT INSTRUCTION

FROM golang:1.18-alpine

ARG app=yo

RUN mkdir app
COPY main.go app
RUN mv app/main.go app/${app}.go # pindah dari folder 1 ke 1 lalu rename sesuai value arg


EXPOSE 8080
ENV app=${app} # timpa value arg agar gak error saat run container
CMD go run app/${app}.go


docker build -t rioachyar04/arg arg --build-arg app=achyar # build image baru dengan value arg app achyar


docker container create --name arg -p 8080:8080 rioachyar04/arg # buat container

docker container start arg # start container

docker exec -it arg /bin/sh # masuk shell container
# Error response from daemon: container 724f895c1dcb4852fc029e5f71fac21b46c37f9b68653b98f74d4ecf6b676d27 is not running # error karna arg hanya di execute saat di build(run) sedangakn cmd di execute saat container di jalankan

docker container logs arg                            
# stat app/.go: no such file or directory

docker exec -it arg /bin/sh # timpa pake env
/go # ls app/
achyar.go # seperti custom arg yang di awal build
/go # 


# HEALTH CHECK INSTRUCTION

FROM golang:1.18-alpine

RUN apk --no-cache add curl

RUN mkdir app

COPY main.go app

HEALTHCHECK --interval=5s --start-period=5s CMD curl -f http://localhost:8080/health # mulai app 5 detik lalu hit url setiap 5 detik sekali untuk health check

CMD go run app/main.go # run file.go


docker build -t rioachyar04/health health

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



# ENTRYPOINT INSTRUCTIONS

FROM golang:1.18-alpine


RUN mkdir /app/

COPY main.go /app/

EXPOSE 8080
ENTRYPOINT [ "go", "run" ]
CMD [ "/app/main.go" ] # setiap cmd di execute entry point juga di execute : go run /app/main.go

# kayak biasalah
docker build -t rioachyar04/entry entry

docker container create --name entry -p 8080:8080 rioachyar04/entry

docker container start entry

docker container logs entry



# MULTI STAGE BUILDER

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


docker build -t rioachyar04/multi multi

docker container create --name multi -p 8080:8080 rioachyar04/multi

docker container start multi

docker exec -it multi /bin/sh
/app # ps aux
PID   USER     TIME  COMMAND
    1 root      0:00 /app/main # dari stage 1 yang udah di compile ke stage 2
   14 root      0:00 /bin/sh
   22 root      0:00 ps aux
/app # 



# DOCKER HUB REGISTRY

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