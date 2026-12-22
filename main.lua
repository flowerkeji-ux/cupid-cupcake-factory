

conveyorSpeed = 150

conveyorItems = {}

Itemlist = {}

BoxedCupCakes = 0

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


local convayor = { image = love.graphics.newImage("sprites/convayor.png"), quads = {}, fps = 2, time = 0 }
convayor.image:setFilter("nearest", "nearest")
for i = 0, 1 do
  convayor.quads[i + 1] = love.graphics.newQuad(i * 260, 0, 260, 64, convayor.image)
end


 --[[convayor = love.graphics.newImage("sprites/convayor.png")
convayor:setFilter("nearest", "nearest")]]

iceingMachine = love.graphics.newImage("sprites/IceingMachine.png")
iceingMachine:setFilter("nearest", "nearest")

iceingMachineUse = love.graphics.newImage("sprites/IceingMachineUse.png")
iceingMachineUse:setFilter("nearest", "nearest")

love.graphics.draw(iceingMachineUse, 100, 100, 0, 4, 4) -- x, y, rotation, scale x, scale y


  iceing = love.graphics.newImage("sprites/iceing.png")
  iceing:setFilter("nearest", "nearest")


 bin = love.graphics.newImage("sprites/bin.png")
bin:setFilter("nearest", "nearest")

pusherUse = love.graphics.newImage("sprites/pusherUse.png")
pusherUse:setFilter("nearest", "nearest")


spawnRandom()

  x, y = 400, 300
end
local spawnInterval = 1.2
local spawnTimer = 0


local convayor = { image = love.graphics.newImage("sprites/convayor.png"), quads = {}, fps = 2, time = 0 }
convayor.image:setFilter("nearest", "nearest")
for i = 0, 1 do
  convayor.quads[i + 1] = love.graphics.newQuad(i * 260, 0, 260, 64, convayor.image)
end


local function conveyorLoop(dt)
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
        print("looser")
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
        print("")
        break
      end
            end

        end

    end

  if item.x + (item.image:getWidth() * 2 ) < 0 then
            table.remove(conveyorItems, index)
        end
    end
end
end





function love.update(dt)
   dt = math.min(dt, 0.1)

convayor.time = convayor.time + dt



 spawnTimer = spawnTimer + dt
  if spawnTimer >= spawnInterval then
    spawnRandom()
    spawnTimer = spawnTimer - spawnInterval
  end




  conveyorLoop(dt)

end

function love.draw()

---wall
  love.graphics.setColor(0.7, 0.7, 0.8)
  love.graphics.rectangle("fill", 0, 0, 800, 400)

--bottom
love.graphics.setColor(0.8, 0.8, 0.7)
love.graphics.rectangle("fill", 0, 400, 800, 200)

-- pusher
love.graphics.draw(pusher, 140, 80, 0, 4, 4) -- x, y, rotation, scale x, scale y





  --convayor
--[[love.graphics.draw(convayor, 0, 370, 0, 2, 2)
love.graphics.draw(convayor, 520, 370, 0, 2, 2)
  ]]
local frame = math.floor(convayor.time * convayor.fps) % #convayor.quads + 1
love.graphics.draw(convayor.image, convayor.quads[frame],0, 370, 0, 2, 2)

local frame = math.floor(convayor.time * convayor.fps) % #convayor.quads + 1
love.graphics.draw(convayor.image, convayor.quads[frame],520, 370, 0, 2, 2)




--bin
  love.graphics.draw(bin, 145, 250, 0, 4, 4)

  love.graphics.setColor(1, 1, 1)
  love.graphics.print("", 10, 10)


--pusher

  if love.keyboard.isDown("down") then
love.graphics.draw(pusherUse, 135, 80, 0, 4, 4)
else

  end


--conveyor items
 for _, item in ipairs(conveyorItems) do
    item.image:setFilter("nearest", "nearest")
    love.graphics.draw(item.image, item.x, item.y, 0, 2, 2)
  end

    --iceing
for _, item in ipairs(conveyorItems) do
  item.image:setFilter("nearest", "nearest")
  love.graphics.draw(item.image, item.x, item.y, 0, 2, 2)
  if item.hasIcing then
    love.graphics.draw(iceing, item.x, item.icingY - 35, 0, 2, 2)
  end
end




  --iceingmachine
  if love.keyboard.isDown("space") then
  love.graphics.draw(iceingMachineUse, 250, 0, 0, 4, 4)
else
  love.graphics.draw(iceingMachine, 250, 0, 0, 4, 4)
end


end

function love.keypressed(key)

if key == "down" then
    for _, item in ipairs(conveyorItems) do
      if not item.pushed and item.x >= 250 and item.x <= 390 then
           item.pushed = true
        item.fallSpeed = 150
        break
      end
    end
  end




  if key == "space" then

    for _, item in ipairs(conveyorItems) do
        if not item.hasIcing and item.x >= 230 and item.x <= 370 then
        item.hasIcing = true
        item.icingY = 200
        break
      end
    end
   end



  if key == "escape" then
    love.event.quit()
  end
  end
