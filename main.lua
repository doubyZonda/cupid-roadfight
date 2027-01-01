local p1 = {}
local p2 = {}
local bg
local menuBg

local stat = "menu"
local titleFont
local menuFont
local startBtn= {}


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
  else
  love.graphics.draw(bg,0,0,0,3.2,2.4)
  love.graphics.draw(p1.img, p1.x, p1.y,0, p1.scale, p1.scale)
  love.graphics.draw(p2.img, p2.x, p2.y, 0, p2.scale, p2.scale)
  end
end

function love.update(dt)
  if stat == "play" then
  if p1.x > 400 then p1.x = p1.x - 150 * dt end
  if p1.y < 200 then p1.y = p1.y + 150 * dt end
  if p2.x < 200 then p2.x = p2.x + 150 * dt end
  if p2.y > 200 then p2.y = p2.y - 150 * dt end
  end
end


function love.mousepressed(x, y, button)
if stat == "menu" and button == 1 then
    if x >= 280 and x <= 590 and y >= 310 and y <= 370 then
      stat = "play"
    if 
    end
  end
end




