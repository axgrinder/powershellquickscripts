$basePath = "your full path here to where the folders will go"

for ($i = 4; $i -le 100; $i++) {
    $num = "{0:D3}" -f $i

    $parent = "File_Name-$num"
    $child  = "File_Name $num foldername"

    $parentPath = Join-Path $basePath $parent
    $childPath  = Join-Path $parentPath $child

    New-Item -ItemType Directory -Path $parentPath -Force | Out-Null
    New-Item -ItemType Directory -Path $childPath -Force | Out-Null
}