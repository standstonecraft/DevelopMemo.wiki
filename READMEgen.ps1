# README.md を生成します
$body = @"
[[Home]]

"@

$body | Out-File -FilePath _Sidebar.md -Encoding utf8

Get-ChildItem -Filter *.md |
Where-Object { $_.Name -notin ("Home.md", "_Footer.md", "_Sidebar.md") } |
Sort-Object -Property Name |
ForEach-Object {
    $title = Get-Content $_ -Encoding UTF8 | Select-Object -First 1
    $title = $title.SubString(2)
    "- [$title]([[$($_.BaseName)]])"
} |
Out-File -FilePath _Sidebar.md -Encoding utf8 -Append

