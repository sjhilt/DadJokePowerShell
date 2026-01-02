# Dad Joke Fetcher
# Author: Stephen Hilt
# Date: January 2, 2026
# Description: This script fetches a random dad joke and displays it with emojis in both the console and a popup window.

Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

# Helper function to log messages
function Log-Message {
    param([string]$message)
    $timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    $logMessage = "$timestamp - $message"
    Write-Host $logMessage
    Add-Content -Path ".\fetch_dad_joke_log.txt" -Value $logMessage
}

# Check if we're connected to the internet
function Test-InternetConnection {
    $testUrls = @("https://www.google.com", "https://www.microsoft.com", "https://www.cloudflare.com")
    foreach ($url in $testUrls) {
        try {
            $response = Invoke-WebRequest -Uri $url -UseBasicParsing -Method Head -TimeoutSec 5
            if ($response.StatusCode -eq 200) {
                return $true
            }
        } catch {
            Log-Message "Connection to $url failed: $($_.Exception.Message)"
        }
    }
    return $false
}

# Find related emojis based on joke content
function Get-RelatedEmoji {
    param([string]$joke)
    $emojiMap = @{
        'food|eat|drink|cook|restaurant' = @(0x1F354, 0x1F355, 0x1F35E, 0x1F37D)
        'animal|dog|cat|bird|fish' = @(0x1F436, 0x1F431, 0x1F424, 0x1F41F)
        'sport|game|play|ball' = @(0x26BD, 0x1F3C0, 0x1F3B1, 0x1F3CF)
        'music|sing|dance|instrument' = @(0x1F3BC, 0x1F3B5, 0x1F57A, 0x1F3B8)
        'work|job|office|business' = @(0x1F4BC, 0x1F4DD, 0x1F4B8, 0x1F5A5)
        'weather|sun|rain|snow|hot|cold' = @(0x2600, 0x1F327, 0x2744, 0x1F321)
        'space|star|moon|planet' = @(0x1F30C, 0x2B50, 0x1F319, 0x1F30E)
        'transport|car|plane|boat|travel' = @(0x1F697, 0x2708, 0x26F5, 0x1F682)
        'tech|computer|phone|internet' = @(0x1F4BB, 0x1F4F1, 0x1F310, 0x1F4E1)
        'clothing|shoe|hat|wear' = @(0x1F455, 0x1F45F, 0x1F3A9, 0x1F457)
        'body|face|hand|eye' = @(0x1F600, 0x1F44D, 0x1F441, 0x1F4AA)
    }

    foreach ($keyword in $emojiMap.Keys) {
        if ($joke -match $keyword) {
            $emojis = $emojiMap[$keyword]
            return ($emojis | Get-Random -Count 2 | ForEach-Object { [char]::ConvertFromUtf32($_) }) -join ''
        }
    }
    return [char]::ConvertFromUtf32(0x1F609) + [char]::ConvertFromUtf32(0x1F61B) # Default emojis if no match found
}

try {
    Log-Message "Script started"

    # Make sure we can reach the internet
    Log-Message "Checking internet connectivity"
    if (-not (Test-InternetConnection)) {
        throw "No internet connection available. Please check your network settings."
    }
    Log-Message "Internet connectivity check successful"

    # Fetch a dad joke from the API
    $url = "https://icanhazdadjoke.com/"
    Log-Message "Attempting to fetch joke from $url"

    $headers = @{
        "Accept" = "application/json"
        "User-Agent" = "PowerShell Script"
    }

    $response = Invoke-WebRequest -Uri $url -Headers $headers -UseBasicParsing
    Log-Message "Response received from API"

    $joke = ($response.Content | ConvertFrom-Json).joke
    Log-Message "Joke parsed from response"

    # Add some emojis to spice things up
    $relatedEmojis = Get-RelatedEmoji -joke $joke
    $jokeWithEmojis = "$relatedEmojis $joke $relatedEmojis"

    # Show the joke in the console
    Write-Host "`nDad Joke of the Day:`n$jokeWithEmojis`n" -ForegroundColor Cyan

    # Create a fancy popup window
    $form = New-Object System.Windows.Forms.Form
    $form.Text = "Dad Joke of the Day"
    $form.Size = New-Object System.Drawing.Size(450,300)
    $form.StartPosition = "CenterScreen"
    $form.FormBorderStyle = [System.Windows.Forms.FormBorderStyle]::None
    $form.BackColor = [System.Drawing.Color]::FromArgb(70, 130, 180) # Steel Blue color

    $richTextBox = New-Object System.Windows.Forms.RichTextBox
    $richTextBox.Location = New-Object System.Drawing.Point(25,25)
    $richTextBox.Size = New-Object System.Drawing.Size(400,200)
    $richTextBox.Text = $jokeWithEmojis
    $richTextBox.Font = New-Object System.Drawing.Font("Segoe UI Emoji", 14, [System.Drawing.FontStyle]::Regular)
    $richTextBox.ForeColor = [System.Drawing.Color]::White
    $richTextBox.BackColor = [System.Drawing.Color]::FromArgb(70, 130, 180)
    $richTextBox.BorderStyle = [System.Windows.Forms.BorderStyle]::None
    $richTextBox.Multiline = $true
    $richTextBox.ReadOnly = $true
    $richTextBox.ScrollBars = [System.Windows.Forms.RichTextBoxScrollBars]::None
    $richTextBox.SelectionAlignment = [System.Windows.Forms.HorizontalAlignment]::Center
    $form.Controls.Add($richTextBox)

    $button = New-Object System.Windows.Forms.Button
    $button.Location = New-Object System.Drawing.Point(175,240)
    $button.Size = New-Object System.Drawing.Size(100,40)
    $button.Text = "Close"
    $button.FlatStyle = [System.Windows.Forms.FlatStyle]::Flat
    $button.ForeColor = [System.Drawing.Color]::White
    $button.BackColor = [System.Drawing.Color]::FromArgb(60, 60, 60)
    $button.Add_Click({$form.Close()})
    $form.Controls.Add($button)

    # Allow closing the window by clicking anywhere
    $form.Add_MouseDown({
        if ($_.Button -eq [System.Windows.Forms.MouseButtons]::Left) {
            $form.Capture = $false
            $_.Handled = $true
            $form.Close()
        }
    })

    $form.Topmost = $true

    Log-Message "Displaying joke in popup window"
    $form.ShowDialog()
    Log-Message "Popup window closed"
}
catch {
    $errorMessage = "An error occurred:`n$($_.Exception.Message)"
    Log-Message "Error: $errorMessage"
    [System.Windows.Forms.MessageBox]::Show($errorMessage, "Error", [System.Windows.Forms.MessageBoxButtons]::OK, [System.Windows.Forms.MessageBoxIcon]::Error)
}
finally {
    Log-Message "Script ended"
}

# Note: Emoji rendering may vary depending on the system's font support and Windows version.
# Some systems may display emojis in color, while others may show them in line art style.

