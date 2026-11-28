# alpine-custom-setup

This is a Buildroot external tree for installing Alpine Linux on some hardware that I own. There is also some info about getting the most of Alpine by configuring it properly.

Also see: [alpine-home-assistant](https://github.com/kuba2k2/alpine-home-assistant)

## Usage

1. Clone this repository somewhere, in this example `/work/acs`.
2. Install Buildroot. Then, execute the following command in Buildroot's directory:

```bash
make BR2_EXTERNAL=/work/acs <config>
```

The `<config>` can be one of:

- [`exynos4412_samsung_i9300_smdk_defconfig`](board/exynos4412-samsung-i9300/README.md) - Samsung Galaxy S3 (GT-I9300)
- [`meson_s905w_alfawise_s95_defconfig`](board/meson-s905w-alfawise-s95/README.md) - Alfawise S95 Amlogic S905W Set-top box
- [`meson_s912_h96_pro_plus_defconfig`](board/meson-s912-h96-pro-plus/README.md) - H96 Pro+ Amlogic S912 Set-top box
- [`rk2926_tac_70072_defconfig`](board/rk2926-tac-70072/README.md) - Denver TAC-70072 Rockchip RK2926 Tablet
- [`rk3228_h96_mini_h8_defconfig`](board/rk3228-h96-mini-h8/README.md) - H96 Mini H8 Rockchip RK3228A Set-top box
- [`ste_ux500_samsung_golden_defconfig`](board/ste-ux500-samsung-golden/README.md) - Samsung Galaxy S3 mini (GT-I8190N)
- [`sun4i_a10_bc1077_defconfig`](board/sun4i-a10-bc1077/README.md) - BC1077 (MID06N/Inet1/Protab2XXL)
- [`sun8i_h3_bananapi_m2_plus_defconfig`](board/sun8i-h3-bananapi-m2-plus/README.md) - Banana Pi M2+
- [`sun8i_h3_fingbox_v1_defconfig`](board/sun8i-h3-fingbox-v1/README.md) - Fingbox v1

3. Run `make all` to compile all packages. Also, make sure to run `make clean` before configuring a different target.
4. Go to the chosen board's README file to follow the installation guide.

## Configure - post-install

See [`docs/alpine.md`](docs/alpine.md) for various tips for best usability.

## License

```
MIT License

Copyright (c) 2023 Kuba Szczodrzyński

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```

The Linux kernel and U-Boot are licensed under the GPL.
