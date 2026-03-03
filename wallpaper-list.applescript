#!/usr/bin/osascript
-- Lists the wallpaper path currently showing on each desktop/space.

tell application "System Events"
    set desktopList to every desktop
    set output to ""
    repeat with i from 1 to count of desktopList
        set d to item i of desktopList
        set picPath to picture of d
        set output to output & "Desktop " & i & ": " & picPath & linefeed
    end repeat
end tell

return output
