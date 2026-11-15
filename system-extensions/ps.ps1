# Shell.Application COM object provides access to Windows Shell functionality.
# This is a powerful bridge between PowerShell and low-level Windows APIs that aren't directly exposed through .NET.

# List special COM folders and their titles
0..61| % {
    $title = (New-Object -ComObject Shell.Application).NameSpace($_).Title
    Write-Host $_ + $title
}

# Example: List items in Recycle Bin and delete them
$bin = (New-Object -ComObject Shell.Application).NameSpace(10)
$bin.items() | ForEach {
    Write-Host "Deleting $($_.Name) from Recycle Bin"
    # Remove-Item $_.Path -Recurse -Force
}