CC ?= cc
CFLAGS ?= -O2 -Wall -Wextra

pi-health: pi-health.c
	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $< $(LDLIBS)

.PHONY: clean
clean:
	$(RM) pi-health
