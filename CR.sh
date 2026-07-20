#!/bin/bash
#
# 'C-pile & Run' Utility
# 
#
#
# Fast way to just complie '.C' files and run!!!
#
# I premuse youre using gcc and on some flavor of a linux distro.
#
#
# Set default 'to-be-complied' file/s to a '.c' file.
#
default_TBC="hello.c"
#
# Set default 'name-of-executable' file.
#
default_filename="hello"
#
# Set the default flag/s to your preferance. The default is '-o'
#
default_flag="-o"
#
# Set whether you want to ONLY auto-complie the stated default files. 1=True 0=False
#
autoComplie=1
#
# Set whether you want to auto-run your exeutable, after compliation. 1=True 0=False
autoRun=1
#
#
#
# program starts here

echo "Edit the script for more control."	#comment me to not see me!!!

if [ $autoComplie -eq 1  ]; then

	if [ -e "$default_TBC" ]; then

		if [ $default_filename != "" ]; then

			gcc $default_flag $default_filename $default_TBC
	       		echo -e "$default_TBC has been complied at:"
                        pwd

                        if [ "$autoRun" -eq 1 ]; then
                        ./$default_filename 
                        fi
                       
		else
			echo "Error: Default 'file-name' was not set!!!"
			echo "Check to see of you made a mistake."
		fi
	else
		echo "Error: Default 'To-Be-Complied' file wasnt found!!!"
		echo "Check to see if you made a mistake."
	fi
else

MainFunc()
{

	# List files compatible to be complied
	echo "|---list of compilable files---|"
	ls -C -F *.c
	echo -e "\nWhich file/s to be complied?"
        
        # Only prints when user has set a default_TBC file.
	if [ "$default_TBC" != "" ]; then
		echo "Or just type [y] to just use default file: $default_TBC"
	fi

	read fileTBC

	# whether user wants to use default_TBC or not.
        if [[ "$fileTBC" == 'y' && "$default_TBC" != "" ]]; then
			fileTBC=$default_TBC
        fi
        
	echo -e "\nFile set to: $fileTBC"
        


	# name executable file
	echo -e "\nName your executable file."
	read filename
	exeFileName=$filename

	echo -e "\nExecutable name set to: $exeFileName"

	# Set flags for complier
	echo -e "\nDefault flag is '$default_flag'\n"
	echo -e "\nUse default flag/s? [y/n]"
	read SetFlag

	if [[ "$SetFlag" = 'y' || "$SetFlag" = 'Y' ]]; then

	       FlagSet=$default_flag
        else
		echo -e "\nSet copiler flags.\n"
		read setflag
		FlagSet=$setflag
	fi

	# compile
	gcc $FlagSet $exeFileName $fileTBC
	echo -e "\n$fileTBC has be complied.\n"
        
        if [ "$autoRun" -eq 1 ]; then
	        ./$filename        
        fi

}

echo "Auto complie is off, btw." #comment me if don't want to see me!!!
MainFunc

fi

