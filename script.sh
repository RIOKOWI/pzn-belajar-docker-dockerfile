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