# 测试清单

## 本机静态检查

在安装 Connect IQ SDK 之前，可以先检查这些内容：

- `manifest.xml` 是合法 XML。
- `resources/strings/strings.xml` 是合法 XML。
- `resources/drawables/drawables.xml` 是合法 XML。
- `source/CalmMetricsApp.mc` 存在应用入口类。
- `source/CalmMetricsView.mc` 存在表盘视图类。

## 模拟器测试

安装 SDK 后，用 Garmin Connect IQ 插件选择一个 AMOLED 设备运行。

建议先测：

- Venu 3
- Venu 3S
- Epix
- Forerunner 965

检查项目：

- 时间是否居中且字号合适。
- 日期是否显示在时间下方。
- 步数、电量是否能读取。
- 心率当前为占位 `--`，不应误认为真实数据。
- 黑底是否完整，没有意外色块。

## AMOLED 常亮测试

重点检查：

- 进入低功耗后只显示时间。
- 常亮模式颜色是否明显变暗。
- 常亮模式没有秒针和动画。
- 时间位置每分钟有轻微变化。
- 抬腕后能回到完整表盘。

## 真机测试

真机安装后至少观察一天：

- 白天户外是否能看清。
- 夜间是否刺眼。
- 电量消耗是否明显高于系统表盘。
- 抬腕切换是否顺畅。
- 数据区是否拥挤。

## 发布前检查

如果要提交 Connect IQ Store，需要补齐：

- 应用图标。
- 商店截图。
- 英文描述。
- 隐私说明。
- 支持设备列表。
- 真实设备测试记录。
