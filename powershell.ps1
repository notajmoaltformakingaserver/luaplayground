# PowerShell learning playground
# Run on PowerShell: pwsh ./powershell.ps1

function Show-Heading([string] $Title) {
    Write-Output "`n--- $Title ---"
}

Show-Heading 'Variables and arrays'
$name = 'Ada'
$score = 87
Write-Output "$name scored $score"

$fruits = @('apple', 'banana', 'mango')
$fruits += 'pear'
$fruits | ForEach-Object { Write-Output $_.ToUpper() }

Show-Heading 'Objects and pipelines'
$person = [PSCustomObject]@{
    Name = 'Grace'
    Age = 28
    City = 'London'
}
$person | Format-List

$numbers = 1..5
$evenSquares = $numbers | Where-Object { $_ % 2 -eq 0 } | ForEach-Object { $_ * $_ }
Write-Output "Even squares: $($evenSquares -join ', ')"

Show-Heading 'Functions and errors'
function Add-Numbers([int] $Left, [int] $Right) {
    return $Left + $Right
}
Write-Output "sum: $(Add-Numbers 7 5)"

try {
    throw 'example error'
} catch {
    Write-Output "handled: $_"
}

# Exercises: read a CSV, filter processes, and write a Todo function.
