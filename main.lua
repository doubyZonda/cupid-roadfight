local p1 = {}
local p2 = {}
local bg
local menuBg
local menuMusic
local stat = "menu"
local titleFont
local menuFont
local startBtn= {}
local descFont
local controlsBg
local fightMusic


function love.load()
  bg = love.graphics.newImage("assets/background.png")
  p1.img = love.graphics.newImage("assets/player1.png")
  p2.img = love.graphics.newImage("assets/player2.png")
  p1.scale = 3
  p2.scale = 3
  p2.x = 0
  p2.y = 400
  p1.x = 650
  p1.y = 0
  p1.speed = 200
  p2.speed = 200
  p1.targetx = 400
  p2.targetx = 200
  titleFont = love.graphics.newFont("assets/font.ttf", 64)
  menuFont = love.graphics.newFont("assets/font.ttf", 32)
  menuBg = love.graphics.newImage("assets/menu.png")
  startBtn.w = 200
  startBtn.h = 60
  startBtn.x = (love.graphics.getWidth() - startBtn.w) / 2
  startBtn.y = 280
  menuMusic = love.audio.newSource("assets/music_1.mp3", "stream")
  menuMusic:setLooping(true)
  fightMusic = love.audio.newSource("assets/music_2.mp3", "stream")
  fightMusic:setLooping(true)
  descFont = love.graphics.newFont("assets/font.ttf", 24)
  descFont:setFilter("nearest", "nearest")
  controlsBg = love.graphics.newImage("assets/controls.png")

end

function love.draw()

  if stat == "menu" then
    love.graphics.draw(menuBg, 0 , 0 )
    love.graphics.setFont(titleFont)
    love.graphics.printf("ROADS FIGHT", 0 , 100, 820, "center")
    love.graphics.setFont(menuFont)
    love.graphics.printf("START", 0, 330, 850, "center")
    love.graphics.printf("CONTROLS", 0, 407, 850, "center")
    love.graphics.printf("QUIT", 0, 480, 850, "center")
  elseif stat == "controls" then
    love.graphics.draw(controlsBg, 0 , 0)
    love.graphics.printf("ATTACK: DEALS DAMAGE TO YOUR OPPONENT", 50, 150, 700, "left")
    love.graphics.printf("SKILL: USE YOUR POWERFUL HIT AND CONSUME 50 MANA", 50, 220, 700, "left")
    love.graphics.printf("DEFENSE: GET 15 MANA AND ABSORB 15% OF YOUR OPPONENT DAMAGE", 50, 300, 700, "left")
    love.graphics.printf("TALK: 1% CHANCE THAT YOU CAN FIND THE LOVE OF YOUR LIFE", 50 , 379, 700, "left")
    love.graphics.setFont(menuFont)
    love.graphics.printf("BACK", 0, 500, 800, "center")

  else
  love.graphics.draw(bg,0,0,0, 1.2,2)
  love.graphics.draw(p1.img, p1.x, p1.y,0, p1.scale, p1.scale)
  love.graphics.draw(p2.img, p2.x, p2.y, 0, p2.scale, p2.scale)
  end
end

function love.update(dt)
  if stat == "menu" or stat == "controls" then
  if not menuMusic:isPlaying() then
      menuMusic:play()
    end
  elseif stat == "play" then
    menuMusic:stop()
    if not fightMusic:isPlaying() then
      fightMusic:play()
    end

  if p1.x > 400 then p1.x = p1.x - 150 * dt end
  if p1.y < 200 then p1.y = p1.y + 150 * dt end
  if p2.x < 200 then p2.x = p2.x + 150 * dt end
  if p2.y > 200 then p2.y = p2.y - 150 * dt end
  end
end


function love.mousepressed(x, y, button)
if button == 1 then
  if stat == "menu" then
    if x >= 280 and x <= 590 and y >= 310 and y <= 370 then
      stat = "play"
    end

      if x >= 280 and x <= 590 and y >= 380 and y <= 450 then
        stat = "controls"
      end

      if x >= 280 and x <= 590 and y >= 460 and y <= 540 then
        love.event.quit()
      end

    elseif stat == "controls" then
      if x >= 300 and x <= 500 and y >= 480 and y <=540 then
        stat = "menu"
      end
    end
  end
end





