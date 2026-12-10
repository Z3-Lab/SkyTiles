<p align="center">
  <img src="docs/assets/skytiles-logo.svg" width="144" alt="司图 Logo">
</p>

<h1 align="center">SkyTiles · 司图</h1>

<p align="center">把无人机航片按拍摄位置放上三维地球，从地图找回原图。</p>

<p align="center"><strong>简体中文</strong> · <a href="README.en.md">English</a></p>

<p align="center"><strong><a href="https://github.com/Z3-Lab/SkyTiles/releases/latest">下载最新版本</a></strong></p>

司图是一款本地航测影像管理工具。导入一个航次的照片或整个影像文件夹后，司图读取 EXIF 中的经纬度、拍摄高程和时间，把有坐标的照片标在三维地图上。沿着地图查看拍摄位置，点开原图核对细节，也可以框选某一段范围，把需要的照片一起导出。

它适合回看无人机巡查、文物与建筑测绘、野外调查的原始照片。例如，整理一段长城的多批航片时，可以先在地图上找到同一段墙体附近的拍摄点，再按文件名、目录或 GPS 状态筛选，最后导出用于后续处理的照片。

![司图主界面，左侧显示航片缩略图和筛选条件，右侧在三维地图上标出拍摄位置](docs/assets/screenshots/overview.webp)

## 从导入到导出

1. **导入影像**。启动后在默认浏览器打开司图。点击「导入影像」，可选择照片或整个文件夹。支持 JPG、JPEG、PNG 和 WebP，重复内容会跳过。无 GPS 的照片保留在列表，可单独筛选。
2. **地图找图**。缩放地图查看拍摄点，悬停看缩略图，点击点位或列表中的照片看原图及元数据。也可以从一张照片反向定位到地图，查找周边的拍摄记录。
3. **框选导出**。点击「框选影像」，在地图上拖出范围。按住 Shift 可追加选区。点击「导出所选」，司图把所选原图复制到新的文件夹，保留子目录和原始文件内容，并生成导出报告。

### 查看原图与拍摄信息

原图预览同时显示文件名、拍摄时间、经纬度和高程（有记录时）。点击「地图定位」可回到该照片的拍摄点。

![司图原图预览，显示航片、文件原路径、拍摄时间和经纬度](docs/assets/screenshots/photo-preview.webp)

### 从地图选择照片并批量导出

框选遵循当前的搜索和筛选条件。选中的拍摄点会高亮，导出前可以指定目标目录和新文件夹名称。

![司图批量导出界面，显示地图上框选的照片数量、目标目录和新文件夹名称](docs/assets/screenshots/batch-export.webp)

*截图的底图和照片示例使用旧金山湾区公开正射影像，拍摄位置为演示标注。Data available from U.S. Geological Survey, National Geospatial Program. [USGS NAIP Imagery](https://imagery.nationalmap.gov/arcgis/rest/services/USGSNAIPImagery/ImageServer)*

## 下载与运行

| 系统 | 下载 | 打开方式 |
| --- | --- | --- |
| Windows 10/11 · 64 位 | [SkyTiles.exe](https://github.com/Z3-Lab/SkyTiles/releases/latest/download/SkyTiles.exe) | 双击 EXE |
| macOS · Apple 芯片 / Intel | [Apple 芯片 ZIP](https://github.com/Z3-Lab/SkyTiles/releases/latest/download/SkyTiles-macos-arm64.zip) · [Intel ZIP](https://github.com/Z3-Lab/SkyTiles/releases/latest/download/SkyTiles-macos-x86_64.zip) | 解压后打开 SkyTiles.app |
| Linux · x86-64 | [Linux 压缩包](https://github.com/Z3-Lab/SkyTiles/releases/latest/download/SkyTiles-linux-x86_64.tar.gz) | 解压后运行 `./SkyTiles`，或用 `./install-desktop.sh` 添加应用菜单图标 |

## 本地影像库与地图

- **原图留在原目录**。司图用 SQLite 保存元数据和文件路径，并生成小尺寸 WebP 缩略图。预览和导出按路径读取原图。移动原图后，可重新导入新目录来更新路径。
- **支持离线浏览**。随程序打包的 Natural Earth 基础地球可离线查看点位。需要在线卫星底图和地形时，可在「设置」里配置自己的 Cesium ion Token。
- **支持旧索引迁移**。在「导入影像 → 旧版 JSON 迁移」中，可把旧版 `public/img-index/index.json` 和对应的原图目录迁入 SQLite。

## 源码与文档

界面基于 Vue 3、TypeScript 和 CesiumJS，桌面启动器在本机运行 FastAPI，影像库用 SQLite 保存。源码运行、各平台数据目录、备份和旧版迁移步骤见[使用手册与开发说明](docs/GUIDE.md)。

[反馈问题](https://github.com/Z3-Lab/SkyTiles/issues) · [Apache 2.0](LICENSE)
