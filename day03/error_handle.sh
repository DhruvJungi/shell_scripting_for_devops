#!/bin/bash

create_directory() {
	mkdir demo
}
if ! create_directory; then
	echo "the code is being exited because the file is already exist."
	exit 1
fi
echo "this should not work because the code is interrupted"
