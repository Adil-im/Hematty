BLOOD ?= $(if $(wildcard .tools/blood/blood),.tools/blood/blood,blood)

.PHONY: all deps build release run test check smoke clean

all: build

deps:
	$(BLOOD) pkg fetch

build:
	$(BLOOD) build --dev hematty.main -o ./hematty

release:
	$(BLOOD) build hematty.main -o ./hematty

run: build
	./hematty

test:
	$(BLOOD) test hematty.blood

check:
	$(BLOOD) check
	$(BLOOD) lint hematty.blood

smoke: build
	./hematty --screenshot smoke.png -e /bin/sh -ec 'test "$$TERM" = xterm-256color; test "$$COLORTERM" = truecolor; printf "hematty — Blood terminal\r\n\033[31mred\033[0m \033[32mgreen\033[0m \033[34mblue\033[0m\r\n"; printf "PTY size: "; stty size; printf "Unicode: λ café 日本語\r\n"'

clean:
	rm -f hematty smoke.png
