# 使用 probe-rs 添加暂未支持的芯片

目前 probe-rs 并不支持 GD32H759 ，所以参照 probe-rs 文档添加 GD32H7xx_Series.yaml 来使 probe-rs 支持 GD32H7 系列。

1. 使用 probe-rs 的官方工具 `target-gen` 对 GD 官方的 CMSIS Packs `GigaDevice.GD32H7xx_DFP.1.4.0.pack` 进行目标描述的生成

```bash
 # target-gen.exe pack <INPUT> <OUTPUT>
 
$ target-gen pack GigaDevice.GD32H7xx_DFP.1.4.0.pack ./targets/
Generated 1 target definition(s):
        ./targets/GD32H7xx_Series.yaml
Finished in 104.0006ms
```

2. 使用 probe-rs 进行下载配置

```bash
# 使用 --chip-description-path 指定路径下的目标描述文件

probe-rs download --chip GD32H759IM  --chip-description-path ./targets/GD32H7xx_Series.yaml ./build/Debug/gd32demo.elf
```

3. 调试配置

使用 vscode 中 `Debugger for probe-rs` 插件进行调试（probe-rs  并不一定要使用 rust 才能使用其 rtt 功能）

```json
{
	"version": "0.2.0",
	"configurations": [
		{
        "type": "probe-rs-debug",
        "request": "launch",
        "name": "probe-rs Test",
        "cwd": "${workspaceRoot}",
        "connectUnderReset": false,
        "chip": "GD32H759IM",
		"chipDescriptionPath": "${workspaceFolder}/targets/GD32H7xx_Series.yaml",
        "flashingConfig": {
            "flashingEnabled": true,
            "verifyBeforeFlashing": true,
            "verifyAfterFlashing": true,
            "haltAfterReset": true,
			"formatOptions": {
            "binaryFormat": "elf"
			}
        },
        "coreConfigs": [
            {
                "coreIndex": 0,
                "programBinary": "${workspaceFolder}/build/Debug/gd32demo.elf",
                "rttEnabled": true,
                "rttChannelFormats": [
                    {
                        "dataFormat": "String",
                        "channelNumber": 0,
                        "showTimestamps": true,
                        
                    }
                ]
                // "svdFile": "${workspaceFolder}/GD32H759IM.svd"
            }
        ]
    }
	]
}
```

