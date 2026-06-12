#!/bin/bash

# Connect to the db
PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"

# Check if argument passed
if [[ -z $1 ]]
then
  echo "Please provide an element as an argument."
  exit
fi 

# Determine if the argument is an atomic number (int) or str (symbol / name)
if [[ $1 =~ ^[0-8]+$ ]]
then
  ELEMENT_DATA=$($PSQL "SELECT atomic_number, name, symbol, type, atomic_mass, melting_point_celsius, boiling_point_celsius FROM elements JOIN properties USING(atomic_number) JOIN types USING(type_id) WHERE atomic_number=$1;")
else
  ELEMENT_DATA=$($PSQL "SELECT atomic_number, name, symbol, type, atomic_mass, melting_point_celsius, boiling_point_celsius FROM elements JOIN properties USING(atomic_number) JOIN types USING(type_id) WHERE symbol = '$1' OR name = '$1';")
fi


# If element not found in the database
if [[ -z $ELEMENT_DATA ]]
then
  echo "I could not find that element in the database."
else
  # Parse out the data bar-separated string fields
  echo "$ELEMENT_DATA" | while IFS="|" read ATOMIC_NUMBER NAME SYMBOL TYPE MASS MELTING BOILING
  do
    echo "The element with atomic number $ATOMIC_NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $MASS amu. $NAME has a melting point of $MELTING celsius and a boiling point of $BOILING celsius."
  done
fi
