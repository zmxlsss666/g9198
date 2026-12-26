# SM-G9198 (philippe) — OrangeFox R11.1 (fox_10.0 / Android 10) device tree

适配 `OrangeFox fox_10.0`（Android 10 底包，twrp-10.0 omni 最小清单），用于 GitHub Actions 云编译。
使用**原厂预编译内核 + 原厂 QCDT（`--dt`，boot header v0）**作为过渡内核，后续可替换为新内核。

> 约束：PIT 中 RECOVERY 分区固定为 **32MiB（33,554,432 B）**，且 PIT 带 ECDSA 签名、aboot 有
> `check_pit_integrity` / `SECURE CHECK FAIL : PIT`，不要尝试改分区表。
> 当前预算：`4KiB header + align(kernel) + 802,816(dt) + align(ramdisk) + 16(SEANDROID) ≤ 32MiB`。
> 原厂内核占 24,136,832 B，因此 ramdisk 必须 ≤ 约 8.2MiB，`vendorsetup.sh` 已开启
> `FOX_EXTREME_SIZE_REDUCTION=1`。

## 仓库结构（本目录即 GitHub 仓库根）

```
├── AndroidProducts.mk        # omni_philippe-eng
├── omni_philippe.mk          # PRODUCT_NAME := omni_philippe
├── BoardConfig.mk
├── device.mk                 # TW_EXCLUDE_APEX := true
├── twrp.fstab
├── vendorsetup.sh            # fox_10.0 变量 + 极限裁剪
├── prebuilt/
│   ├── Image                 # 24,136,832 B，原厂 recovery 内核
│   ├── dt.img                # 802,816 B，原厂 QCDT
│   └── mkbootimg.py          # 备用：仅供 fox_12.1 需要 --dt 时使用，fox_10.0 不使用
└── recovery/root/
    └── init.recovery.qcom.rc
```

## 云编译步骤

1. 把本目录内容推到设备树仓库（例如 `zmxlsss666/g9198`）的 `main` 分支。
2. 在 `OrangeFox-Action-Builder` fork 中替换 `.github/workflows/OrangeFox-Compile-patched.yml`
   为同目录下的 `OrangeFox-Compile-patched.yml`。
3. **Actions → OrangeFox fox_10.0 - Build → Run workflow**，全部保持默认值即可：

   | 输入 | 默认值 |
   |---|---|
   | `MANIFEST_BRANCH` | `10.0` |
   | `SYNC_URL` | `https://github.com/momo54181/sync.git` |
   | `DEVICE_TREE` | `https://github.com/zmxlsss666/g9198` |
   | `DEVICE_TREE_BRANCH` | `main` |
   | `DEVICE_PATH` | `device/samsung/philippe` |
   | `DEVICE_NAME` | `philippe` |
   | `MAKEFILE_NAME` | `omni_philippe` |
   | `BUILD_TARGET` | `recovery` |
   | `USE_CCACHE` | `true` |

4. 产物在 Release / 日志中：
   - `OrangeFox-Unofficial-philippe.img` / `recovery.img`
   - `OrangeFox-Unofficial-philippe.img.tar`（Odin，内含 `recovery.img`）
   - `OrangeFox-Unofficial-philippe.zip`（Recovery 安装包，内含 `recovery.img`）

## 已核实的硬件数据

| 项 | 值 | 来源 |
|---|---|---|
| kernel_addr / ramdisk / tags | 0x8000 / 0x2200000 / 0x2000000 | 原厂 recovery.img 头 |
| pagesize / dt_size | 4096 / 802816 | 同上 |
| board | `SYSMAGIC000` | 同上 |
| cmdline | `console=null androidboot.hardware=qcom ... androidboot.bootdevice=f9824900.sdhci` | 同上 |
| 亮度 | `/sys/class/leds/lcd-backlight/brightness` | 原厂 init.rc:610 |
| 触摸 | i2c-2 0x20（`sec_tsp`），`/dev/input/event*` | 原厂 init.target.rc:85-94 |
| USB | 3.10 `android_usb`；adb 走 functionfs | 原厂 recovery init.rc / init.qcom.usb.rc |
| recovery 分区 | 32MiB（`0x10000 × 512`） | `PHILIPPELTE_CHN_CMCC.pit` |
