#!/bin/bash  
<< disclaimer 
this is just for infotaiment
disclaimer

#this id function definition
function is_loyal(){
read -p "$1 ki wife kon hai?" wife 
read -p "$1 ka pyar" pyar  
if [[ $wife == "daya" ]]; 
then 
	echo "you are right!" 
elif [[ $pyar -ge 100 ]]; 
then  
	echo "$1 is loyal"  
else
	echo "wrong answer!"
fi
}

#this is function call
is_loyal "tom"
