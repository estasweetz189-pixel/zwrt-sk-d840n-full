# ZWRT SK-D840N full (5 plugins)

创维 SK-D840N（ZX279133 / zxboot-ubi）ImmortalWrt 云编译，上游 `fxfall/ZWRT`，未修改源码。

插件集合与 SG350H full 保持一致：`luci-app-zte-iptv`(+`zte-iptv-omcproxy`/`zte-iptv-msd`)、`luci-app-prism`、`luci-app-flowproxy`、`mcfast`（不含 dae）。

Actions -> `Build ZWRT SK-D840N full (5 plugins)` -> Run workflow；成功后产物在 Releases 与 Artifacts。

- `*sysupgrade.bin`：网页升级
- `*initramfs.itb`：TTL/TFTP 内存引导