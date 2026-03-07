param (
    [System.Windows.Forms.Panel]$ParentPanel
)

function Network-Reset {
    # Always clear first
    $ParentPanel.Controls.Clear()

    # Title label
    $label = New-Object System.Windows.Forms.Label
    $label.Text = "Network Setup"
    $label.Font = New-Object System.Drawing.Font("Segoe UI",12)
    $label.AutoSize = $true
    $label.Location = "20,40"

    # Button
    $btnReset = New-Object System.Windows.Forms.Button
    $btnReset.Text = "Reset Network Stack"
    $btnReset.Size = "200,40"
    $btnReset.Location = "20,100"

    $btnReset.Add_Click({
        # First step: network reset
        [System.Windows.Forms.MessageBox]::Show("Running network reset...")
        # Put your actual reset commands here
        [System.Windows.Forms.MessageBox]::Show("Network reset complete.")
    })

    $ParentPanel.Controls.AddRange(@($label,$btnReset))
}

Network-Reset