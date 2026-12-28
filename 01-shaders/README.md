# 01 · Fish Lab 的 GPU 代码

本目录是对本机安装副本的研究导出。原作文件和展开版都含有游戏代码，请保留在本地研究环境。独立的 [Magnetar 演示](../03-magnetar/) 不依赖这里的文件。

## 建议从这四个位置开始

| 想弄清的问题 | 直接打开 | 观察点 |
|---|---|---|
| 一次物理子步做什么 | [physics.wgsl 5735–5763](original/physics.wgsl#L5735) | 64 线程，按 mode 选择一个阶段。顺序另见 CPU 调度 |
| 鱼如何找到邻居 | [physics.wgsl 1019–1031](original/physics.wgsl#L1019) | 同一条鱼同时写入链表和统计网格 |
| 鱼为何成群移动 | [physics.wgsl 2035–2150](original/physics.wgsl#L2035) | 局部均值、巡航、归巢、游离后回群 |
| 物理体如何变成百万条鱼 | [fish.wgsl 1860–2057](original/fish.wgsl#L1860) | 对实例编号取模和整除，生成伴游鱼 |

## 文件的来源与用途

- [original](original/) 内有八个按字节复制的文件。物理模块依赖 [shared](original/shared.wgsl)、[ship](original/ship.wgsl)、[whale](original/whale.wgsl)。绘制模块依赖 shared 和 [fish_skin](original/fish_skin.wgsl)。[pattern_bake](original/pattern_bake.wgsl) 依赖 shared 与 [fish_patterns](original/fish_patterns.wgsl)。
- [expanded](expanded/) 内的 [physics](expanded/physics.wgsl)、[fish](expanded/fish.wgsl)、[pattern_bake](expanded/pattern_bake.wgsl) 已展开 include 和结构体，便于送入 WGSL 前端。它们是分析生成物，行号不同。主文档的行号均指 original。
- [types.wgsl](expanded/types.wgsl) 是结构体索引。它们已内嵌进需要的展开模块，无需再拼接。字段顺序来自随附 ELF 的 Odin 类型相等函数符号，向量和数组映射来自类型尺寸与着色器用法，偏移是按对齐规则计算的。鱼体模块另注入了调色板中实际引用的四项 RGB。
- [manifest.json](manifest.json) 记录源文件的长度、SHA-256、Odin 类型签名与两种平台数值对照。没有导出游戏可执行程序、存档或音画素材。

## 如何复核

从工作区根目录运行下列 PowerShell 命令。第一条会重建本目录的导出文件，读取路径默认指向用户给出的 Steam 目录，也可将另一个相同版本的目录作为第一个参数传入。提取器为当前构建编写，依赖 ELF 布局和 PE 常量位置，更新游戏后应先保留这份快照并重查地址。

```powershell
python .\01-shaders\export.py
.\03-magnetar\Magnetar.exe --validate .\01-shaders\expanded\physics.wgsl .\01-shaders\expanded\fish.wgsl .\01-shaders\expanded\pattern_bake.wgsl
```

三份展开模块均已在本机通过 wgpu-native 的着色器模块创建校验。该验证只覆盖 WGSL 解析及模块语义。要执行原作还需要对应的设备限制、管线、纹理、绑定组、常量、缓冲区和主机调度。尤其是物理模块声明了十个 storage 绑定。验证未执行游戏着色器。

详见 [技术报告](../02-analysis/FishLab.md) 和 [主程序证据摘录](../02-analysis/cpu.txt)。

