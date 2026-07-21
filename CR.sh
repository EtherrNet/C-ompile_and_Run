#!/bin/bash
#
# 'Compile & Run' Bash Utility Script
#
#
#
# Fast way to just complie '.C' files and run!!!
#
# I premuse youre using gcc and bash.
#
#
#
# Set default 'to-be-complied' file/s to a '.c' file.
default_cFiles="hello.c"
#
# Set default 'name-of-executable' file. 
default_outName="hello"
#
# Set the default flag/s to your preferance. The default is '-o'
default_gccFlag="-o"
#
# Set whether you want to ONLY auto-complie the stated default files. 1=True 0=False
autoComplie=0
#
# Set whether you want to auto-run your exeutable, after compliation. 1=True 0=False
autoRun=1


autoFunc(){

        if [ "$default_cFiles" != ""  ]; then
                echo "Selected C files were set!"
        else
                echo "Error: 'default_cFiles' were not set."
                FuncListFiles
                exit
        fi
        
        if [ -e "$default_cFiles" ]; then
                echo "C files were found!"
        else
                echo "Error: C files were not found!"
                exit
        fi
        
        if [ "$default_outName" != ""  ]; then
                echo "File was named"
        else
                echo "Error: 'default_outName' wasn't set."
                exit
        fi


        gcc $default_gccFlag $default_outName $default_cFiles

        # Comment this out if not needed
        echo -e "[$default_cFiles]\nHave been complied"

        if [ "$autoRun" -eq 1  ]; then
                ./$default_outName
        fi

}

FuncListFiles()
{
echo "|---List-of-compliable-file---|" >&2 
ls --color=auto -F *.c
echo "" >&2
}


askForFiles(){
        
        bool=1
        echo -e "Select files for compiling by typing them out.\nNeed help? type '?'\n" >&2
        FuncListFiles >&2

        while [ $bool -eq 1 ]
        do
                read SF
                FilesSelected=$SF

                if [ "$SF" = "?"  ]; then
                        echo "Command List:" >&2 
                        echo -e "ls: list compliable file\n?: for command list.\ndef: Use default set '.c' files" >&2
                elif [ "$SF" = "ls"  ]; then
                        FuncListFiles >&2
        
                elif [ "$SF" = "def"  ]; then
                        bool=0
                
                        echo "$default_cFiles"
                else
                        echo "Correct selected files? [y/n]" >&2
                        echo "$FilesSelected" >&2
        
                        read -r YN

                        if [[ "$YN" = 'y' || "$YN" = 'Y' ]]; then 
                                bool=0
                                
                                echo "$FilesSelected"
                        else
                                echo "Got it." >&2
                        fi
                fi

        done
}

askForName(){
        bool=1
        
        while [ $bool -eq 1 ]
        do              
                
                echo -e "Name output file\nType 'def' to use default file out name" >&2
                read -r filename
                
                if [ "$filename" = "def" ]; then 
                        bool=0
                        echo "$default_outName"
                        continue
                        
                fi

                echo "Correct name? [y/n]" >&2
                echo -e "$filename\n" >&2
                read -r YN

                if [[ "$YN" = 'y' || "$YN" = 'Y' ]]; then  
                        bool=0
                        echo "$filename"
                else
                        echo "Got it." >&2

                fi
        done
}

askForFlags(){

        bool=1

        while [ $bool -eq 1 ]
        do 
        
                echo -e "Set complier flags.\nType 'def' for default flag.\nCurrent default [$default_gccFlag]" >&2
                read -r Flags
                echo -e "\nCorrect flags? [y/n]" >&2
                
                if [ "$Flags" = "def" ]; then
                        bool=0
                        echo "$default_gccFlag"
                        continue
                else
                        echo "$Flags" >&2
                fi
                
                read -r YN

                if [[ "$YN" = 'y' || "$YN" = 'Y' ]]; then 
                        bool=0
                        echo "$Flags"
                        
                else
                        echo -e "\nGot it." >&2

                fi
        done
}

manualFunc(){

        
        Set_cFiles=$(askForFiles)
        echo -e "Files selected: $Set_cFiles\n"

        Set_outName=$(askForName)
        echo -e "Name of out file: $Set_outName\n"

        Set_Flags=$(askForFlags)
        echo -e "Flags set: $Set_Flags\n"

        gcc "$Set_Flags" "$Set_outName" "$Set_cFiles"

        echo "File has been complied" # comment me out if you like

        if [ $autoRun -eq 1  ]; then
        ./"$Set_outName"
        fi


}

# Program starts here

if [ "$autoComplie" -eq 1 ]; then
        autoFunc
else
        echo -e "\nAuto-complie is set to 0\nEdit me for more options!" # comment to hide
        manualFunc
fi

