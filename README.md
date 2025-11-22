# Powershell-GUI-universal-template - PowerShell GUI Script Launcher
Powershell GUI universal template to create GUI applications used to e.g. maniputate Active Directory objects

Description
This PowerShell script is a small GUI-based launcher that allows you to execute two PowerShell scripts (Script1.ps1 and Script2.ps1) from the same folder as the launcher.

Key features:
Clean and simple Windows Forms GUI

Three buttons:
Run Script 1 → executes Script1.ps1
Run Script 2 → executes Script2.ps1
Exit → closes the launcher

Scripts are executed inside the same PowerShell process → no new windows, no hidden processes, no interference from system policies
Easy to modify: add new buttons or change scripts by editing a few lines of code

Requirements
Windows OS
PowerShell 5.1 or higher (built-in on Windows 10/11)
Script1.ps1 and Script2.ps1 must be in the same folder as the launcher

Installation / Setup
Place Launcher.ps1, Script1.ps1, and Script2.ps1 in the same folder.
Ensure that scripts have at least simple content to run (for testing, a MessageBox is recommended):
[System.Windows.Forms.MessageBox]::Show("Script 1 executed!")
Optionally, customize Script1.ps1 and Script2.ps1 with your real tasks.

Usage / Manual
Open PowerShell (or right-click the script → Run with PowerShell)
The GUI window opens with three buttons:
Run Script 1 → executes Script1.ps1
Run Script 2 → executes Script2.ps1
Exit → closes the launcher
Click the button corresponding to the script you want to run.
If your script has a MessageBox or output, it will appear. Otherwise, the script runs silently inside the GUI process.
Click Exit to close the launcher when finished.

Modifying the Launcher
To change script paths, edit the $scriptPath = Join-Path $PSScriptRoot "Script1.ps1" line.

To add more buttons:
Copy an existing button block (button creation + click handler).
Change the text, location, and script path.
Add the new button to $form.Controls.AddRange.
To change GUI layout, edit the button sizes and positions in System.Drawing.Point(X,Y) and form size.

Notes / Tips
Since scripts run inside the same process, long-running scripts will freeze the GUI. For long tasks, consider using background jobs.
The launcher does not open new PowerShell windows, making it safe to run without visible terminals.

You can use this launcher template to run any PowerShell scripts, not just the two provided.

This manual makes the launcher ready for end users and clearly explains what it does and how to modify it.

Script1 and Script2 are the example Active Directory user creation but any comples powershell command can be applied
