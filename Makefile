HUGO := hugo
FILES := $(shell find content layouts static themes -type f)

help:
	@echo "Usage: make (all|clean|server|publish|post)"

clean:
	-rm -rf public

build: $(FILES)
	$(HUGO)

publish:
	rsync -rP --delete --remove-source-files -e "ssh -c arcfour" ./public/ aluck@curly:helpsome/

all: clean build publish
