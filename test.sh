#!/bin/bash



if curl -sf http://localhost:5002/ >/dev/null; then
	echo " blue is up "
       docker run -d -p 5003:5002 -e MYSQL_HOST=mysql -e MYSQL_USER=root -e MYSQL_PASSWORD=root -e MYSQL_DB=mydb --network app-network --name pythongreen two-tier-flask-app-frontend 
	sudo sed -i 's/5002/5003/g' /etc/nginx/conf.d/site1.conf
	sudo systemctl reload nginx
        docker rm -f pythonblue

elif curl -sf http://localhost:5003/ >/dev/null; then

	echo "green is up"
        docker run -d -p 5002:5002 -e MYSQL_HOST=mysql -e MYSQL_USER=root -e MYSQL_PASSWORD=root -e MYSQL_DB=mydb --network app-network --name pythonblue two-tier-flask-app-frontend
        sudo sed -i 's/5003/5002/g' /etc/nginx/conf.d/site1.conf
	sudo systemctl reload nginx
        docker rm -f pythongreen
fi
