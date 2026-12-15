#!/bin/bash
# this is for demo of for loop
<< comments
1 for arguement
2 start range
3 end range
comments

for (( num=$2 ; num<=$3 ; num++ ))
do
	mkdir "$1$num"
done
