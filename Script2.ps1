# -----------------------------------------------------------
#  SECTION 1 — Load Required Assemblies
# -----------------------------------------------------------
Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing


# -----------------------------------------------------------
#  SECTION 2 — Main Window Configuration
# -----------------------------------------------------------
$form                   = New-Object System.Windows.Forms.Form
$form.Text              = "Active Directory - New User Creation"
$form.Size              = New-Object System.Drawing.Size(600, 420)     # Window dimensions
$form.StartPosition     = "CenterScreen"
$form.FormBorderStyle   = "FixedDialog"
$form.MaximizeBox       = $false


# -----------------------------------------------------------
#  SECTION 3 — LABELS & TEXTBOXES (USER INPUT FIELDS)
# -----------------------------------------------------------

# Function to quickly create a label
function Add-Label {
    param($text, $x, $y)
    $lbl = New-Object System.Windows.Forms.Label
    $lbl.Text = $text
    $lbl.Location = New-Object System.Drawing.Point($x, $y)
    $lbl.AutoSize = $true
    return $lbl
}

# Function to quickly create a textbox
function Add-Textbox {
    param($x, $y)
    $tb = New-Object System.Windows.Forms.TextBox
    $tb.Location = New-Object System.Drawing.Point($x, $y)
    $tb.Size      = New-Object System.Drawing.Size(250, 25)
    return $tb
}

# ---- Field Positions ----
$leftLabelX  = 40
$leftBoxX    = 160
$startY      = 30
$yStep       = 40

# Name
$lblFirstName = Add-Label "First Name:" $leftLabelX $startY
$txtFirstName = Add-Textbox $leftBoxX $startY

# Last Name
$lblLastName = Add-Label "Last Name:" $leftLabelX ($startY + $yStep)
$txtLastName = Add-Textbox $leftBoxX ($startY + $yStep)

# Username
$lblUsername = Add-Label "Username:" $leftLabelX ($startY + 2*$yStep)
$txtUsername = Add-Textbox $leftBoxX ($startY + 2*$yStep)

# Email Address
$lblEmail = Add-Label "Email:" $leftLabelX ($startY + 3*$yStep)
$txtEmail = Add-Textbox $leftBoxX ($startY + 3*$yStep)

# Organizational Unit (Optional)
$lblOU = Add-Label "OU (optional):" $leftLabelX ($startY + 4*$yStep)
$txtOU = Add-Textbox $leftBoxX ($startY + 4*$yStep)


# -----------------------------------------------------------
#  SECTION 4 — BUTTONS
# -----------------------------------------------------------

# Create button
$btnCreate                  = New-Object System.Windows.Forms.Button
$btnCreate.Text             = "Create User"
$btnCreate.Size             = New-Object System.Drawing.Size(150,40)   # Button dimensions
$btnCreate.Location         = New-Object System.Drawing.Point(60,300)

# Clear button
$btnClear                   = New-Object System.Windows.Forms.Button
$btnClear.Text              = "Clear Fields"
$btnClear.Size              = New-Object System.Drawing.Size(150,40)
$btnClear.Location          = New-Object System.Drawing.Point(230,300)

# Exit button
$btnExit                    = New-Object System.Windows.Forms.Button
$btnExit.Text               = "Exit"
$btnExit.Size               = New-Object System.Drawing.Size(150,40)
$btnExit.Location           = New-Object System.Drawing.Point(400,300)


# -----------------------------------------------------------
#  SECTION 5 — FUNCTIONS & POWERSHELL QUERIES
# -----------------------------------------------------------

# ---- FUNCTION: CREATE AD USER ----
$btnCreate.Add_Click({
    $first  = $txtFirstName.Text
    $last   = $txtLastName.Text
    $user   = $txtUsername.Text
    $email  = $txtEmail.Text
    $ouPath = $txtOU.Text

    if ($first -eq "" -or $last -eq "" -or $user -eq "") {
        [System.Windows.Forms.MessageBox]::Show("First name, Last name, and Username are required!")
        return
    }

    Try {
        # ------------- Active Directory Command -------------
        # Modify this section to customize your AD user creation

        $params = @{
            Name             = "$first $last"
            GivenName        = $first
            Surname          = $last
            SamAccountName   = $user
            UserPrincipalName = "$user@domain.com"
            Enabled          = $true
            AccountPassword  = (ConvertTo-SecureString "DefaultPassword123!" -AsPlainText -Force)
        }

        # If OU is specified, include it
        if ($ouPath -ne "") { $params["Path"] = $ouPath }

        New-ADUser @params

        # ----------------------------------------------------

        [System.Windows.Forms.MessageBox]::Show("User Created Successfully!")
    }
    Catch {
        [System.Windows.Forms.MessageBox]::Show("Error: $($_.Exception.Message)")
    }
})


# ---- FUNCTION: CLEAR ALL FIELDS ----
$btnClear.Add_Click({
    $txtFirstName.Clear()
    $txtLastName.Clear()
    $txtUsername.Clear()
    $txtEmail.Clear()
    $txtOU.Clear()
})


# ---- FUNCTION: EXIT APP ----
$btnExit.Add_Click({
    $form.Close()
})


# -----------------------------------------------------------
#  SECTION 6 — ADD CONTROLS TO FORM
# -----------------------------------------------------------
$form.Controls.AddRange(@(
    $lblFirstName, $txtFirstName,
    $lblLastName,  $txtLastName,
    $lblUsername,  $txtUsername,
    $lblEmail,     $txtEmail,
    $lblOU,        $txtOU,
    $btnCreate, $btnClear, $btnExit
))

# Show the form
$form.ShowDialog()
