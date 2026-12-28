# Magnetar · 星潮

一个用 Odin + wgpu-native + WGSL 编写的交互式 GPU 粒子实验。双星、光环和交织星流共用同一个模拟器。每个物理粒子有独立位置和速度，伴随粒子则在实例化绘制时由母体派生。星核与背景由程序生成。没有使用 Fish Lab 的代码、图形或音频资源。

[运行 Windows x64 版](Magnetar.exe) · [观看 12 秒预览](../02-analysis/Magnetar.mp4) · [阅读技术报告](../02-analysis/FishLab.md)

![双星](../02-analysis/binary.png)

## 建议先做的三个实验

1. **把伴随层拿掉。** 启动后按空格暂停，滚轮放大一束星流。按 D 在 65,536 和 1,048,576 个绘制实例之间来回切换。位置与速度缓冲保持不变。按 S 把母体标成橙色。亮度会按绘制规模自动调整。
2. **保持绘制量，改变物理量。** 按空格继续，用 2 和 3 切换。两档都绘制 1,048,576 个实例。按住鼠标左键扫过中心，再尝试右键。观察扩增实例随母体整体受力，与独立粒子逐个受力的差别。
3. **分辨群游与碰撞。** 在 2 档按 A 关闭或开启群游，按 C 开关细接触。二者关闭时只计算外场与个体运动。用滚轮局部放大能看清差别。想测成本，请使用下方基准程序，窗口会受垂直同步限制。

## 切换档位

| 数字键 | SIM 独立状态 | 每体实例 | DRAW 提交实例 |
|---|---:|---:|---:|
| 1 | 65,536 | 1 | 65,536 |
| 2 默认 | 65,536 | 16 | 1,048,576 |
| 3 | 1,048,576 | 1 | 1,048,576 |
| 4 | 1,048,576 | 4 | 4,194,304 |
| 5 | 69,420 | 20 | 1,388,400 |

5 档借用报告中那条分支的上限做规模对照。演示的物理开销、粒子形状和着色复杂度与游戏有差别。档位切换重建粒子，D 和方括号只改绘制倍率。DRAW 包含母体，也包含被裁剪或相互覆盖的实例。

| 操作 | 效果 |
|---|---|
| Tab | 双星 Binary、光环 Halo、交织 Braid |
| 左键 / 右键按住 | 排斥 / 吸引，叠加旋转扰动 |
| 滚轮 / 中键拖动 / 0 | 围绕光标缩放 / 平移 / 复位视角 |
| D | 降为一倍，再按恢复上次倍率。未记录时尝试 16 倍 |
| [ / ] | 倍率减半或翻倍，最多 64 倍且提交不超过 4,194,304 |
| A / C | 切换群游统计与密度压力 / 细网格接触。默认前者开、后者关 |
| S / H | 高亮有独立状态的母体 / 隐藏或显示读数 |
| 空格 / 英文句点 | 暂停或继续 / 暂停时推进一个物理子步 |
| R / Esc | 换种子重置 / 退出 |

## 构建与测试

本机使用 Odin dev-2026-09-nightly:a2fb372，包含 vendor:wgpu、vendor:glfw、vendor:stb/image 以及对应 Windows 静态库。可执行文件使用原生 WebGPU，测试设备为 RTX 3080 Ti，后端为 Vulkan。只运行演示时无需安装 Odin，也无需游戏文件。手动构建时在本目录执行

```powershell
odin check . -vet
odin build . -o:speed -out:Magnetar.exe
.\Magnetar.exe
```

修改 WGSL 后要重新编译，因为使用了 Odin 的编译期 #load。若用另一版 Odin，需配套该版 wgpu 绑定和库，尤其要留意回调枚举的拼写差异。

| 命令行参数 | 作用 |
|---|---|
| `--bench` | 1600×900 离屏，六组负载，每组五轮。输出毫秒中位数和完整粒子状态检查 |
| `--stress` | 3,600 个固定步，中途施加鼠标力和接触切换。写入当前目录的 minute.png |
| `--capture` | 用同一个种子分别渲染三种场景，各 85 步。写入 binary.png、halo.png 和 braid.png |
| `--window-test` | 创建隐藏窗口，切换预设并改尺寸，成功呈现 24 帧后退出 |
| `--validate FILE ...` | 对传入的完整 WGSL 文件执行模块创建校验，不执行着色器 |
| `--stream` | 将 360 帧 1280×720 原始 RGBA 输出到标准输出，只在二进制管道中使用 |

快照使用固定文件名，复测时请选单独的输出目录。以下命令可在 PowerShell 7.4 及以上且安装了 FFmpeg 的环境中生成预览。演示与性能测试不依赖 FFmpeg。

```powershell
.\Magnetar.exe --stream | ffmpeg -f rawvideo -pix_fmt rgba -video_size 1280x720 -framerate 30 -i pipe:0 -an -c:v libx264 -preset veryfast -crf 17 -pix_fmt yuv420p -movflags +faststart preview.mp4
```

## 源码地图

- [main.odin](main.odin) 选择窗口、导出、检查或基准模式。[gpu.odin](gpu.odin) 封装初始化、资源、绘制和离屏回读。
- [engine.odin](engine.odin) 实现调度、双缓冲与渲染目标管理。[window.odin](window.odin) 处理输入和 60 Hz 时间累积器。[hud.odin](hud.odin) 生成小型点阵读数。
- [field.wgsl](field.wgsl) 给计算与渲染共享世界坐标和编号函数。[simulate.wgsl](simulate.wgsl) 实现 birth、scatter、advance。[light.wgsl](light.wgsl) 实现实例化、发光和 HUD 合成。
- [offline.odin](offline.odin) 实现完整状态检查、离屏对照、图片和视频帧输出。交互循环不读回粒子状态。

两份状态按最大容量预留，总计 32 MiB。统计格、链表、渲染目标还需额外显存。4 档并开启 C 会同时推高绘制和邻域开销，性能不足时可按 1 或 2 降档。该演示主要用于比较对象数量与计算成本，运动由设计的速度场驱动。

