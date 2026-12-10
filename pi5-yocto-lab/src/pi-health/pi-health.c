#define _POSIX_C_SOURCE 200809L
#include <errno.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>

static int sample(void)
{
    double uptime;
    unsigned long available;
    char line[256];
    FILE *file = fopen("/proc/uptime", "r");
    if (!file) {
        perror("/proc/uptime");
        return 1;
    }
    int valid = fscanf(file, "%lf", &uptime) == 1;
    fclose(file);
    if (!valid) {
        fputs("Invalid /proc/uptime\n", stderr);
        return 1;
    }
    file = fopen("/proc/meminfo", "r");
    if (!file) {
        perror("/proc/meminfo");
        return 1;
    }
    while (fgets(line, sizeof line, file)) {
        if (sscanf(line, "MemAvailable: %lu", &available) == 1) {
            fclose(file);
            if (printf("uptime_s=%.2f mem_available_kib=%lu\n", uptime, available) < 0 ||
                fflush(stdout) == EOF) {
                perror("stdout");
                return 1;
            }
            return 0;
        }
    }
    fputs("Cannot read MemAvailable from /proc/meminfo\n", stderr);
    fclose(file);
    return 1;
}

int main(int argc, char **argv)
{
    long period = 5;
    if (argc == 2) {
        char *end;
        errno = 0;
        period = strtol(argv[1], &end, 10);
        if (errno || end == argv[1] || *end || period < 1 || period > 86400)
            period = 0;
    }
    if (argc > 2 || !period) {
        fprintf(stderr, "Usage: %s [seconds: 1..86400]\n", argv[0]);
        return 2;
    }
    for (;;) {
        if (sample())
            return 1;
        struct timespec remaining = { .tv_sec = period };
        while (nanosleep(&remaining, &remaining) < 0) {
            if (errno != EINTR) {
                perror("nanosleep");
                return 1;
            }
        }
    }
}
