SHELL := /bin/bash
IMAGE := FemboyOS-0.1.0-amd64.iso
DIST := dist
.PHONY: config build test clean
config:
	chmod +x auto/config
	./auto/config
build: config
	sudo lb clean --purge
	sudo lb build
	sudo mkdir -p $(DIST)
	sudo cp -f binary-hybrid.iso $(DIST)/$(IMAGE)
	sudo chown -R "$$USER":"$$USER" $(DIST)
	sha256sum $(DIST)/$(IMAGE) > $(DIST)/SHA256SUMS
test:
	qemu-system-x86_64 -m 4096 -cdrom $(DIST)/$(IMAGE)
clean:
	sudo lb clean --purge || true
	rm -rf $(DIST) binary-hybrid.iso
