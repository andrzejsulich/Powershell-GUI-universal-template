# -----------------------------------------------------------
# SECTION 1 — LOAD REQUIRED ASSEMBLIES
# -----------------------------------------------------------
Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing


# -----------------------------------------------------------
# SECTION 2 — MAIN WINDOW SETUP
# -----------------------------------------------------------
$form                   = New-Object System.Windows.Forms.Form
$form.Text              = "Utility Launcher"
$form.Size              = New-Object System.Drawing.Size(400,250)
$form.StartPosition     = "CenterScreen"
$form.FormBorderStyle   = "FixedDialog"
$form.MaximizeBox       = $false


# -----------------------------------------------------------
# SECTION 3 — BUTTONS
# -----------------------------------------------------------
$btnScript1              = New-Object System.Windows.Forms.Button
$btnScript1.Text         = "Run Script 1"
$btnScript1.Size         = New-Object System.Drawing.Size(140,50)
$btnScript1.Location     = New-Object System.Drawing.Point(40,50)

$btnScript2              = New-Object System.Windows.Forms.Button
$btnScript2.Text         = "Run Script 2"
$btnScript2.Size         = New-Object System.Drawing.Size(140,50)
$btnScript2.Location     = New-Object System.Drawing.Point(200,50)

$btnExit                 = New-Object System.Windows.Forms.Button
$btnExit.Text            = "Exit"
$btnExit.Size            = New-Object System.Drawing.Size(140,50)
$btnExit.Location        = New-Object System.Drawing.Point(120,140)


# -----------------------------------------------------------
# SECTION 4 — RUN SCRIPTS "IN-PROCESS" (NO NEW WINDOW)
# -----------------------------------------------------------

$btnScript1.Add_Click({
    try {
        $scriptPath = Join-Path $PSScriptRoot "Script1.ps1"
        . $scriptPath
    }
    catch {
        [System.Windows.Forms.MessageBox]::Show("Script 1 failed:`n$($_.Exception.Message)")
    }
})

$btnScript2.Add_Click({
    try {
        $scriptPath = Join-Path $PSScriptRoot "Script2.ps1"
        . $scriptPath
    }
    catch {
        [System.Windows.Forms.MessageBox]::Show("Script 2 failed:`n$($_.Exception.Message)")
    }
})

$btnExit.Add_Click({
    $form.Close()
})


# -----------------------------------------------------------
# SECTION 5 — ADD CONTROLS
# -----------------------------------------------------------
$form.Controls.AddRange(@($btnScript1, $btnScript2, $btnExit))


# -----------------------------------------------------------
# SECTION 6 — SHOW FORM
# -----------------------------------------------------------
$form.ShowDialog()
