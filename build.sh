make CROSS_COMPILE=aarch64-linux-gnu- O=.output -j$(nproc)
gzip ./.output/u-boot-nodtb.bin --force
cat ./.output/u-boot-nodtb.bin.gz ./.output/dts/upstream/src/arm64/qcom/msm8917-lenovo-tbx304x.dtb > u-boot-nodtb.bin.gz-dtb
mkbootimg --kernel ./u-boot-nodtb.bin.gz-dtb --output boot.img --pagesize 2048 --base 0x80000000 --kernel_offset 0x01000000
