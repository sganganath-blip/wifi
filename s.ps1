$t = $(netsh wlan show interfaces; netsh wlan show networks mode=bssid) | Out-String
$b = [Text.Encoding]::UTF8.GetBytes($t)
$m = New-Object IO.MemoryStream
$z = New-Object IO.Compression.GZipStream($m, [IO.Compression.CompressionMode]::Compress)
$z.Write($b, 0, $b.Length)
$z.Close()
$s = [Convert]::ToBase64String($m.ToArray()).Replace('+','-').Replace('/','_').TrimEnd('=')
Start-Process ('https://sganganath-blip.github.io/wifi/#d=' + $s)
