#include <stdio.h>

int main(int argc, char **argv)
{
    const char *path = argc > 1 ? argv[1] : "/dev/pi_lab";
    FILE *fp = fopen(path, "r");
    if (!fp) {
        perror(path);
        return 1;
    }
    char buf[128];
    while (fgets(buf, sizeof buf, fp)) {
        if (fputs(buf, stdout) == EOF) {
            fclose(fp);
            return 1;
        }
    }
    int failed = ferror(fp);
    fclose(fp);
    return failed || fflush(stdout) == EOF;
}
