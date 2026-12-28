on run
 set answer to button returned of (display dialog "Generate a seed online or play a patched game file. Use a trusted network for auto-tracking." with title "Play ALttPR" buttons {"Cancel", "Generate Seed", "Play Seed"} default button "Play Seed")
 if answer is "Generate Seed" then
  open location "https://alttpr.com/en/randomizer"
 else
  set chosenFile to choose file with prompt "Choose a patched game file (.sfc or .smc)" of type {"sfc", "smc"} default location (path to downloads folder)
  my playSeed(chosenFile)
 end if
end run
on open chosenFiles
 my playSeed(item 1 of chosenFiles)
end open
on playSeed(chosenFile)
 if (do shell script "pgrep -x RetroArch || true") is not "" then
  display alert "Quit RetroArch, then open this file again in Play ALttPR."
  return
 end if
 set scriptPath to (POSIX path of (path to home folder)) & "Applications/ALttPR/launch"
 do shell script "/bin/zsh " & quoted form of scriptPath & " " & quoted form of (POSIX path of chosenFile)
end playSeed
