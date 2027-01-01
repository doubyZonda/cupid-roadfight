local p1 = {}
local p2 = {}
local bg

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
end

function love.draw()
  love.graphics.draw(bg,0,0,0,3.2,2.4)
  love.graphics.draw(p1.img, p1.x, p1.y,0, p1.scale, p1.scale)
  love.graphics.draw(p2.img, p2.x, p2.y, 0, p2.scale, p2.scale)
end


function love.update(dt)
  if p1.x > 400 then
    p1.x = p1.x - 150 * dt
  end
  if p1.y < 200 then
    p1.y = p1.y + 150 * dt
  end
  if p2.x < 200 then
    p2.x = p2.x + 150 * dt
  end
  if p2.y > 200 then
    p2.y = p2.y - 150 * dt
  end
end


