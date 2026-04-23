on run argv
	set appName to item 1 of argv
	set targetUrl to item 2 of argv

	using terms from application "Brave Browser"
		tell application appName
			if (count of windows) = 0 then return "not found"

			set winIDList to id of every window

			repeat with aWinID in winIDList
				set wid to (contents of aWinID)
				set oWin to window id wid
				set urlList to URL of tabs of oWin
				set tabIndex to 0

				repeat with aTabURL in urlList
					set tabIndex to tabIndex + 1
					if aTabURL is not missing value then
						if ((contents of aTabURL) as text) is equal to targetUrl then
							set active tab index of oWin to tabIndex
							set index of oWin to 1
							activate
							return "found" & tab & (wid as text) & tab & (tabIndex as text)
						end if
					end if
				end repeat
			end repeat
		end tell
	end using terms from

	return "not found"
end run