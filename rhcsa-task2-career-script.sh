#!/bin/bash
################################################################################
# RHCSA RHEL 9 EXAM PRACTICE - TASK 2
# Topic: Conditional Script with Arguments
################################################################################

# QUESTION 1:
# Create a script /root/career.sh that:
# - Prints "Yes, I'm a Systems Engineer." when run with: ./career.sh me
# - Prints "Okay, they do cloud engineering." when run with: ./career.sh they
# - Prints "Usage: ./career.sh me|they" for any invalid or empty argument

################################################################################
# SOLUTION STEPS
################################################################################

# Step 1: Create the script
vim /root/career.sh

# Step 2: Add this content (press 'i' to insert):

#!/bin/bash

if [ "$1" == "me" ]
then
    echo "Yes, I'm a Systems Engineer."
elif [ "$1" == "they" ]
then
    echo "Okay, they do cloud engineering."
else
    echo "Usage: ./career.sh me|they"
fi

# Step 3: Save and exit (press ESC, then type :wq)

# Step 4: Make it executable
chmod +x /root/career.sh

################################################################################
# TEST YOUR SCRIPT
################################################################################

./career.sh me        # Expected: Yes, I'm a Systems Engineer.
./career.sh they      # Expected: Okay, they do cloud engineering.
./career.sh           # Expected: Usage: ./career.sh me|they
./career.sh wrong     # Expected: Usage: ./career.sh me|they

################################################################################
# KEY CONCEPTS
################################################################################
# $1          = First argument after script name
# if/elif/else = Conditional statements
# [ "$1" == "me" ] = Compare argument with string
# then        = Execute following commands if condition is true
# fi          = End if statement
################################################################################
