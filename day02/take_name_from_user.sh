#!/bin/bash

read -p "enter your name:" username
echo "you entered $username"
sudo useradd -m $username
echo "new user added" 

