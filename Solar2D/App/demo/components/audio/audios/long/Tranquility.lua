local M = {
  name     = "Tranquility",
  type     = "", -- "global", "recorded"
  properties = {
    
    autoPlay = false,
    channel  = 1,
    delay    = 0,
    fadein   = false,
    filename = "Tranquility.mp3",
    folder   = "long",
    loops    = 0, -- 1 + 3 = 4 times
    volume   = 8
    
  }
}
-- name        = nil,
-- type        = nil,
-- language    = nil  -- or {"en", "jp"},
-- filename    = "",
-- folder      = nil
-- autoPlay    = nil,
-- deplay      = nil,
-- volume      = nil,
-- channel     =
-- loops       = nil,
-- fadein      = nil,
-- retain      =
M.actions = { onComplete = "" }
-- you can play it with UI.audios[self.name]:play()
return require("components.kwik.page_audio").set(M)
