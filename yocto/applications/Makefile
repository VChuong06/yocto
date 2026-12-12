CC ?= cc
CFLAGS ?= -O2 -Wall -Wextra
.PHONY: all clean
all: pi-health read-device
pi-health read-device: %: %.c
	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $< $(LDLIBS)
clean:
	$(RM) pi-health read-device
