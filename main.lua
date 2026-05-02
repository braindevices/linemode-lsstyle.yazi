function Linemode:ls_style()
    local permissions = self._file.cha:perm() or ""
    local user = ya.user_name(self._file.cha.uid) or tostring(self._file.cha.uid)
    local mtime = self._file.cha.mtime
    local mtime_str = mtime and os.date("%Y-%m-%d %H:%M", math.floor(mtime)) or "-"
    local size = self._file:size()
    local size_str = size and ya.readable_size(size) or "-"

    return string.format(" %s %-10s %s %s ", permissions, user, mtime_str, size_str)
end


return {
    setup = function() end,
}
