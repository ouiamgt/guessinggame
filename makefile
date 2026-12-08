README.md: guessinggame.sh makefile
	@echo "# Guessing Game" > README.md
	@echo "" >> README.md
	@echo "A Bash game that asks the user to guess how many files are in the current directory." >> README.md
	@echo "" >> README.md
	@echo "## Project information" >> README.md
	@echo "" >> README.md
	@echo "- **Date and time make was run:** $$(date)" >> README.md
	@echo "- **Lines of code in guessinggame.sh:** $$(wc -l < guessinggame.sh | tr -d ' ')" >> README.md
	@echo "" >> README.md
	@echo "## Run the game" >> README.md
	@echo "" >> README.md
	@echo '```bash' >> README.md
	@echo "bash guessinggame.sh" >> README.md
	@echo '```' >> README.md

.PHONY: all
all: README.md
