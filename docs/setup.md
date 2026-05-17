# Connect IQ 开发环境

## 需要安装什么

Garmin 表盘不是用 Swift、Kotlin 或 JavaScript 写的，而是用 Garmin 自己的 Connect IQ 平台开发。

需要准备：

- Garmin Connect IQ SDK
- Monkey C 编译器
- Connect IQ Simulator
- Cursor 或 VS Code
- Garmin Connect IQ 插件

## 安装步骤

1. 打开 Garmin Connect IQ SDK 页面：
   https://developer.garmin.com/connect-iq/sdk/

2. 下载并安装最新 SDK。

3. 安装 Cursor 或 VS Code 的 Garmin Connect IQ 插件。

4. 在插件设置里选择 SDK 路径。

5. 打开本项目目录。

6. 选择目标设备，例如：
   - Venu 3
   - Epix Pro
   - Forerunner 965
   - Fenix AMOLED 系列

7. 使用插件命令运行表盘模拟器。

## 命令行检查

安装完成后，终端里应该能找到这些工具：

```sh
monkeyc --version
monkeydo --help
```

当前这台机器还没有把 Connect IQ 命令加入 PATH。如果你已经安装了 SDK，但命令找不到，需要把 SDK 的 `bin` 目录加入 shell 配置。

## 项目文件作用

- `manifest.xml`：声明这是一个 watchface，设置入口类、最低 API 和目标设备。
- `monkey.jungle`：Connect IQ 编译配置。
- `source/CalmMetricsApp.mc`：应用入口，返回表盘视图。
- `source/CalmMetricsView.mc`：真正绘制表盘的地方。
- `resources/strings/strings.xml`：应用名称等文本资源。
- `resources/drawables/drawables.xml`：图标资源占位。

## Garmin 表盘运行逻辑

表盘主要由系统驱动，不是自己写无限循环。

常见流程：

```text
系统加载表盘
  -> AppBase 创建应用
  -> getInitialView 返回 WatchFace 视图
  -> onUpdate 绘制完整表盘
  -> 进入低功耗时 onEnterSleep
  -> 退出低功耗时 onExitSleep
```

AMOLED 设备的重点是：高功耗抬腕时可以显示更多信息，常亮低功耗时要少画、暗画、慢更新。
