-- enable username and hostname at tope left of screen before directory
if Header and Header.children_add then
  Header:children_add(function()
    if ya.target_family() ~= 'unix' then
      return ''
    end
    return ui.Span(ya.user_name() .. '@' .. ya.host_name() .. ':'):fg('blue')
  end, 500, Header.LEFT)
end
--Show symlink in status bar
Status:children_add(function(self)
  local h = self._current.hovered
  if h and h.link_to then
    return ' -> ' .. tostring(h.link_to)
  else
    return ''
  end
end, 3300, Status.LEFT)

require('git'):setup({
  -- Order of status signs showing in the linemode
  order = 1500,
})
require('full-border'):setup()
