# Random Numbers 1-10

A simple bash script that outputs the numbers 1 through 10 in random order, with each number appearing exactly once.

## Description

This script generates a random permutation of the numbers 1-10 using only bash and standard Unix utilities. It uses brace expansion to generate the sequence and `--random-sort` to randomize the output. It is easy to read and simple which aligns with the use of bash.

## Build Instructions

### Prerequisites

- A shell that supports brace expansion (Bash 3.0+, Zsh, or other POSIX shells)
- Unix/Linux environment 

### Installation Steps

**Option 1: Clone from GitHub**
```bash
git clone https://github.com/YagmurSimsekk/linux-technical-exercises.git
cd linux-technical-exercises/random-numbers
```

**Option 2: Create Manually**
```bash
cat > random_10.sh << 'EOF'
#!/usr/bin/env bash
set -e

printf "%s\n" {1..10} | sort --random-sort
EOF

chmod +x random_10.sh
```

## Usage

Run the script to print random numbers to standard output to terminal:
```bash
./random_10.sh
```

Save output to a file:
```bash
./random_10.sh > output.txt
```

Pipe to other commands:
```bash
./random_10.sh | head -n 3    # Get first 3 numbers
./random_10.sh | sort -n      # Sort the random numbers in ascending order
```

## Tests

Run the test:
```bash
bash test.sh
```

## Known Limitations / Bugs

- **Shell requirement:** Requires a shell that supports brace expansion. May not work on all shells.
- **Output format:** Prints each number on a separate line. Cannot print all numbers on the same line without modifying the script.
- **Randomness quality:** The randomization depends on the system's `sort --random-sort` implementation. It uses hash-based sorting rather than a true shuffle algorithm, so it may not be cryptographically secure.
