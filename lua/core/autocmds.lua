local current_hour = tonumber(os.date("%H"))

if current_hour >= 7 and current_hour < 18 then
  vim.o.background = "light"
else
  vim.o.background = "dark"
end