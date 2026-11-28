# Debugging Linux

```sh
# show pin muxing table
cat /sys/kernel/debug/pinctrl/*/pinmux-pins
# filter wifi related logs
dmesg | grep -Ei 'brcm|mmc1|sdio|bluetooth|hci|firmware'
# check mmc state
cat /sys/kernel/debug/mmc1/ios
# dump system clocks
cat /sys/kernel/debug/clk/clk_summary
# unbind/rebind a driver
echo 30010000.mmc > /sys/bus/platform/drivers/dwmmc_rockchip/unbind
echo 30010000.mmc > /sys/bus/platform/drivers/dwmmc_rockchip/bind
```
