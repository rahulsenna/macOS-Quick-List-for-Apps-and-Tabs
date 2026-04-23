on run argv
  set appName to item 1 of argv
  set targetUrl to item 2 of argv
  set cachedWindowId to (item 3 of argv) as integer
  set cachedTabIndex to (item 4 of argv) as integer

  try
    using terms from application "Brave Browser"
      tell application appName
        set oWin to window id cachedWindowId
        set currentUrl to URL of tab cachedTabIndex of oWin
        if currentUrl is not missing value then
          if (currentUrl as text) is equal to targetUrl then
            set active tab index of oWin to cachedTabIndex
            set index of oWin to 1
            activate
            return "found" & tab & cachedWindowId & tab & cachedTabIndex
          end if
        end if
      end tell
    end using terms from
  end try

  return "stale"
end run