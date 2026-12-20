BRIM ?= brim
PKGS = sdl3 fluidsynth libgme

robotfight: main.b
	$(BRIM) $(BRIMFLAGS) $$(pkg-config --cflags $(PKGS)) -o $@ main.b $$(pkg-config --libs $(PKGS))

run: robotfight
	./robotfight

clean:
	rm -f robotfight

.PHONY: run clean
