#!/usr/bin/env bash

# Function to flood terminal background with random colors for celebration
color_flood() {
  for i in {1..50}; do
    color_code=$((40 + RANDOM % 8))
    printf "\033[${color_code}m"
    printf "\033[2J"
    printf "\033[H"
    sleep 0.05
  done
  printf "\033[0m"
  printf "\033[2J\033[H"
}

# Check if user already won
if [ -e won.dat ]; then
  echo "You can't play again, you already won the game."
  read -n1 -s -r -p "Press any key to close..."
  echo
  exit 0
fi

questions=(
  "Are you sure?"
  "You certain about this?"
  "Positive you want to keep going?"
  "No doubts about this choice?"
  "Confident this is what you want?"
  "You really want to proceed?"
  "Is this absolutely what you intend?"
  "Still convinced this is the right move?"
  "No second thoughts here?"
  "Are you totally sure about that?"
  "Is this definitely what you had in mind?"
  "Completely convinced this is the path you want?"
  "Are you absolutely okay with this?"
  "Do you stand by this decision?"
  "Is this really the hill you want to die on?"
  "No hesitation before you commit to this?"
  "Are you entirely comfortable moving forward?"
  "Sure you don’t want to back out now?"
  "Is this choice final in your mind?"
  "Do you truly, honestly want to continue?"
  "Are you sure you won’t regret this later?"
  "Is this the outcome you genuinely prefer?"
  "Are you certain you’re not second-guessing this?"
  "Would you still choose this if you had a do-over?"
  "Last chance: are you still sure about this?"
)

last_index=$(( ${#questions[@]} - 1 ))

i=0
while true; do
  echo "${questions[i]}"
  read -r -p "(yes/no): " answer

  case "$answer" in
    [Yy]* )
      if [ "$i" -eq "$last_index" ]; then
        color_flood
        echo "Congratulations, you have won \$100!"
        # Create the won.dat file to mark the win
        touch won.dat
        echo "Alright, goodbye."
        read -n1 -s -r -p "Press any key to close..."
        echo
        sleep 3s
        exit 0
      else
        i=$(( i + 1 ))
      fi
      ;;
    [Nn]* )
      echo "Alright, goodbye."
      read -n1 -s -r -p "Press any key to close..."
      echo
      sleep 3s
      exit 0
      ;;
    * )
      echo "Please answer yes or no."
      ;;
  esac
done
