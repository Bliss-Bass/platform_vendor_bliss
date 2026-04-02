# Bliss Bass Watermark

We generate the watermark using the create_watermark.c file:

```
gcc -o create_watermark create_watermark.c
./create_watermark > ../watermark.conf

```

Then on non-user builds, the watermark is copied to system/etc/setup.conf