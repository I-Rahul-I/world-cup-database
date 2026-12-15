#! /bin/bash

if [[ $1 == "test" ]]
then
  PSQL="psql --username=postgres --dbname=worldcuptest -t --no-align -c"
else
  PSQL="psql --username=freecodecamp --dbname=worldcup -t --no-align -c"
fi

# Do not change code above this line. Use the PSQL variable above to query your database.
cat games.csv | while IFS=',' read year round winr oppo win_goals oppo_goals
do
  if [[ $year != 'year' ]]
  then
    T1_ID=$($PSQL "select team_id from teams where name='$winr'")
    if [[ -z $T1_ID ]]
    then
      $PSQL "insert into teams(name) values('$winr')"
      T1_ID=$($PSQL "select team_id from teams where name='$winr'")
    fi

    T2_ID=$($PSQL "select team_id from teams where name='$oppo'")
    if [[ -z $T2_ID ]]
    then
      $PSQL "insert into teams(name) values('$oppo')"
      T2_ID=$($PSQL "select team_id from teams where name='$oppo'")
    fi

    $PSQL "insert into games(year,round,winner_id,opponent_id,winner_goals,opponent_goals) values($year,'$round',$T1_ID,$T2_ID,$win_goals,$oppo_goals)"

  fi
done