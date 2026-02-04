#!/bin/bash
# This script manages an interactive family database file 

while true
do
    # Clear the terminal screen for a clean menu display 
    clear
    
    # Display the main menu options to the user 
    echo -e "What would you like to do?
    Add an entry (a)
    Search an entry (s)
    Quit (q)
    Enter your choice (a/s/q)-->\c"
    
    # Read the user's menu selection 
    read ANSWER

    case $ANSWER in
        a|A )
            # Section to add a new family member record 
            echo -e "Name of the family member --> \c"
            read NAME
            echo -e "Family member's relation to you -->\c"
            read RELATION
            echo -e "Family member's telephone number --> \c"
            read PHONE
            
            # Save the record into the 'database' file using tabs for formatting 
            echo -e "$NAME\t$RELATION\t$PHONE" >> database
            ;;

        s|S )
            # Section to search for a specific entry in the database 
            echo -e "What word would you like to look for? --> \c"
            read WORD
            
            # Search the 'database' file and pause for 4 seconds to view results 
            grep "$WORD" database
            sleep 4
            ;;

        q|Q )
            # Exit the script execution 
            exit
            ;;

        * )
            # Handle invalid input and prompt the user again 
            echo "Error: You must enter either the letter a, s, or q."
            sleep 4
            ;;
    esac
done
