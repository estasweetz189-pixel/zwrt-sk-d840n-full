# ZWRT SK-D840N（仅 luci-app-prism）

创维 SK-D840N（ZX279133 / zxboot-ubi）ImmortalWrt 云编译，上游 `fxfall/ZWRT`，未修改源码。

唯一插件：`luci-app-prism`。不含 `dae`、`mcfast`、`luci-app-zte-iptv`、`zte-iptv-omcproxy`、`zte-iptv-msd`、`luci-app-flowproxy`（构建内有 manifest 反向断言）。

Actions -> `Build ZWRT SK-D840N (prism only)`；成功后产物在 Releases 与 Artifacts。

- `*sysupgrade.bin`：网页升级
- `*initramfs.itb`：TTL/TFTP 内存引导
