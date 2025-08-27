# PowerShell script to update all HTML files from Huntertown IN to Farragut TN content
# Author: GitHub Copilot
# Date: August 27, 2025

# Define replacement mappings
$replacements = @{
    # Primary location changes
    "Huntertown" = "Farragut"
    "huntertown" = "farragut"
    "HUNTERTOWN" = "FARRAGUT"
    
    # State changes
    " IN" = " TN"
    ", IN" = ", TN"
    "Indiana" = "Tennessee"
    "indiana" = "tennessee"
    "INDIANA" = "TENNESSEE"
    
    # Zip code changes
    "46748" = "37934"
    "46845" = "37922"
    
    # Geographic area changes
    "Fort Wayne metropolitan area" = "Knoxville metropolitan area"
    "Fort Wayne" = "Knoxville"
    "northeastern Indiana" = "East Tennessee"
    "Allen County" = "Knox County"
    
    # Climate descriptions
    "continental climate" = "humid subtropical climate"
    "cold winters" = "mild winters"
    "frigid winter months" = "cooler winter months"
    "sub-zero conditions" = "cool conditions"
    "Indiana's coldest months" = "Tennessee's winter months"
    "Indiana's varied climate" = "Tennessee's varied climate"
    
    # Address updates
    "12845 Coldwater Road" = "11450 Kingston Pike"
    "15920 Lima Road" = "11450 Kingston Pike"
    
    # Coordinates for Farragut, TN
    "41.1306" = "35.8845"
    "-85.1394" = "-84.1538"
    "41.2228" = "35.8845"
    "-85.1694" = "-84.1538"
    
    # Surrounding cities (Indiana to Tennessee)
    "New Haven" = "Concord"
    "Woodburn" = "Oak Ridge"
    "Grabill" = "Kingston"
    "Auburn" = "Loudon"
    "Garrett" = "Lenoir City"
    "Butler" = "Maryville"
    "Waterloo" = "Alcoa"
    "Angola" = "Sevierville"
    "Fremont" = "Pigeon Forge"
    "Kendallville" = "Gatlinburg"
    "Ligonier" = "Clinton"
    "Albion" = "Powell"
    "Rome City" = "Karns"
    "Avilla" = "Halls"
    "Churubusco" = "Corryton"
    "Columbia City" = "Mascot"
    "Roanoke" = "Bearden"
    "Monroeville" = "West Knoxville"
}

# Get all HTML files
$htmlFiles = Get-ChildItem -Path "c:\Users\Administrator\Desktop\farra" -Filter "*.html" -Recurse

Write-Host "Found $($htmlFiles.Count) HTML files to process..."

foreach ($file in $htmlFiles) {
    Write-Host "Processing: $($file.Name)"
    
    # Read file content
    $content = Get-Content $file.FullName -Raw
    
    # Apply all replacements
    foreach ($key in $replacements.Keys) {
        $content = $content -replace [regex]::Escape($key), $replacements[$key]
    }
    
    # Write updated content back to file
    Set-Content -Path $file.FullName -Value $content -Encoding UTF8
    
    Write-Host "Updated: $($file.Name)"
}

Write-Host "Content update completed for all files!"
