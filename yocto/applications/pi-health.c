#include <stdio.h>
#include <stdlib.h>
#include <errno.h>
#include <unistd.h>

static long number(const char *s)
{
    char *end;
    errno = 0;
    long n = strtol(s, &end, 10);
    if (errno || end == s || *end || n < 1 || n > 86400)
        return -1;
    return n;
}

static int sample(void)
{
    char line[256];
    unsigned long available;
    double uptime;
    FILE *fp = fopen("/proc/uptime", "r");
    if (!fp) {
        perror("/proc/uptime");
        return 1;
    }
    int valid = fscanf(fp, "%lf", &uptime);
    fclose(fp);
    if (valid != 1) {
        fputs("Invalid uptime\n", stderr);
        return 1;
    }
    fp = fopen("/proc/meminfo", "r");
    if (!fp) {
        perror("/proc/meminfo");
        return 1;
    }
    while (fgets(line, sizeof line, fp)) {
        if (sscanf(line, "MemAvailable: %lu", &available) == 1) {
            fclose(fp);
            if (printf("uptime_s=%.2f mem_available_kib=%lu\n", uptime, available) < 0 ||
                fflush(stdout) == EOF) {
                perror("stdout");
                return 1;
            }
            return 0;
        }
    }
    fclose(fp);
    fputs("Cannot read MemAvailable\n", stderr);
    return 1;
}

int main(int argc, char **argv)
{
    long interval = argc > 1 ? number(argv[1]) : 5;
    long count = argc > 2 ? number(argv[2]) : 0;
    if (argc > 3 || interval < 0 || count < 0) {
        fprintf(stderr, "Usage: %s [seconds [samples]] (1..86400)\n", argv[0]);
        return 2;
    }
    for (;;) {
        if (sample())
            return 1;
        if (count && --count == 0)
            return 0;
        sleep((unsigned int)interval);
    }
}
