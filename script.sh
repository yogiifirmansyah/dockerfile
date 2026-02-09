# FROM Instruction
docker build -t yogifirmansyah1407/from 1-from

docker image ls

# RUN Instruction
docker build -t yogifirmansyah1407/run 2-run

docker build -t yogifirmansyah1407/run 2-run --progress=plain --no-cache

# CMD Instruction
docker build -t yogifirmansyah1407/command 3-command

docker inspect image yogifirmansyah1407/command

docker run --name command yogifirmansyah1407/command

docker container logs command

# LABEL Instruction
docker build -t yogifirmansyah1407/label 4-label

docker inspect image yogifirmansyah1407/label

# ADD Instruction
docker build -t yogifirmansyah1407/add 5-add

docker container create --name add yogifirmansyah1407/add

docker start add

docker container logs add

# COPY Instruction
docker build -t yogifirmansyah1407/copy 6-copy

docker container create --name copy yogifirmansyah1407/copy

docker start copy

docker container logs copy

# IGNORE Instruction
docker build -t yogifirmansyah1407/ignore 7-ignore

docker container create --name ignore yogifirmansyah1407/ignore

docker start ignore

docker container logs ignore

# EXPOSE Instruction
docker build -t yogifirmansyah1407/expose 8-expose

docker image inspect yogifirmansyah1407/expose

docker container create --name expose -p 8080:8080 yogifirmansyah1407/expose

docker start expose

docker container ls

docker stop expose

# ENV Instruction
docker build -t yogifirmansyah1407/env 9-env

docker image inspect yogifirmansyah1407/env

docker container create --name env --env APP_PORT=8089 -p 8089:8089 yogifirmansyah1407/env

docker start env

docker container ls

docker container logs env

docker stop env

# VOLUME Instruction
docker build -t yogifirmansyah1407/volume 10-volume

docker container create --name volume -p 8080:8080 yogifirmansyah1407/volume

docker container start volume

docker container logs volume

docker container inspect volume

# WORKDIR Instruction
docker build -t yogifirmansyah1407/workdir 11-workdir

docker container create --name workdir -p 8080:8080 yogifirmansyah1407/workdir

docker container start workdir

docker container exec -i -t workdir /bin/sh

# USER Instruction
docker build -t yogifirmansyah1407/user 12-user

docker container create --name user -p 8080:8080 yogifirmansyah1407/user

docker container start user

docker container exec -i -t user /bin/sh

# USER Instruction
docker build -t yogifirmansyah1407/arg 13-arg --build-arg app=yf

docker container create --name arg -p 8080:8080 yogifirmansyah1407/arg

docker container start arg

docker container exec -i -t arg /bin/sh

# HEALTHCHECK Instruction
docker build -t yogifirmansyah1407/health 14-health

docker container create --name health -p 8080:8080 yogifirmansyah1407/health

docker container start health

docker container ls

docker container inspect health

# ENTRYPOINT Instruction
docker build -t yogifirmansyah1407/entrypoint 15-entrypoint

docker container create --name entrypoint -p 8080:8080 yogifirmansyah1407/entrypoint

docker container start entrypoint

docker container exec -i -t entrypoint /bin/sh

# MULTI Instruction
docker build -t yogifirmansyah1407/multi 16-multi

docker image ls

docker container create --name multi -p 8080:8080 yogifirmansyah1407/multi

docker container start multi



