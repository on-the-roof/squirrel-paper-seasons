-- Paper Seasons | MIT | Copyright (c) 2026 On the Roof
-- Read deployed settings once when a Rime scheme starts. Never edit a user file.
local M = {}
local glyph = utf8.char(0xE000)

local function active(schema)
  local global = Config()
  local path = rime_api.get_user_data_dir() .. "/build/squirrel.yaml"
  if not global:load_from_file(path) then return false end

  local function value(key)
    return schema:get_string(key) or global:get_string(key)
  end
  local function marked(name)
    if not name or name == "native" then return false end
    local prefix = "preset_color_schemes/" .. name .. "/"
    local face = value(prefix .. "comment_font_face")
    return value(prefix .. "paper_seasons") == "v1" and face and face ~= ""
  end
  -- Squirrel knows the OS appearance, the filter does not.
  local day = value("style/color_scheme")
  local night = value("style/color_scheme_dark")
  return marked(day) and (not night or marked(night))
end

function M.init(env)
  local ok, result = pcall(active, env.engine.schema.config)
  env.decorate = ok and result
end

function M.func(input, env)
  for item in input:iter() do
    local note = item.comment or ""
    if env.decorate and item.text ~= "" and note:sub(1, #glyph) ~= glyph then
      local original = item:get_genuine()
      item = original:to_shadow_candidate(item.type, item.text, glyph .. note)
    end
    yield(item)
  end
end

return M
