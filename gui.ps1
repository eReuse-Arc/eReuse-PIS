Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

# ==============================
# FORM
# ==============================

$form = New-Object System.Windows.Forms.Form
$form.Text = "eReuse Deployment Wizard"
$form.Size = New-Object System.Drawing.Size(1000,650)
$form.StartPosition = "CenterScreen"
$form.FormBorderStyle = "FixedDialog"
$form.MaximizeBox = $false
$form.BackColor = "White"

# ==============================
# LEFT SIDEBAR
# ==============================

$leftPanel = New-Object System.Windows.Forms.Panel
$leftPanel.Size = New-Object System.Drawing.Size(250,650)
$leftPanel.Location = New-Object System.Drawing.Point(0,0)
$leftPanel.BackColor = [System.Drawing.Color]::FromArgb(122, 193, 69)
$form.Controls.Add($leftPanel)

# ---- LOGO PLACEHOLDER ----
$logoPath = Join-Path $PSScriptRoot "assets\logo.png"

if (Test-Path $logoPath) {
    $logoBox = New-Object System.Windows.Forms.PictureBox
    $logoBox.Size = New-Object System.Drawing.Size(220,200)
    $logoBox.Location = New-Object System.Drawing.Point(15,50)
    $logoBox.SizeMode = "Zoom"
    $logoBox.Image = [System.Drawing.Image]::FromFile($logoPath)
    $leftPanel.Controls.Add($logoBox)
}

# ==============================
# HEADER PANEL
# ==============================

$headerPanel = New-Object System.Windows.Forms.Panel
$headerPanel.Size = New-Object System.Drawing.Size(750,80)
$headerPanel.Location = New-Object System.Drawing.Point(250,0)
$headerPanel.BackColor = "White"
$form.Controls.Add($headerPanel)

$titleLabel = New-Object System.Windows.Forms.Label
$titleLabel.Font = New-Object System.Drawing.Font("Segoe UI",24,[System.Drawing.FontStyle]::Bold)
$titleLabel.AutoSize = $true
$titleLabel.Location = New-Object System.Drawing.Point(20,25)
$headerPanel.Controls.Add($titleLabel)

# ==============================
# CONTENT PANEL
# ==============================

$contentPanel = New-Object System.Windows.Forms.Panel
$contentPanel.Size = New-Object System.Drawing.Size(750,450)
$contentPanel.Location = New-Object System.Drawing.Point(250,80)
$contentPanel.BackColor = "White"
$form.Controls.Add($contentPanel)

# ==============================
# BOTTOM PANEL
# ==============================

$bottomPanel = New-Object System.Windows.Forms.Panel
$bottomPanel.Size = New-Object System.Drawing.Size(1000,70)
$bottomPanel.Location = New-Object System.Drawing.Point(0,530)
$bottomPanel.BackColor = [System.Drawing.Color]::Gainsboro
$form.Controls.Add($bottomPanel)

$btnBack = New-Object System.Windows.Forms.Button
$btnBack.Text = "< Back"
$btnBack.Size = "90,30"
$btnBack.Location = "680,20"
$btnBack.Enabled = $false

$btnNext = New-Object System.Windows.Forms.Button
$btnNext.Text = "Next >"
$btnNext.Size = "90,30"
$btnNext.Location = "780,20"

$btnCancel = New-Object System.Windows.Forms.Button
$btnCancel.Text = "Cancel"
$btnCancel.Size = "90,30"
$btnCancel.Location = "880,20"
$btnCancel.Add_Click({ $form.Close() })

$bottomPanel.Controls.AddRange(@($btnBack,$btnNext,$btnCancel))

# ==============================
# WIZARD STATE
# ==============================

$currentStep = 0

# ==============================
# PAGE FUNCTIONS
# ==============================

function Show-Welcome {
    $contentPanel.Controls.Clear()
    $titleLabel.Text = "Welcome"

    $label = New-Object System.Windows.Forms.Label
    $label.Text = "Welcome to the eReuse Post Install Wizard.`n`nThis tool will guide you through preparing this PC for deployment.`nClick Next to continue."
    $label.Font = New-Object System.Drawing.Font("Segoe UI",12)
    $label.AutoSize = $true
    $label.Location = "20,40"

    $contentPanel.Controls.Add($label)

    $btnBack.Enabled = $false
    $btnNext.Text = "Next >"
}

function EnableNext { 
    $btnNext.Enabled = $true
}

function Show-Network {
    $btnBack.Enabled = $true
    $titleLabel.Text = "Network Setup"

    # Dot-source module
    & "$PSScriptRoot\scripts\net_reset.ps1" -ParentPanel $contentPanel

    $btnNext.Text = "Next >"
}

function Show-Apps {
    $contentPanel.Controls.Clear()
    $titleLabel.Text = "Application Installation"

    $placeholder = New-Object System.Windows.Forms.Label
    $placeholder.Text = "Application install step placeholder.`n`n(Ninite or package logic goes here.)"
    $placeholder.Font = New-Object System.Drawing.Font("Segoe UI",12)
    $placeholder.AutoSize = $true
    $placeholder.Location = "20,40"

    $contentPanel.Controls.Add($placeholder)

    $btnBack.Enabled = $true
    $btnNext.Text = "Next >"
}

function Show-Activation {
    $contentPanel.Controls.Clear()
    $titleLabel.Text = "System Activation"

    $placeholder = New-Object System.Windows.Forms.Label
    $placeholder.Text = "Activation step placeholder.`n`n(Windows / Office activation logic goes here.)"
    $placeholder.Font = New-Object System.Drawing.Font("Segoe UI",12)
    $placeholder.AutoSize = $true
    $placeholder.Location = "20,40"

    $contentPanel.Controls.Add($placeholder)

    $btnBack.Enabled = $true
    $btnNext.Text = "Next >"
}

function Show-Finish {
    $contentPanel.Controls.Clear()
    $titleLabel.Text = "Completed"

    $label = New-Object System.Windows.Forms.Label
    $label.Text = "This PC is now ready for deployment.`n`nClick Finish to exit the wizard."
    $label.Font = New-Object System.Drawing.Font("Segoe UI",12)
    $label.AutoSize = $true
    $label.Location = "20,40"

    $contentPanel.Controls.Add($label)

    $btnBack.Enabled = $true
    $btnNext.Text = "Finish"
}

# ==============================
# NAVIGATION
# ==============================

function Show-Step {

    switch ($currentStep) {
        0 { Show-Welcome }
        1 { Show-Network }
        2 { Show-Apps }
        3 { Show-Activation }
        4 { Show-Finish }
    }

}

$btnNext.Add_Click({

    if ($script:currentStep -lt 4) {
        $script:currentStep++
    } else {
        $form.Close()
        return
    }

    Show-Step
})

$btnBack.Add_Click({

    if ($script:currentStep -gt 0) {
        $script:currentStep--
    }

    Show-Step
})

# ==============================
# START WIZARD
# ==============================

Show-Welcome
$form.ShowDialog()