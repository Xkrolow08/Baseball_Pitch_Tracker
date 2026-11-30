# Baseball_Pitch_Tracker
Bash-based MLB pitching analysis system that tracks different pitchers' pitch counts and averages
over various periods of time, including one outing and over a single season using Baseball Savant.
How it works:
1. search for a pitcher
2. search for a year
3. view game pitch count (if current)
4. visit season pitch counts
5. visit highest count in the season
6. view average pitches per start
7. view last 5 starts (if current)
8. allow to either search for another season, pitcher, or exit
## Technology Stack
- Bash: Main programming language
- Text files: Stores sample pitcher data
- GitHub: Project version control
## Roadmap
- [x] Search for a pitcher and season
- [x] Display individual game pitch counts
- [x] Calculate season totals and averages
- [x] Display highest pitch count
- [x] Display last five starts
- [x] Allow users to search for another pitcher without restarting
- [ ] Integrate live Baseball Savant data
- [ ] Separate Balls and Strikes
- [ ] Determine how many innings pitched 
- [ ] Determine Pitches per individual inning
## Setup Instructions

1. Clone the repository:
   git clone https://github.com/Xkrolow08/Baseball_Pitch_Tracker.git
2. Navigate into the project folder:
   cd Baseball_Pitch_Tracker
3. Make sure Git Bash is installed.
4. Run the program:
   bash main.sh
## Sample Input and Output

**Sample Input**

Enter pitcher name: Example Pitcher

Enter season year: 2026

**Sample Output**

Pitcher: Example Pitcher

Season: 2026

SEASON SUMMARY

Total pitches: 655
Average pitches per start: 93.6
Highest pitch count: 103

Rolling five-start average: 92.4 pitches

The program also displays individual game pitch counts and the last five starts.

**Data Source**

This project currently uses two dummy pitchers from 2026 for its data, but I plan on integrating statistics from Baseball Savant, covering actual MLB pitchers.

**The Problem**

MLB and baseball as a sport has shifted from mostly managerial feel to an analytical takeover. With analytics becoming increasingly prominent, players are looking at any way that they can get the best numbers possible, from spin rate, to ERA, to pitch count. There has been a lot of search into pitch counts in baseball, but there isn't a "right" way to use them correctly. Baseball Pitch Tracker is a first step into tackling this problem, as it takes pitch counts from specific games, season averages, season highs, and five-game-averages. This could be used in the future to determine if a pitcher is normally at a certain pitch count, but anytime they go over a certain amount above that average, they must take an extra rest day or be placed on the Injured List if it is affecting them too much. With analytics driving baseball, there is always something that can be done to become a better player and organization.

**Live Demo**
https://youtu.be/wxHewBr_MHA
