SHELL := /bin/bash
IMAGE := FemboyOS-0.1.0-x86_64.iso
DIST := out
.PHONY: build test clean
build:
	./scripts/build-iso.sh
test:
	qemu-system-x86_64 -m 4096 -cdrom $(DIST)/$(IMAGE)
clean:
	rm -rf $(DIST) work
