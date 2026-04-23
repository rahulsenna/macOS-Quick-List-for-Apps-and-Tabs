on run argv
	set targetUrl to item 1 of argv

	tell application "Safari"
		if (count of windows) = 0 then return "not found"

		repeat with x from 1 to count of windows
			repeat with y from 1 to count of tabs of window x
				set tabUrl to URL of tab y of window x
				if tabUrl is not missing value then
					if (tabUrl as text) is equal to targetUrl then
						set current tab of window x to tab y of window x
						set index of window x to 1
						activate
						return "found" & tab & (id of window x as text) & tab & (y as text)
					end if
				end if
			end repeat
		end repeat
	end tell

	return "not found"
end run