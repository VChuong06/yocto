# gdb

PC · root repo

```bash
gcc -g -O0 applications/pi-health.c -o /tmp/pi-health-debug
gdb -q -batch -ex "break main" -ex run -ex bt --args /tmp/pi-health-debug 1 2
```

Dùng binary có symbol, xác nhận stack frame và tham số.
