#!/bin/bash

<< disclaimer 
this is just  for infotaiment purpose 
disclaimer

read -p "jetha ki wife kon hai?" wife
read -p "jetha ka pyar" pyar

if [[ $wife == "daya" ]]; then
	echo "you are right!"
elif [[ $pyar -ge 100 ]];
then
	echo "jetha is loyal"
else
	echo "wrong answer!"
fi

