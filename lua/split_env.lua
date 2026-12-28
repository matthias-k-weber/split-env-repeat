local path = arg[1]
if not path then os.exit(2) end
for line in io.lines(path) do
  local k, v = line:match("^([%w_]+):%s*(.+)$")
  if k and v then
    local ok = io.stdout:write(string.format("%s=%s\n", k, v))
    if not ok then os.exit(0) end
  end
end