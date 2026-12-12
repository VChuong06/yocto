// SPDX-License-Identifier: GPL-2.0-only
#include <linux/module.h>
#include <linux/platform_device.h>
#include <linux/of.h>
#include <linux/miscdevice.h>
#include <linux/fs.h>
#include <linux/slab.h>

static ssize_t lab_read(struct file *file, char __user *dest,
                        size_t length, loff_t *offset)
{
    static const char message[] = "pi-lab ready\n";
    return simple_read_from_buffer(dest, length, offset, message,
                                   sizeof(message) - 1);
}

static const struct file_operations lab_ops = {
    .owner = THIS_MODULE,
    .read = lab_read,
};

static void release_misc(void *data)
{
    misc_deregister(data);
}

static int lab_probe(struct platform_device *pdev)
{
    struct miscdevice *misc;
    int error;

    misc = devm_kzalloc(&pdev->dev, sizeof(*misc), GFP_KERNEL);
    if (!misc)
        return -ENOMEM;
    misc->minor = MISC_DYNAMIC_MINOR;
    misc->name = "pi_lab";
    misc->parent = &pdev->dev;
    misc->fops = &lab_ops;
    error = misc_register(misc);
    if (error)
        return error;
    error = devm_add_action_or_reset(&pdev->dev, release_misc, misc);
    if (!error)
        dev_info(&pdev->dev, "pi-lab: ready\n");
    return error;
}

static const struct of_device_id lab_matches[] = {
    { .compatible = "training,pi-lab" },
    { }
};
MODULE_DEVICE_TABLE(of, lab_matches);

static struct platform_driver lab_driver = {
    .driver = {
        .name = "pi-lab",
        .of_match_table = lab_matches,
    },
    .probe = lab_probe,
};
module_platform_driver(lab_driver);
MODULE_LICENSE("GPL");
