// SPDX-License-Identifier: GPL-2.0-only
#include <linux/init.h>
#include <linux/module.h>

static int __init hello_start(void)
{
    pr_info("pi-hello: loaded\n");
    return 0;
}

static void __exit hello_stop(void)
{
    pr_info("pi-hello: unloaded\n");
}

module_init(hello_start);
module_exit(hello_stop);
MODULE_LICENSE("GPL");
