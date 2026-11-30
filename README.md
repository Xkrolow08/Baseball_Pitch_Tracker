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
