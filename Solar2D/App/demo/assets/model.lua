local M = {
  audios = {
    {
      name = "Crickets.wav",
      path = "audios/short",
      links = {
        { page = "audio" },
      },
    },
    {
      name = "Thunder.wav",
      path = "audios/short",
      links = {
        { page = "audio" },
      },
    },
    {
      name = "Gentle-Rain.mp3",
      path = "audios/long",
      links = {
        { page = "audio" },
      },
    },
    {
      name = "Tranquility.mp3",
      path = "audios/long",
      links = {
        { page = "audio" },
      },
    },
    {
      name = "alphabet.mp3",
      path = "audios/sync",
      links = {
        { page = "syncText" },
      },
    },
  },
  syncs = {
    {
      name = "alphabet.mp3",
      path = "audios/sync",
      links = {
        { page = "syncText", layers = { "readMe" } },
      },
    },
  },
  videos = {
    {
      name = "kwikplanet.mp4",
      path = "videos/myvideo",
      links = {
        { page = "video", layers = { "rect_0" } },
      },
    },
  },
  particles = {
    {
      name = "particleTest.lua",
      path = "particles",
      links = {
        { page = "particles", layers = { "rect_0" } },
      },
    },
  },
  sprites = {
    {
      name = "uma.png",
      path = "sprites",
      sheetInfo = "sprites/uma.lua",
      links = {
        { page = "sprites", layers = { "rect_0" } },
      },
    },
  },
}
return M
