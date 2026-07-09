$NazwaPliku = "ddd*"
$FolderStartowy = "$env:USERPROFILE\AppData\Roaming\.ogulniega\profile\mods"

echo "Sprawdzanie folderu docelowego: $FolderStartowy"
echo "Szukam pliku pasujacego do: $NazwaPliku"
echo ""

if (Test-Path $FolderStartowy) {
    $Wynik = Get-ChildItem -Path $FolderStartowy -Filter $NazwaPliku -Recurse -ErrorAction SilentlyContinue
    if ($Wynik) {
        echo "[SUKCES] Znaleziono plik!"
        echo ""
        foreach ($Plik in $Wynik) { echo $Plik.FullName }
    } else {
        echo "[INFO] W folderze 'mods' nie ma takiego pliku."
    }
} else {
    echo "[BLAD] Podana sciezka nie istnieje."
}

echo ""
Read-Host "Nacisnij Enter, aby zamknac program"
