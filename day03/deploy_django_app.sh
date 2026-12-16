#!/bin/bash
<< task 
Deploy a Django app and handle the code for errors
task

code_clone(){
	echo "cloning the django app"
	git clone https://github.com/LondheShubham153/django-notes-app.git
}

install_requirements(){
	echo "Installing dependencies"

	sudo apt-get update
	sudo apt-get install docker.io nginx -y
}
required_restarts(){
	echo "enabling docker and nginx"

	sudo systemctl enable docker 
	sudo systemctl enable nginx
	
	sudo systemctl start docker
	sudo systemctl start nginx	
}
deploy(){
	echo "Building docker image"
	
	cd django-notes-app || return 1
	sudo docker build -t notes-app .
	
	echo "running docker container" 
	
	sudo docker run -d -p 8000:8000 notes-app:latest
}

echo "*********Deployment started*********"
code_clone
install_requirements
required_restarts
deploy 
echo "*********Deployment done*********"

