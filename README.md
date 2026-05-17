# Garmin AMOLED Watch Face

这是一个面向 Garmin AMOLED 手表的 Connect IQ 表盘学习项目。目标不是一上来做复杂功能，而是先完成一只结构清楚、能继续扩展的最小表盘。

## 表盘定位

名称：Calm Metrics

目标用户：日常运动、关注健康数据、喜欢干净暗色 AMOLED 表盘的人。

核心原则：

- 时间永远最大、最清楚。
- 健康和运动数据只放最常用的三项：步数、心率、电量。
- AMOLED 默认使用黑底，减少发光面积。
- 常亮模式只显示小时和分钟，降低亮度，避免固定大面积高亮。

## 项目结构

```text
.
├── manifest.xml
├── monkey.jungle
├── source/
│   ├── CalmMetricsApp.mc
│   └── CalmMetricsView.mc
├── resources/
│   ├── strings/strings.xml
│   └── drawables/drawables.xml
└── docs/
    ├── design.md
    ├── setup.md
    └── testing.md
```

## 下一步

1. 按 `docs/setup.md` 安装 Garmin Connect IQ SDK。
2. 在 Cursor 或 VS Code 中打开本目录。
3. 选择一个 AMOLED 设备运行模拟器，例如 Venu、Epix 或 Forerunner 965。
4. 先验证时间、日期、电量、步数显示，再逐步调整视觉设计。
