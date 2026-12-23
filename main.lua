conveyorSpeed = 150
conveyorItems = {}
Itemlist = {}
gameState = "playing"
BoxedCupCakes = 0
cupCakeGoal = 20
spawnInterval = 1.2
spawnTimer = 0
IBPressed = false
BBPressed = false

local function spawnRandom()
pick = Itemlist[love.math.random(#Itemlist)]
table.insert(conveyorItems, {
    image = pick.image,
    value = pick.value,
    x = 800,
    y = pick.y
  })
end

function love.load()
  --the items on the coneyor
  ChoCake = {
        image = love.graphics.newImage("sprites/ChocolateCupCake.png"),
        value = "cupcake",
    x = 800,
    y = 280
    }
 RedCake = {
        image = love.graphics.newImage("sprites/RedVelvetCupCake.png"),
        value = "cupcake",
    x = 950,
    y = 280
    }
 VinCake = {
        image = love.graphics.newImage("sprites/cupcake.png"),
        value = "cupcake",
    x = 1100,
    y = 280
    }
 Roach = {
        image = love.graphics.newImage("sprites/roach.png"),
        value = "rubbish",
    x = 1100,
    y = 315
    }
 Paper = {
        image = love.graphics.newImage("sprites/paper.png"),
        value = "rubbish",
    x = 1100,
    y = 300
    }

Itemlist = {
  RedCake,
  ChoCake,
  VinCake,
    Roach,
    Paper
}

pusher = love.graphics.newImage("sprites/pusher.png")
pusher:setFilter("nearest", "nearest")

binButton = love.graphics.newImage("sprites/binButton.png")
binButton:setFilter("nearest", "nearest")

iceButton = love.graphics.newImage("sprites/iceButton.png")
iceButton:setFilter("nearest", "nearest")

iceButtonUse = love.graphics.newImage("sprites/iceButtonUse.png")
iceButtonUse:setFilter("nearest", "nearest")

binButtonUse = love.graphics.newImage("sprites/binButtonUse.png")
binButtonUse:setFilter("nearest", "nearest")

IBA = {
   width = iceButton:getWidth() * 4,
    height = iceButton:getHeight() * 4,
    x =  170,
    y = 30,
    clicked = false

}

BBA = {
   width = binButton:getWidth() * 4,
    height = binButton:getHeight() * 4,
    x =  490,
    y = 30,
    clicked = false


}

convayor = { image = love.graphics.newImage("sprites/convayor.png"), quads = {}, fps = 2, time = 0 }
convayor.image:setFilter("nearest", "nearest")

for i = 0, 1 do
  convayor.quads[i + 1] = love.graphics.newQuad(i * 260, 0, 260, 64, convayor.image)
end

iceingMachine = love.graphics.newImage("sprites/IceingMachine.png")
iceingMachine:setFilter("nearest", "nearest")

iceingMachineUse = love.graphics.newImage("sprites/IceingMachineUse.png")
iceingMachineUse:setFilter("nearest", "nearest")

love.graphics.draw(iceingMachineUse, 100, 100, 0, 4, 4)

iceing = love.graphics.newImage("sprites/iceing.png")
iceing:setFilter("nearest", "nearest")

bin = love.graphics.newImage("sprites/bin.png")
bin:setFilter("nearest", "nearest")

pusherUse = love.graphics.newImage("sprites/pusherUse.png")
pusherUse:setFilter("nearest", "nearest")

smallFont = love.graphics.newFont("NiceFont/ChangaOne-Regular.ttf", 20)
bigFont = love.graphics.newFont("NiceFont/ChangaOne-Regular.ttf", 64)

winAnimation = { image = love.graphics.newImage("sprites/winAnimation.png"), quads = {}, fps = 2, time = 0 }
winAnimation.image:setFilter("nearest", "nearest")

for i = 0, 1 do
  winAnimation.quads[i + 1] = love.graphics.newQuad(i * 64, 0, 64, 80, winAnimation.image)
end

spawnRandom()

  x, y = 400, 300
end
----------------------------------------------------------------------

local convayor = { image = love.graphics.newImage("sprites/convayor.png"), quads = {}, fps = 2, time = 0 }
convayor.image:setFilter("nearest", "nearest")
for i = 0, 1 do
  convayor.quads[i + 1] = love.graphics.newQuad(i * 260, 0, 260, 64, convayor.image)
end

local function conveyorLoop(dt)
-- the items moving on the belt
for index = #conveyorItems, 1, -1 do
  local item = conveyorItems[index]
    item.fallSpeed = 150
if item.pushed then
    item.x = item.x - (70 * dt)
    item.fallSpeed = item.fallSpeed + (900 * dt)
    item.y = item.y + (item.fallSpeed * dt)
if item.y > 420 then
    table.remove(conveyorItems, index)
      if item.value == "cupcake" then
         gameState = "lost"
      break
      end
end
else
item.x = item.x - (conveyorSpeed * dt)
if item.hasIcing then
      local landingY = item.y - 10
 if item.icingY < landingY then
    item.icingY = item.icingY + (400 * dt)
    if item.icingY > landingY then
       item.icingY = landingY
       if item.value == "rubbish" then
          gameState = "lost"
        break
      end
    end
  end
end
-- remove them at the end
if item.x + (item.image:getWidth() * 2 ) < 0 then
    if item.value == "cupcake" and not item.hasIcing then
       gameState = "lost"
    end
   if item.value == "rubbish" then
       gameState = "lost"
    end
    if item.value == "cupcake" and item.hasIcing then
       BoxedCupCakes = BoxedCupCakes + 1
          if BoxedCupCakes >= cupCakeGoal then
            gameState = "win"
          end
        table.remove(conveyorItems, index)
        end
    end
end
end
end
---------------------------------------------------------------------------------------------------
function love.update(dt)
dt = math.min(dt, 0.1)
winAnimation.time = winAnimation.time + dt
if gameState ~= "playing" then
   return
end
convayor.time = convayor.time + dt
spawnTimer = spawnTimer + dt
if spawnTimer >= spawnInterval then
    spawnRandom()
    spawnTimer = spawnTimer - spawnInterval
end
conveyorLoop(dt)
end
-----------------------------------------------------------------------------------------------------
function love.draw()
---wall
love.graphics.setColor(0.7, 0.7, 0.8)
love.graphics.rectangle("fill", 0, 0, 800, 400)
--bottom
love.graphics.setColor(0.8, 0.8, 0.7)
love.graphics.rectangle("fill", 0, 400, 800, 200)
-- pusher
love.graphics.draw(pusher, 140, 80, 0, 4, 4)
--conveyor
local frame = math.floor(convayor.time * convayor.fps) % #convayor.quads + 1
love.graphics.draw(convayor.image, convayor.quads[frame],0, 370, 0, 2, 2)
local frame = math.floor(convayor.time * convayor.fps) % #convayor.quads + 1
love.graphics.draw(convayor.image, convayor.quads[frame],520, 370, 0, 2, 2)
--bin
love.graphics.draw(bin, 145, 250, 0, 4, 4)
--button for pushing
love.graphics.draw(binButton, 490, 30, 0, 4, 4)
--button for icing
if IBPressed == true then
    love.graphics.draw(iceButtonUse, 170, 30, 0, 4, 4)
else
    love.graphics.draw(iceButton, 170, 30, 0, 4, 4)
end
  if BBPressed == true then
    love.graphics.draw(binButtonUse, 490, 30, 0, 4, 4)
else
    love.graphics.draw(binButton, 490, 30, 0, 4, 4)
end
--pusher
if love.keyboard.isDown("down") or BBPressed == true then
    love.graphics.draw(pusherUse, 135, 80, 0, 4, 4)
  else

end
--conveyor items
for _, item in ipairs(conveyorItems) do
    item.image:setFilter("nearest", "nearest")
    love.graphics.draw(item.image, item.x, item.y, 0, 2, 2)
end
--icing
for _, item in ipairs(conveyorItems) do
  item.image:setFilter("nearest", "nearest")
  love.graphics.draw(item.image, item.x, item.y, 0, 2, 2)
  if item.hasIcing then
    love.graphics.draw(iceing, item.x, item.icingY - 35, 0, 2, 2)
  end
end
--icingmachine
if love.keyboard.isDown("space") or IBPressed == true then
  love.graphics.draw(iceingMachineUse, 250, 0, 0, 4, 4)
else
  love.graphics.draw(iceingMachine, 250, 0, 0, 4, 4)
end
--end card lost
if gameState == "lost" then
  love.graphics.setFont(bigFont)
  love.graphics.setColor(0.96, 0.7, 0.7, 0.8)
  love.graphics.rectangle("fill", 140, 110, 500, 400, 15)
  love.graphics.setColor(1, 1, 1)
  love.graphics.printf("YOU LOST", 140, 150, 500, "center")
  love.graphics.setColor(1, 1, 0.8)
  love.graphics.printf( BoxedCupCakes .. " / 20" .. " Boxed CupCakes",140, 220, 500, "center")
  love.graphics.setColor(1, 1, 1)
  love.graphics.printf("Press R to play again", 140, 350, 500, "center")

  end
--end win
if gameState == "win" then
  love.graphics.setFont(bigFont)
  love.graphics.setColor(0.78, 0.96, 0.7, 0.8)
  love.graphics.rectangle("fill", 140, 110, 500, 400, 15)
  love.graphics.setColor(1, 1, 1)
  love.graphics.printf("YOU Win", 140, 160, 500, "center")
  love.graphics.setColor(0.92, 0.9, 0.98)
  love.graphics.printf("Press R to play again", 140, 270, 500, "center")
  love.graphics.setColor(1, 1, 1)
  local frame = math.floor(winAnimation.time * winAnimation.fps) % #winAnimation.quads + 1
  love.graphics.draw(winAnimation.image, winAnimation.quads[frame], 480, 340, 0, 2, 2)
  local frame = (math.floor(winAnimation.time * winAnimation.fps) + 1) % #winAnimation.quads + 1
  love.graphics.draw(winAnimation.image, winAnimation.quads[frame], 180, 340, 0, 2, 2)
  end
-- score
  love.graphics.setColor(0.78, 0.7, 0.96)
  love.graphics.rectangle("fill", 10, 20, 240, 45, 15)
  love.graphics.setFont(smallFont)
  love.graphics.setColor(1, 1, 1)
  love.graphics.print("Boxed Cupcakes: " .. BoxedCupCakes .. " / " .. 20, 20, 30, 0, 1)

end
-----------------------------------------------------------------------------------------------------
function love.keypressed(key)

if key == "down" then
    for _, item in ipairs(conveyorItems) do
      if not item.pushed and item.x >= 230 and item.x <= 390 then
           item.pushed = true
        item.fallSpeed = 150
        break
      end
    end
  end

if key == "r" then
    gameState = "playing"
    BoxedCupCakes = 0
    spawnTimer = 0
    conveyorItems = {}
    spawnRandom()

  end


  if key == "space" then
    for _, item in ipairs(conveyorItems) do
        if not item.hasIcing and item.x >= 230 and item.x <= 390 then
        item.hasIcing = true
        item.icingY = 200
        break
      end
    end
   end
  end

function love.mousepressed(x, y, button)
    if button == 1 then
       if x >= IBA.x and x <= IBA.x + IBA.width and
           y >= IBA.y and y <= IBA.y + IBA.height then
            IBPressed = true

            for _, item in ipairs(conveyorItems) do
                if not item.hasIcing and item.x >= 230 and item.x <= 400 then
                    item.hasIcing = true
                    item.icingY = 200

                    break
                end
            end
        end
  end


   if x >= BBA.x and x <= BBA.x + BBA.width and
           y >= BBA.y and y <= BBA.y + BBA.height then
            for _, item in ipairs(conveyorItems) do
             BBPressed = true

                if not item.pushed and item.x >= 230 and item.x <= 390 then
                    item.pushed = true
                    item.fallSpeed = 150
                    break
                end
            end
        end

function love.mousereleased(x, y, button)
    if button == 1 then
       IBPressed = false
         BBPressed = false
    end
end

end


--[[ I made  a few spelling  mistakes but i think it'd be a hassle to fix
and i dont think the mistakes are too confuseing]]
