[CmdletBinding()]
param([switch]$VerifyOnly,[string]$TestRoot,[string]$Cache,[switch]$NoDesktop,[switch]$SourceOnly)
$ErrorActionPreference='Stop'
if($env:PROCESSOR_ARCHITECTURE -ne 'AMD64' -or ![Environment]::Is64BitProcess){throw '需要 Windows x64 和 64 位 PowerShell'}
$assets=@'
{
  "apps": [
    {
      "name": "GeekDesk",
      "parts": [
        {
          "file": "GeekDesk.zip.part000",
          "hash": "417e81d3b6c2a61ef7b6750b5d53d32de781dc00e4cd9676ff8af457b802075e"
        },
        {
          "file": "GeekDesk.zip.part001",
          "hash": "c2103270ee9a2fce860c4b432aec712356762e76491513472e2855ef23ac0d16"
        },
        {
          "file": "GeekDesk.zip.part002",
          "hash": "93cffdfd0a7474495f6a1836748355b1eb2014dd29a073e740de97ae4e78ef48"
        }
      ],
      "file": "GeekDesk.zip",
      "hash": "8e6e18269ddf53fb3c9f5a60d6bd3400c1cd925da10c2322d37d4d7cc074f876"
    },
    {
      "name": "MemoryBall",
      "parts": [],
      "file": "MemoryBall.zip",
      "hash": "2091febd3b7d1b2feee82d05b1352c96677315f9e2e3b45326e90bc5bdc645b5"
    },
    {
      "name": "SayIt",
      "parts": [
        {
          "file": "SayIt.zip.part000",
          "hash": "40375d5f2314af2d445fd58d1d00bfe7c28098b712447d1f70677abf6a621dd0"
        },
        {
          "file": "SayIt.zip.part001",
          "hash": "47d91f807537782d28d2945fd4dfc8649d08516275f8bad74e0a04bbcb3eeb7f"
        },
        {
          "file": "SayIt.zip.part002",
          "hash": "e1410501cab013b06138c1d5a0ada71d1742813a60e1b8c54980256d5cd0c17c"
        },
        {
          "file": "SayIt.zip.part003",
          "hash": "84afa062652e0588a33d4212ff451fa5cd72a8e4cdcf88ab7be447a9ea4d20db"
        },
        {
          "file": "SayIt.zip.part004",
          "hash": "756f49e54816ebda0a29a499527e37f23b436a88861fcc57be235fe6acd6fbac"
        },
        {
          "file": "SayIt.zip.part005",
          "hash": "4d1fab1e04dbf15d2585fdff58b59f8f7c87c6f1e7fddeca2b04d66d1a11e728"
        },
        {
          "file": "SayIt.zip.part006",
          "hash": "f6ff28431da0066cbb8a38eef3b0f0f0f8fa277360a70f1827776142e7add55f"
        },
        {
          "file": "SayIt.zip.part007",
          "hash": "38fb3e1aa21ee136177ed85241d74c2e1373f54ad84719bc4f9e55ede9c8d52a"
        },
        {
          "file": "SayIt.zip.part008",
          "hash": "ca3108fc7bfcdd28d326ceeeafa32bf8339b122ba5608918b2eb7adb742e73f7"
        },
        {
          "file": "SayIt.zip.part009",
          "hash": "9359e0ee3e9e1984d77e00292d618310d2e0ed8eb537d3ff1b000da2cf5347d7"
        },
        {
          "file": "SayIt.zip.part010",
          "hash": "0551e369196a24f77bed6996a87b9414b6baa98eb39c17e192ae7cb9dcbf3ab6"
        },
        {
          "file": "SayIt.zip.part011",
          "hash": "fe5690f5f8475292e3e29b0ffdcbe2044b4e9f2f9f9ecf2bdb8be3f77afb40bc"
        },
        {
          "file": "SayIt.zip.part012",
          "hash": "9b0e57d8c4442c4aceb5143e489ced81032fd893786b5fc56a6d5b3bd14fd5c6"
        },
        {
          "file": "SayIt.zip.part013",
          "hash": "3f329bdb0261dbe8db13637f318ba52d87e32b22e10b92cf9306b791900ad469"
        },
        {
          "file": "SayIt.zip.part014",
          "hash": "acc9d1a5eceb9e5de7369fcd501c6c8b4eb7d35bb937db8ffc218a190b4774ac"
        },
        {
          "file": "SayIt.zip.part015",
          "hash": "34348314b1659da7b2b4ea29c3566acfb97a3a4b93c5ddf8f56041c9b8b43b87"
        },
        {
          "file": "SayIt.zip.part016",
          "hash": "c5c6fa87800aea120f08c6bd80b7afe0eddb357bc08dddcabc75832174283ad0"
        },
        {
          "file": "SayIt.zip.part017",
          "hash": "a0be945c9bf4c4e74e0d117a3a5bb51072c6d34ada48de6059c8e1abb64f7a09"
        },
        {
          "file": "SayIt.zip.part018",
          "hash": "807984f60de48ecf02870c048c5210991e3559ea904028dc1f6f696616b1093f"
        },
        {
          "file": "SayIt.zip.part019",
          "hash": "277eea4b14aa19bca7f5a455fb394b56e47059f95af2faa7c44659862348afc3"
        },
        {
          "file": "SayIt.zip.part020",
          "hash": "fd04be2bc259e4fbd7e23fdf56955123ff217e6a396503ee359e4d92f3e60472"
        },
        {
          "file": "SayIt.zip.part021",
          "hash": "84ea1017744fe7d3591e083928492d010e0b0a55e6fcb76c63cd24a25381f4c6"
        },
        {
          "file": "SayIt.zip.part022",
          "hash": "eac7e9915ce8e248d68e44039f13d076540149a70cdf03bbc129ae37ff78105d"
        },
        {
          "file": "SayIt.zip.part023",
          "hash": "f5f6ba33d3df992779bc2e221a8def639d2e3c67ea848365f5d433b49f9fb025"
        },
        {
          "file": "SayIt.zip.part024",
          "hash": "812bf7eb7ab5c29b01e23b67665cad6e3cf5e4f1703a3d6a35c92f2dbddcf4cd"
        },
        {
          "file": "SayIt.zip.part025",
          "hash": "840b374fd07ff2e823b7508785cda0e01f309ef5f3d94732ebef5eca06cc360b"
        },
        {
          "file": "SayIt.zip.part026",
          "hash": "ab9473f30d7946b14caedc6c7ebf70a679c72aa490b308e137b3b5f64cd63136"
        },
        {
          "file": "SayIt.zip.part027",
          "hash": "8b2b60d7f49beb743b2736f17be14ab6c2fe588e6dac1176c8a3775006baa46f"
        },
        {
          "file": "SayIt.zip.part028",
          "hash": "97e44c907cb3150514a872e255aef3a75323a808713459c62b1433073e5a0a7d"
        },
        {
          "file": "SayIt.zip.part029",
          "hash": "6098abf132c9e43df223751d11dd788d34f137b69dbbd1d6c221edb718e49bf0"
        },
        {
          "file": "SayIt.zip.part030",
          "hash": "bce3fcbfd98a8dbde809e3772c9939ae19ae4c9ba825d26f6a47cf399a27a2eb"
        },
        {
          "file": "SayIt.zip.part031",
          "hash": "110a3554b9a355f59473999f4f40eea8296032cb7d28d95e212bb618046517d3"
        },
        {
          "file": "SayIt.zip.part032",
          "hash": "a6f90fd8f33d0678c7fe258595d235ba5c5d927ad4522c5a7bf3b96833a8d86c"
        },
        {
          "file": "SayIt.zip.part033",
          "hash": "e7bd96f1771b9b10f840571fce0867aa9545a1b6377dfb25d78ea7935c94de0c"
        },
        {
          "file": "SayIt.zip.part034",
          "hash": "58c1cc690a49780ead3e7343c45b21f2035b72fe69d7dfde14c1f49607afbe2e"
        },
        {
          "file": "SayIt.zip.part035",
          "hash": "eb53d6c8842fc9aa815034b426fc6f3ca87af6dd21d13081bbb63ffbe97758d8"
        },
        {
          "file": "SayIt.zip.part036",
          "hash": "f39e4eb6ab40dbcf551f14d8b4c3c0d7757d42976f7127bb958713b2041adf56"
        },
        {
          "file": "SayIt.zip.part037",
          "hash": "a627dda773a50c816248752a58817a238a4b83f47eaf7c2f4abc6e0b56e77c10"
        }
      ],
      "file": "SayIt.zip",
      "hash": "b4784ded4afda3ae13eb094ef76e3e98022d543870aac3ca9dfae0d167cc0a76"
    },
    {
      "name": "WindowView",
      "parts": [],
      "file": "WindowView.zip",
      "hash": "570b308c1ff33b88b16580503d10d410e0de70392c4d90505b05e2777452ded2"
    }
  ],
  "deps": [
    {
      "file": "python.zip",
      "url": "https://www.python.org/ftp/python/3.12.10/python-3.12.10-embed-amd64.zip",
      "hash": "4acbed6dd1c744b0376e3b1cf57ce906f9dc9e95e68824584c8099a63025a3c3",
      "type": "runtime"
    },
    {
      "file": "comtypes-1.4.10-py3-none-any.whl",
      "url": "https://files.pythonhosted.org/packages/4c/44/72009bb0a0d8286f6408c9cb70552350e21e9c280bfa1ef30784b30dfc0f/comtypes-1.4.10-py3-none-any.whl",
      "hash": "e078555721ee7ab40648a3363697d420b845b323e5944b55846e96aff97d2534",
      "type": "runtime"
    },
    {
      "file": "psutil-7.0.0-cp37-abi3-win_amd64.whl",
      "url": "https://files.pythonhosted.org/packages/50/1b/6921afe68c74868b4c9fa424dad3be35b095e16687989ebbb50ce4fceb7c/psutil-7.0.0-cp37-abi3-win_amd64.whl",
      "hash": "4cf3d4eb1aa9b348dec30105c55cd9b7d4629285735a102beb4441e38db90553",
      "type": "runtime"
    },
    {
      "file": "pycaw-20240210-py3-none-any.whl",
      "url": "https://files.pythonhosted.org/packages/c2/e2/89e3e096d8926f19cbcf2991ae86d19e6705ea75ad0212862461cb4b83d8/pycaw-20240210-py3-none-any.whl",
      "hash": "fbbe0ee67a7d32714240e26913266a386ae4375778c417a7e8ad6076eca62f1e",
      "type": "runtime"
    },
    {
      "file": "PySide6_Essentials-6.8.3-cp39-abi3-win_amd64.whl",
      "url": "https://files.pythonhosted.org/packages/8e/0f/5d8c6da7586e57ee032643e0c0e62335ef1a1add1a980160ddd1654f1d8d/PySide6_Essentials-6.8.3-cp39-abi3-win_amd64.whl",
      "hash": "3c0fae5550aff69f2166f46476c36e0ef56ce73d84829eac4559770b0c034b07",
      "type": "runtime"
    },
    {
      "file": "shiboken6-6.8.3-cp39-abi3-win_amd64.whl",
      "url": "https://files.pythonhosted.org/packages/aa/29/e77f3fba5337f2d98f977eece0fd24cda6cf7d83be2699514d2ca1d34f6c/shiboken6-6.8.3-cp39-abi3-win_amd64.whl",
      "hash": "bca3a94513ce9242f7d4bbdca902072a1631888e0aa3a8711a52cc5dbe93588f",
      "type": "runtime"
    },
    {
      "file": "encoder.int8.onnx",
      "url": "https://modelscope.cn/models/henjicc/sayit-models/resolve/master/official.sherpa-paraformer-online/encoder.int8.onnx",
      "hash": "81a70226a8934e6ed92aa1d4fc486b428b5398e2f2619ed4897b7294cab90e9a",
      "type": "model"
    },
    {
      "file": "decoder.int8.onnx",
      "url": "https://modelscope.cn/models/henjicc/sayit-models/resolve/master/official.sherpa-paraformer-online/decoder.int8.onnx",
      "hash": "f3cca9f77bb9d93c8fcbfb63ae617b6b1ee96818df3aa3b151c40658fe38594f",
      "type": "model"
    },
    {
      "file": "tokens.txt",
      "url": "https://modelscope.cn/models/henjicc/sayit-models/resolve/master/official.sherpa-paraformer-online/tokens.txt",
      "hash": "59aba8873a2ed1e122c25fee421e25f283b63290efbde85c1f01a853d83cb6e6",
      "type": "model"
    }
  ],
  "source": {
    "name": "SayIt-Source",
    "parts": [
      {
        "file": "SayIt-Source.zip.part000",
        "hash": "230d417c992a4a7c5ed129970fb27e8010df0a7b448a70dd7d9a5327afa3b497"
      },
      {
        "file": "SayIt-Source.zip.part001",
        "hash": "9a66f30ce3fe83437f6036b1db025b64e11049d0d51f01b929da2b0586d6e847"
      },
      {
        "file": "SayIt-Source.zip.part002",
        "hash": "ec26b0b9cf3d33d1ff89421dba3fb633c3b94fea045daed53534cc1555b21683"
      },
      {
        "file": "SayIt-Source.zip.part003",
        "hash": "fbf9f73cee23deb81a97ac822e40e1fd9f463e9bc67e83810a2ccd7afa74976d"
      },
      {
        "file": "SayIt-Source.zip.part004",
        "hash": "1b2cc875be28d5ad108fb7fea7e954f6eaeeb7f0c2ccad6f31cb3e6376070839"
      },
      {
        "file": "SayIt-Source.zip.part005",
        "hash": "ddb6b2a265607b3ba6bada5ac8e892f45438eda4ec764e952d4093cc17f2c6ca"
      },
      {
        "file": "SayIt-Source.zip.part006",
        "hash": "1ad0ee48dc5105928ec7bb8a24185e67bedd545db47c9f4153eaa878b6c74216"
      },
      {
        "file": "SayIt-Source.zip.part007",
        "hash": "84823052cae00426a2a5b476b7b0c2ee77d0eefbcece94c9d647d71963f53da1"
      },
      {
        "file": "SayIt-Source.zip.part008",
        "hash": "9cd268f3ee12f21dc5aa42ca0e1032528df613a0d0a663e0bebff8f9df27030f"
      },
      {
        "file": "SayIt-Source.zip.part009",
        "hash": "2c625471621da8e72f29eee25e26470ad4071b339834eaf0e8b4331db1e96e97"
      },
      {
        "file": "SayIt-Source.zip.part010",
        "hash": "532bb2444f67d2ef4ac245c6b833d2b47ce51f032cf0a2b3e1c9bb57e6ca5ac4"
      },
      {
        "file": "SayIt-Source.zip.part011",
        "hash": "3e1125f366e2dc14206d5ea7f583822a5ae8c7dcc8e702a4bd4d7ebc74a1d433"
      },
      {
        "file": "SayIt-Source.zip.part012",
        "hash": "ebc01f6c7b5855b888ef5096ed247098088b6ff384433a2c0b1ee40487c43b0d"
      },
      {
        "file": "SayIt-Source.zip.part013",
        "hash": "5a7a7e502625e1a75634edf7cd9c5f3556751b2388a05dd90c243d6ed38353df"
      },
      {
        "file": "SayIt-Source.zip.part014",
        "hash": "87dffbbcf9c8a49eb85add0542b8b2d8de254105491b29eabeac7b9417cd6c1f"
      },
      {
        "file": "SayIt-Source.zip.part015",
        "hash": "51abc833b73800a69a670e8d84af22d4291e3619fbe7d7876ac31314657f47fb"
      },
      {
        "file": "SayIt-Source.zip.part016",
        "hash": "12137411865cc656a0385a9280e2b343ee87a16e992f626655866ea01e2e6a50"
      },
      {
        "file": "SayIt-Source.zip.part017",
        "hash": "5027d5548edf7849e7e8ef0504687880966a9e53fe2530386577597a865ee0ae"
      },
      {
        "file": "SayIt-Source.zip.part018",
        "hash": "70b6a6ad322145886b97cb661ff1dccd56c89e797e349830b09cc2c681e4c4b6"
      },
      {
        "file": "SayIt-Source.zip.part019",
        "hash": "a3e637700d7d4cb14469e25ad02294392ee0dca8151ea80ec6276a4bb41395b9"
      },
      {
        "file": "SayIt-Source.zip.part020",
        "hash": "201c896876d2fdab737e148780a74f903863a974246abba99aa0ac57552e06fa"
      },
      {
        "file": "SayIt-Source.zip.part021",
        "hash": "273e09537f627847b47a1f0c5c404007e7f6b2b542891439463ed9bf8db2058b"
      },
      {
        "file": "SayIt-Source.zip.part022",
        "hash": "8f2d795355821e1f8bc067b215651ec7e16217f2dabc698528551130c4111bc2"
      },
      {
        "file": "SayIt-Source.zip.part023",
        "hash": "0409056e309adfe75f7474a4bb1c3215b5b951bb0191040522f921af5f333132"
      },
      {
        "file": "SayIt-Source.zip.part024",
        "hash": "d20a5c2ea8ba17d8f1cd73c46cbf1f4f736d2a66ad2a7d39192f0ad36db9b784"
      },
      {
        "file": "SayIt-Source.zip.part025",
        "hash": "be0dccbf3c2ebfa64601f77f1fb15aaa652dbfe27b634a5a4e1f60c4360de7c0"
      }
    ],
    "file": "SayIt-Source.zip",
    "hash": "e4b76ecae1f4fdb6f4755d3919f1d75a53aaf2d920208e39acdca23eca86325c"
  }
}
'@ | ConvertFrom-Json
$release='https://github.com/summerElio/Flora-Desktop-Kit/releases/download/v1.0.0'
$local=$env:LOCALAPPDATA
$menu=[Environment]::GetFolderPath('Programs')
$desk=[Environment]::GetFolderPath('DesktopDirectory')
if($TestRoot){
 $base=[IO.Path]::GetFullPath($TestRoot)
 $local="$base\Local";$menu="$base\Menu";$desk="$base\Desktop"
}
$root="$local\Programs\FloraDesktopKit"
$data="$local\com.henjicc.sayit"
$folder="$menu\Flora 桌面四件套"
$links=[ordered]@{'窗口一览'='WindowView\GroupedTaskView.exe';'内存悬浮球'='MemoryBall\MemoryBall.exe';'说吧 · 离线语音'='SayIt\VoiceLauncher.exe';'GeekDesk 分级启动'='GeekDesk\GeekDesk.exe'}
$plugin='official.sherpa-paraformer-online'
$fx="$env:windir\Microsoft.NET\Framework64\v4.0.30319\csc.exe"
$curl="$env:windir\System32\curl.exe"
$enc=New-Object Text.UTF8Encoding($false)
$shell=New-Object -ComObject WScript.Shell
function Ensure-Directory($p){[void][IO.Directory]::CreateDirectory($p)}
function Confirm-File($p,$hash){
 if(![IO.File]::Exists($p) -or (Get-FileHash -LiteralPath $p -Algorithm SHA256).Hash -ne $hash){throw "校验失败 $p"}
}
function Test-DesktopKit {
 $index=Get-Content "$root\installed.json" -Raw -Encoding UTF8|ConvertFrom-Json
 if($index.version -ne '1.0.0'){throw '现有版本不同，保留已有安装'}
 foreach($e in $index.files){Confirm-File "$root\$($e.path)" $e.hash}
 foreach($key in $links.Keys){
  $lnk="$folder\$key.lnk"
  if(![IO.File]::Exists($lnk) -or $shell.CreateShortcut($lnk).TargetPath -ne "$root\$($links[$key])"){throw "开始菜单入口异常 $key"}
 }
 if(![IO.File]::Exists("$root\GeekDesk\Data")){throw 'GeekDesk 缺少配置'}
 if($index.fresh){
  foreach($e in $assets.deps){if($e.type -eq 'model'){Confirm-File "$data\models\$plugin\$($e.file)" $e.hash}}
  foreach($p in 'say-it-state.json',"plugins\$plugin\manifest.json","plugins\$plugin\sayit-package.json"){
   if(![IO.File]::Exists("$data\$p")){throw "语音组件缺失 $p"}
  }
 }else{Write-Warning '保留了已有说吧数据，未覆盖模型和快捷键。'}
 Write-Host "验证通过。4 个入口，$($index.files.Count) 个程序文件。$root"
}
if(!$SourceOnly){
if($VerifyOnly -or [IO.File]::Exists("$root\installed.json")){Test-DesktopKit;return}
if((Test-Path -LiteralPath $root) -or (Test-Path -LiteralPath $folder)){throw '目标目录已存在，未覆盖。'}
if(!(Test-Path $fx) -or !(Test-Path $curl)){throw '需要 Windows 自带的 .NET Framework 和 curl.exe'}
if(!$TestRoot){
 if([int](Get-ItemProperty 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion').CurrentBuildNumber -lt 19041){throw '需要 Windows 10 2004 或以上版本'}
 if(!(Test-Path "$env:windir\System32\vcruntime140_1.dll") -or !(Test-Path "$env:windir\System32\msvcp140.dll")){throw '缺少微软 VC++ x64 运行库。参见 README。'}
 $wv=@("$env:ProgramFiles\Microsoft\EdgeWebView\Application\*\msedgewebview2.exe",([Environment]::GetFolderPath('ProgramFilesX86')+'\Microsoft\EdgeWebView\Application\*\msedgewebview2.exe'),"$local\Microsoft\EdgeWebView\Application\*\msedgewebview2.exe")
 if(!($wv|Where-Object {Test-Path $_})){throw '需要 Microsoft Edge WebView2 Runtime。参见 README。'}
}
}
$fresh=!(Test-Path -LiteralPath $data)
if(!$Cache){$Cache="$local\FloraDesktopKit\cache\1.0.0"}
Ensure-Directory $Cache
$Cache=[IO.Path]::GetFullPath($Cache)
function Receive-File($url,$file,$hash){
 $target="$Cache\$file"
 if([IO.File]::Exists($target) -and (Get-FileHash -LiteralPath $target).Hash -eq $hash){return}
 $tmp=$target+'.'+[Guid]::NewGuid().ToString('N')+'.tmp'
 try{
  for($tryNumber=1;$tryNumber -le 5;$tryNumber++){
   & $curl --fail --location --silent --show-error --proto '=https' --proto-redir '=https' --connect-timeout 25 --max-time 900 --output $tmp $url
   if(!$LASTEXITCODE){break}
   if($tryNumber -eq 5){throw "下载失败 $file。重新运行将复用已验证的文件。"}
   Start-Sleep -Seconds $tryNumber
  }
  Confirm-File $tmp $hash
  [IO.File]::Copy($tmp,$target,$true)
 }finally{if([IO.File]::Exists($tmp)){[IO.File]::Delete($tmp)}}
}
function Receive-Package($e){
 $target="$Cache\$($e.file)"
 if([IO.File]::Exists($target) -and (Get-FileHash -LiteralPath $target).Hash -eq $e.hash){return}
 if(!$e.parts.Count){Receive-File "$release/$($e.file)" $e.file $e.hash;return}
 $tmp=$target+'.'+[Guid]::NewGuid().ToString('N')+'.tmp'
 try{
  $outFile=[IO.File]::OpenWrite($tmp)
  try{
   foreach($part in $e.parts){
    Receive-File "$release/$($part.file)" $part.file $part.hash
    $piece=[IO.File]::OpenRead("$Cache\$($part.file)")
    try{$piece.CopyTo($outFile)}finally{$piece.Dispose()}
   }
  }finally{$outFile.Dispose()}
  Confirm-File $tmp $e.hash
  [IO.File]::Copy($tmp,$target,$true)
 }finally{if([IO.File]::Exists($tmp)){[IO.File]::Delete($tmp)}}
}
if($SourceOnly){Receive-Package $assets.source;Write-Host "已还原并校验 $Cache\SayIt-Source.zip";return}
Add-Type -AssemblyName System.IO.Compression.FileSystem
foreach($e in $assets.apps){Write-Host "下载及校验 $($e.file)";Receive-Package $e}
foreach($e in $assets.deps){if($fresh -or $e.type -ne 'model'){Write-Host "下载及校验 $($e.file)";Receive-File $e.url $e.file $e.hash}}
$stage=$root+'.stage-'+[Guid]::NewGuid().ToString('N')
Ensure-Directory $stage
foreach($e in $assets.apps){
 $archive="$Cache\$($e.file)"
 Confirm-File $archive $e.hash
 [IO.Compression.ZipFile]::ExtractToDirectory($archive,"$stage\$($e.name)")
}
$rt="$stage\SayIt\Python"
Ensure-Directory $rt
foreach($e in $assets.deps){
 if(!$fresh -and $e.type -eq 'model'){continue}
 $src="$Cache\$($e.file)"
 Confirm-File $src $e.hash
 if($e.type -eq 'model'){
  Ensure-Directory "$stage\SayIt\Seed\models\$plugin"
  [IO.File]::Copy($src,"$stage\SayIt\Seed\models\$plugin\$($e.file)")
 }elseif($e.file -like 'PySide6*'){
  $zip=[IO.Compression.ZipFile]::OpenRead($src)
  try{
   foreach($member in $zip.Entries){
    if(!$member.Name -or $member.FullName -match '^PySide6/(qml|include|typesystems|metatypes|translations|glue|support/signature/lib/tooling)/'){continue}
    $dest=[IO.Path]::GetFullPath((Join-Path $rt $member.FullName))
    if(!$dest.StartsWith($rt+'\',[StringComparison]::OrdinalIgnoreCase)){throw '无效文件路径'}
    Ensure-Directory ([IO.Path]::GetDirectoryName($dest))
    [IO.Compression.ZipFileExtensions]::ExtractToFile($member,$dest)
   }
  }finally{$zip.Dispose()}
 }else{[IO.Compression.ZipFile]::ExtractToDirectory($src,$rt)}
}
if($fresh){
 $config="$stage\SayIt\Seed\say-it-state.json"
 $seed=Get-Content -LiteralPath $config -Encoding UTF8 -Raw|ConvertFrom-Json
 $seed.app_settings|Add-Member -NotePropertyName updaterPrefs -NotePropertyValue @{autoCheck=$false}
 [IO.File]::WriteAllText($config,($seed|ConvertTo-Json -Depth 12),$enc)
}
[IO.File]::WriteAllLines("$rt\python312._pth",[string[]]@('python312.zip','.','..\Orb','import site'),$enc)
$cs=@'
using System;
using System.Diagnostics;
using System.IO;
using System.Windows.Forms;
class VoiceLauncher {
 [STAThread] static int Main(){
  string d=AppDomain.CurrentDomain.BaseDirectory;
  try{
   Process.Start(new ProcessStartInfo(Path.Combine(d,"SayIt.exe")){WorkingDirectory=d,UseShellExecute=false});
   Process.Start(new ProcessStartInfo(Path.Combine(d,@"Python\pythonw.exe"),@"Orb\sayit_orb.pyw"){WorkingDirectory=d,UseShellExecute=false});
   return 0;
  }catch(Exception ex){ MessageBox.Show(ex.Message,"Say It");return 1; }
 }
}
'@
[IO.File]::WriteAllText("$stage\SayIt\VoiceLauncher.cs",$cs,$enc)
& $fx /nologo /target:winexe /optimize+ /r:System.Windows.Forms.dll "/out:$stage\SayIt\VoiceLauncher.exe" "$stage\SayIt\VoiceLauncher.cs"
if($LASTEXITCODE){throw '语音启动器生成失败'}
& "$rt\python.exe" -B -c "import orb_app,orb_panel,orb_meter,orb_focus,orb_sayit_store,sqlite3,psutil;from pycaw.pycaw import AudioUtilities,IAudioMeterInformation;print('Orb imports OK')"
if($LASTEXITCODE){throw '语音浮窗组件未通过自检'}
$test=Start-Process -FilePath "$stage\MemoryBall\MemoryBall.exe" -ArgumentList '--selftest' -WindowStyle Hidden -Wait -PassThru
if($test.ExitCode -ne 0){throw '内存球自检失败'}
$gd="$stage\GeekDesk"
$entries=@()
foreach($a in @(@('常用','文件资源管理器',"$env:windir\explorer.exe"),@('常用','记事本',"$env:windir\System32\notepad.exe"),@('工具','计算器',"$env:windir\System32\calc.exe"),@('系统','任务管理器',"$env:windir\System32\Taskmgr.exe"))){
 if([IO.File]::Exists($a[2])){$entries+=(@($a[0],$a[1],$a[2],$a[2],'0') -join "`t")}
}
[IO.File]::WriteAllLines("$gd\entries.tsv",[string[]]$entries,$enc)
Push-Location -LiteralPath $gd
try{& "$gd\Prepare.exe" "$gd\entries.tsv" "$gd\Data";if($LASTEXITCODE){throw '生成启动器配置失败'}}finally{Pop-Location}
$records=@(Get-ChildItem -LiteralPath $stage -Recurse -File | Where-Object {$_.Extension -in '.exe','.dll','.py','.pyd','.pyw' -and $_.FullName -notlike '*\Source\*'} | ForEach-Object {
 [ordered]@{path=$_.FullName.Substring($stage.Length+1);hash=(Get-FileHash -LiteralPath $_.FullName -Algorithm SHA256).Hash}
})
$index=[ordered]@{version='1.0.0';fresh=$fresh;files=$records}
[IO.File]::WriteAllText("$stage\installed.json",($index|ConvertTo-Json -Depth 5),$enc)
$menuTemp=$folder+'.stage-'+[Guid]::NewGuid().ToString('N')
Ensure-Directory $menuTemp
foreach($key in $links.Keys){
 $link=$shell.CreateShortcut("$menuTemp\$key.lnk")
 $link.TargetPath="$root\$($links[$key])"
 $link.WorkingDirectory=Split-Path -Parent $link.TargetPath
 if($links[$key] -like 'SayIt*'){$link.IconLocation="$root\SayIt\SayIt.exe,0"}
 $link.Save()
}
[IO.Directory]::Move($stage,$root)
try{
 if($fresh){[IO.Directory]::Move("$root\SayIt\Seed",$data)}
 [IO.Directory]::Move($menuTemp,$folder)
}catch{
 if($fresh -and ![IO.Directory]::Exists("$root\SayIt\Seed") -and [IO.Directory]::Exists($data)){[IO.Directory]::Move($data,"$root\SayIt\Seed")}
 [IO.Directory]::Move($root,$stage)
 throw
}
Test-DesktopKit
if(!$NoDesktop){
 try{
  Ensure-Directory $desk
  foreach($key in $links.Keys){
   if(!(Test-Path -LiteralPath "$desk\$key.lnk")){[IO.File]::Copy("$folder\$key.lnk","$desk\$key.lnk")}
  }
 }catch{Write-Warning '桌面快捷方式未全部创建，四个入口均可从开始菜单使用。'}
}
Write-Host '安装完成。未开启登录启动、热键或麦克风。'

