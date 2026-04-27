docker pull sonatype/nexus3:latest
docker volume create nexus-data
docker network create cicd-net
docker run -d -p 8081:8081 --name nexus -v nexus-data:/nexus-data --network cicd-net sonatype/nexus3:latest 
docker exec -it nexus /bin/bash
docker exec -it nexus cat /nexus-data/admin.password
xdg-open http://localhost:8081 & > nul
cmd.exe /c start http://localhost:8081
