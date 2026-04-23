on run argv
  set targetUrl to item 1 of argv
  set cachedWindowId to (item 2 of argv) as integer
  set cachedTabIndex to (item 3 of argv) as integer

  try
    tell application "Safari"
      set oWin to window id cachedWindowId
      set currentUrl to URL of tab cachedTabIndex of oWin
      if currentUrl is not missing value then
        if (currentUrl as text) is equal to targetUrl then
          set current tab of oWin to tab cachedTabIndex of oWin
          set index of oWin to 1
          activate
          return "found" & tab & cachedWindowId & tab & cachedTabIndex
        end if
      end if
    end tell
  end try

  return "stale"
end run