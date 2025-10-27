.PHONY: all clean

all: README.md

README.md: guessinggame.sh
	@echo "# Guessing Game" > README.md
	@echo "" >> README.md
	@echo "Generated on: $$(date '+%Y-%m-%d %H:%M:%S %Z')" >> README.md
	@echo "" >> README.md
	@echo "Lines of code in guessinggame.sh: $$(wc -l < guessinggame.sh)" >> README.md
	@echo "" >> README.md
	@echo "## How to run" >> README.md
	@echo "\`\`\`bash" >> README.md
	@echo "bash guessinggame.sh" >> README.md
	@echo "\`\`\`" >> README.md

clean:
	@rm -f README.md

