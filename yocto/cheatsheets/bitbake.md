# bitbake

BB · terminal đã source build

```bash
bitbake-layers show-layers
bitbake-layers show-recipes pi-health
bitbake -c listtasks pi-health
bitbake -e pi-health | grep "^S="
bitbake pi-health
oe-pkgdata-util list-pkg-files pi-health
```

Tra đúng provider, biến S và package trước khi sửa recipe.
