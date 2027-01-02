local p1 = {}
local p2 = {}
local bg
local menuBg
local menuMusic
local stat = "menu"
local scene = "walk"
local ask_talk
local fight_talk
local love_talk
local ignore_talk
local currentVoice
local bobTimer = 0
local titleFont
local menuFont
local startBtn= {}
local descFont
local controlsBg
local fightMusic
local dialogueText = ""
local turn = "player"
local botTimer = 0
local battleMsg = "YOUR TURN MAKE A MOVE"
local reject_talk
local talkSuccess = false
local love_win_talk

function love.load()
  bg = love.graphics.newImage("assets/background.png")
  p1.img = love.graphics.newImage("assets/player1.png")
  p2.img = love.graphics.newImage("assets/player2.png")
  ask_talk = love.audio.newSource("assets/ask_talk.mp3", "static")
  love_talk = love.audio.newSource("assets/love_talk.mp3", "static")
  ignore_talk = love.audio.newSource("assets/ignore_talk.mp3", "static")
  fight_talk = love.audio.newSource("assets/fight_talk.mp3", "static")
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
  menuMusic = love.audio.newSource("assets/music_1.mp3", "static")
  menuMusic:setLooping(true)
  fightMusic = love.audio.newSource("assets/music_2.mp3", "static")
  fightMusic:setLooping(true)
  descFont = love.graphics.newFont("assets/font.ttf", 24)
  descFont:setFilter("nearest", "nearest")
  controlsBg = love.graphics.newImage("assets/controls.png")
  reject_talk = love.audio.newSource("assets/reject_talk.mp3", "static")
  love_win_talk = love.audio.newSource("assets/1%.mp3", "static")
  p1.hp = 100
  p1.maxHp = 100
  p2.hp = 100
  p2.maxHp = 100
  p2.mana = 20
  p2.maxMana = 100
  math.randomseed(os.time())
  p1.mana = 20
  p1.maxMana = 100
end

function love.draw()
  love.graphics.setColor(1, 1, 1)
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
    if scene == "ask" then
      love.graphics.setColor(0, 0, 0, 0.8)
      love.graphics.rectangle("fill", 80, 400, 650 , 150, 10)
      love.graphics.setColor(1,1,1)
      love.graphics.rectangle("line", 80, 400, 650, 150, 10)
      love.graphics.setFont(descFont)
      love.graphics.printf(dialogueText, 100, 400, 600, "left")
      love.graphics.setFont(menuFont)
      love.graphics.printf("FIGHT", 80, 500, 200, "center")
      love.graphics.printf("TALK", 300, 500, 200, "center")
      love.graphics.printf("IGNORE", 500, 500, 200, "center")
    elseif scene == "ignore" or scene == "reply" or scene == "talk_say" or scene == "talk_win" or scene == "talk_reject" then
      love.graphics.setColor(0,0,0,0.8)
      love.graphics.rectangle("fill", 80, 430, 650, 120, 10)
      love.graphics.setColor(1,1,1)
      love.graphics.rectangle("line", 80, 430, 650, 120, 10)
      love.graphics.setFont(menuFont)
      love.graphics.printf(dialogueText, 100, 470, 600, "center")
    elseif scene == "fight" then
      love.graphics.setColor(0,0,0,0.85)
      love.graphics.rectangle("fill", 50, 400, 700, 160, 10)
      love.graphics.setColor(1, 1, 1)
      love.graphics.rectangle("line", 50, 400, 700, 160, 10)
      love.graphics.setFont(descFont)
      love.graphics.printf(battleMsg, 70, 425, 650, "center")
      if turn == "player" then
        love.graphics.setFont(menuFont)
        love.graphics.printf("ATTACK", 80, 500, 200, "center")
        love.graphics.printf("SKILL", 300 , 500, 200, "center")
        love.graphics.printf("DEFENSE", 520, 500, 200, "center")
      end 
    elseif scene == "win" then
      love.graphics.setColor(0, 0, 0, 0.85)
      love.graphics.rectangle("fill", 80, 400, 650, 150, 10)
      love.graphics.setColor(1,0.4,0.7)
      love.graphics.rectangle("line", 80, 400, 650, 150, 10)
      love.graphics.setFont(menuFont)
      love.graphics.printf("1% MIRACLE, YOU FOUND THE LOVE OF YOUR LIFE", 100, 450, 600, "center")

      end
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
      if scene == "walk" then
  if p1.x > 400 then p1.x = p1.x - 150 * dt end
  if p1.y < 200 then p1.y = p1.y + 150 * dt end
  if p2.x < 200 then p2.x = p2.x + 150 * dt end
  if p2.y > 200 then p2.y = p2.y - 150 * dt end

  if p1.x <= 400 and p1.y >= 200 and p2.x >= 200 and p2.y <= 200 then
    scene = "ask"
    dialogueText = "WHAT DO YOU WANT?"
    currentVoice = ask_talk
    currentVoice:play()
end
elseif scene == "ask" then
  if currentVoice and currentVoice:isPlaying() then
    bobTimer = bobTimer + dt
    p2.y = 200 + math.sin(bobTimer * 18) * 6
  else
      p2.y = 200
  end
elseif scene == "reply" then
  if currentVoice and currentVoice:isPlaying() then
    bobTimer = bobTimer + dt
    p2.y = 200 + math.sin(bobTimer * 18) * 6
  else
    p2.y = 200
    scene = "fight"
  end
    elseif scene == "ignore" then
      if currentVoice and currentVoice:isPlaying() then
        bobTimer = bobTimer + dt
        p1.y = 200 + math.sin(bobTimer * 18) * 6
      else
        p1.y = 200
        bobTimer = 0
        dialogueText = "DON'T IGNORE ME LET'S FIGHT"
        currentVoice = fight_talk
        currentVoice:play()
        scene = "reply"
      end
    elseif scene == "talk_say" then 
      if currentVoice and currentVoice:isPlaying() then
        bobTimer = bobTimer + dt 
        p1.y = 200 + math.sin(bobTimer * 18) * 6
      else 
        p1.y = 200
        bobTimer = 0
        if talkSuccess then 
          dialogueText = "WAIT... I DO LOVE YOU"
          currentVoice = love_win_talk 
          currentVoice:play()
          scene = "talk_win"
        else
          dialogueText = "AND I DO NOT. NOW FIGHT ME"
          battleMsg = "YOU TRIED TO TALK BUT IF FAILED, NOW FACE CONSEQUENCES"
          currentVoice = reject_talk
          currentVoice:play()
          scene = "talk_reject"
        end
      end

    elseif scene == "talk_win" then
      if currentVoice and currentVoice:isPlaying() then
        bobTimer = bobTimer + dt
        p1.y = 200 + math.sin(bobTimer * 18) * 6
      else 
        p1.y = 200
        scene = "win"
      end
    elseif scene == "talk_reject" then
      if currentVoice and currentVoice:isPlaying() then
        bobTimer = bobTimer + dt 
        p1.y = 200 + math.sin(bobTimer * 18) * 6
      else 
        p1.y = 200
        scene = "fight"
      end
      
    elseif scene == "fight" then
      if turn == "bot" then
        botTimer = botTimer + dt
        if botTimer >= 1.2 then
          botTimer = 0
          local dmg = 15
          if p2.defending then
            dmg = math.floor(dmg * 0.85) -- absorbing 15% of the dammage
        p2.defending = false
          end
          p2.hp = math.max(0, p2.hp - dmg)
          battleMsg = "OPPONENT HIT YOU AND CAUSED " .. dmg .. " DAMAGE"
          turn = "player"
end
end
end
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
    elseif stat == "play" and scene == "ask" then
      if x >= 80 and x <= 290 and y >= 475 and y <= 530 then
        if currentVoice then currentVoice:stop() end
        bobTimer = 0
        dialogueText = "LET'S FIGHT"
        currentVoice = fight_talk
        currentVoice:play()
        scene = "reply"
      elseif x >= 300 and x <=500 and y >= 475 and y <= 530 then
        if currentVoice then currentVoice:stop() end
        bobTimer = 0
        dialogueText = "WAIT... I DO LOVE YOU"
        currentVoice= love_talk
        currentVoice:play()
        talkSuccess = (math.random(1, 100) == 1)
        scene = "talk_say"
          elseif x >= 500 and x <= 700 and y >= 480 and y <= 530 then
            if currentVoice then currentVoice:stop() end
            bobTimer = 0
            dialogueText = "..."
            currentVoice = ignore_talk
            currentVoice:play()
            scene = "ignore"
          end
        elseif stat == "play" and scene == "fight" and turn == "player" then
          if x >= 80 and x <= 280 and y >= 480 and y <= 540 then
            p1.hp = math.max(0, p1.hp - 15)
            battleMsg = "YOU DEALT 15 DAMAGE FOR YOUR OPPONENT"
            turn = "bot"
          elseif x >= 300 and x <= 500 and y >= 480 and y <= 540 then
            if p2.mana >= 50 then
             p2.mana = p2.mana - 50
              p1.hp = math.max(0, p1.hp - 35)
              battleMsg = "POWERFUL HIT, 35 DAMAGE DEALT"
              turn = "bot"
            else
            battleMsg = "NOT ENOUGH MANA NEED 50"
            end
          elseif x >= 520 and x <= 720 and y >= 480 and y <= 540 then
            p2.mana = math.min(p2.maxMana, p2.mana + 15)
            p2.defending = true
            battleMsg = "DEFENSE, +15 MANA & -30% DAMAGE"
            turn = "bot"
end
end
end
end

