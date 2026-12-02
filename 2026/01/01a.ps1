$path = ".\input.txt"
$AoCinput = Get-Content -Path $path

$sortedInput = $AoCinput | Group-object | Sort-Object Count -Descending
$first = [int]($sortedInput | Select-Object -Index 0 | select -ExpandProperty Name)
$second = [int]($sortedInput | Select-Object -Index 1 | select -ExpandProperty Name)
$third = [int]($sortedInput | Select-Object -Index 2 | select -ExpandProperty Name)

$solution = $first * $second * $third
Write-Output "The solution is: $solution"
