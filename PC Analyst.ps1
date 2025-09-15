# Tela de Loading
Add-Type -AssemblyName PresentationFramework
[System.Windows.MessageBox]::Show("Loading...", "PC Analyst", 'OK', 'Information')
Start-Sleep -Seconds 2

# Parser NvidiaApp
$b=gc -en byte "$env:ProgramData\NVIDIA Corporation\Drs\nvAppTimestamps";
$b4=for($i=2;$i-lt$b.Length;$i+=2){(($i+1),$i|%{"{0:X2}"-f$b[$_]})-join''};
$i=0;
$b4-join' '-split'(?<=01[C-D].)\s'|%{
    $i++;
    $p=$_-split' 0000 ';
    $t=$p[0]-split' ';
    $f=[Convert]::ToInt64(($p[1]-split' ')[-1..-4]-join'',16);
    $_|select @{Name="Index";Expression={$i}},
               @{Name="DateTime";Expression={[DateTime]::FromFileTime($f)}},
               @{Name="RawBytes";Expression={($t[2..($t.length-1)]|%{[char][Convert]::ToInt64($_,16)})-join''}},
               @{Name="X1";Expression={[Convert]::ToInt16($t[0],16)}},
               @{Name="X2";Expression={[Convert]::ToInt16($t[1],16)}},
               @{Name="FileTime";Expression={$f}}
} | ogv -t "Easy NvidiaApp parser | By faustao for (PC Analyst)"

# Tela final com assinatura
[System.Windows.MessageBox]::Show("PC Analyst", "By faustao", 'OK', 'Information')

# Pausa para não fechar quando usar irm | iex
Write-Host "`nPressione ENTER para sair..."
Read-Host
