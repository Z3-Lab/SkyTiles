<p align="center">
  <img src="docs/assets/skytiles-logo.svg" width="144" alt="SkyTiles logo">
</p>

<h1 align="center">SkyTiles · 司图</h1>

<p align="center">Find your original drone photos from their capture locations on a 3D globe.</p>

<p align="center"><a href="README.md">简体中文</a> · <strong>English</strong></p>

<p align="center"><strong><a href="https://github.com/Z3-Lab/SkyTiles/releases/latest">Download the latest release</a></strong></p>

SkyTiles is a local aerial-photo library. Import the photos from a flight or select an entire folder. SkyTiles reads GPS coordinates, altitude, and capture time from EXIF when available, then places geotagged photos on the globe. Open an original from a point on the map, or select an area and export its photos together.

Use it to revisit drone inspections, architectural heritage surveys, or field documentation. For example, when several flights cover the same stretch of the Great Wall, you can find the capture points near that section, filter by filename, folder, or GPS status, and export the images you need for further work.

![SkyTiles main view, with an aerial-photo library and filters on the left and capture points on a 3D map on the right](docs/assets/screenshots/overview.webp)

## From import to export

1. **Import photos.** Open SkyTiles and choose **Import Photos** in the browser. Select files or a folder containing JPG, JPEG, PNG, or WebP images. SkyTiles skips duplicate content and keeps photos without GPS in the library with a dedicated filter.
2. **Find photos by location.** Zoom to the capture points and hover for a thumbnail. Open a point or a list entry to see the original and its metadata. You can also locate an open photo on the map to find other shots nearby.
3. **Export a map selection.** Drag a selection box on the map and hold **Shift** to add to it. Choose **Export Selection** to copy the original files into a new folder with their subfolders and file contents intact. SkyTiles also writes an export report.

### Inspect an original photo

The preview shows the source path, capture time, coordinates, and altitude when available. Use its location button to return to the corresponding point on the map.

![SkyTiles original-photo preview with an aerial image, its source path, capture time, and coordinates](docs/assets/screenshots/photo-preview.webp)

### Export photos selected on the map

Map selection respects the current search and filters. Selected capture points are highlighted. Choose the destination and new folder name before starting the export.

![SkyTiles batch export dialog showing the selected photo count, destination, and new folder name](docs/assets/screenshots/batch-export.webp)

*Screenshots show the Chinese UI. Public orthophotos of the San Francisco Bay Area provide the demo basemap and photo samples. Capture points are for demonstration. Data available from U.S. Geological Survey, National Geospatial Program. [USGS NAIP Imagery](https://imagery.nationalmap.gov/arcgis/rest/services/USGSNAIPImagery/ImageServer)*

## Download and run

| Platform | Download | Open |
| --- | --- | --- |
| Windows 10/11 · 64-bit | [SkyTiles.exe](https://github.com/Z3-Lab/SkyTiles/releases/latest/download/SkyTiles.exe) | Double-click the EXE |
| macOS · Apple silicon / Intel | [Apple silicon ZIP](https://github.com/Z3-Lab/SkyTiles/releases/latest/download/SkyTiles-macos-arm64.zip) · [Intel ZIP](https://github.com/Z3-Lab/SkyTiles/releases/latest/download/SkyTiles-macos-x86_64.zip) | Unzip and open SkyTiles.app |
| Linux · x86-64 | [Linux archive](https://github.com/Z3-Lab/SkyTiles/releases/latest/download/SkyTiles-linux-x86_64.tar.gz) | Extract and run `./SkyTiles`, or use `./install-desktop.sh` to add the app icon to your menu |

## Local library and map

- **Originals stay in their folders.** SkyTiles stores metadata and file paths in SQLite and creates small WebP thumbnails. Preview and export read the original file at its indexed path. If files move, import their new folder to update the index.
- **An offline globe is included.** The bundled Natural Earth basemap lets you browse capture points offline. Set your own Cesium ion token in Settings to use online satellite imagery and terrain.
- **Older indexes can be migrated.** Use **Import Photos → Legacy JSON Migration** to import an older `public/img-index/index.json` and its source folder into SQLite.

## Source and documentation

The interface uses Vue 3, TypeScript, and CesiumJS. A desktop launcher runs FastAPI locally, with SQLite for the photo library. See the [user and developer guide](docs/GUIDE.en.md) for running from source, platform-specific data paths, backups, and migration.

[Report an issue](https://github.com/Z3-Lab/SkyTiles/issues) · [Apache 2.0](LICENSE)
