function love.load()


  ChoCake = {
        image = love.graphics.newImage("sprites/ChocolateCupCake.png"),
        value = cupcake
    }
 RedCake = {
        image = love.graphics.newImage("sprites/RedVelvetCupCake.png"),
        value = cupcake
    }
 VinCake = {
        image = love.graphics.newImage("sprites/cupcake.png.png"),
        value = cupcake
    }



  convayor = love.graphics.newImage("sprites/convayor.png")
convayor:setFilter("nearest", "nearest")

iceingMachine = love.graphics.newImage("sprites/IceingMachine.png")
iceingMachine:setFilter("nearest", "nearest")

iceingMachineUse = love.graphics.newImage("sprites/IceingMachineUse.png")
iceingMachineUse:setFilter("nearest", "nearest")

love.graphics.draw(iceingMachineUse, 100, 100, 0, 4, 4) -- x, y, rotation, scale x, scale y

 bin = love.graphics.newImage("sprites/bin.png")
bin:setFilter("nearest", "nearest")




  -- Runs once when the game starts.
  x, y = 400, 300
end

local conveyorItems = {
  RedCake,
  ChoCake,
  VinCake
}


local function conveyorLoop(dt)
    for index, item in ipairs(conveyorItems) do


    item.x = item.x - (conveyorSpeed * dt)

  if item.x + (item.width or 0) < 0 then
            table.remove(conveyorItems, index)
        end
    end
end






function love.update(dt)


  -- Runs every frame. dt is the time since the last frame, in seconds.
  local speed = 200
  if love.keyboard.isDown("left") then x = x - speed * dt end
  if love.keyboard.isDown("right") then x = x + speed * dt end
  if love.keyboard.isDown("up") then y = y - speed * dt end
  if love.keyboard.isDown("down") then y = y + speed * dt end
end

function love.draw()

---wall
  love.graphics.setColor(0.7, 0.7, 0.8)
  love.graphics.rectangle("fill", 0, 0, 800, 400)

--bottom
love.graphics.setColor(0.8, 0.8, 0.7)
love.graphics.rectangle("fill", 0, 400, 800, 200)

  --convayor
love.graphics.draw(convayor, 0, 370, 0, 2, 2)
love.graphics.draw(convayor, 520, 370, 0, 2, 2)

  --iceingmachine
love.graphics.draw(iceingMachineUse, 250, 0, 0, 4, 4)
--love.graphics.draw(iceingMachine,  250, 0, 0, 4, 4)

--bin
  love.graphics.draw(bin, 145, 250, 0, 4, 4)

  love.graphics.setColor(1, 1, 1)
  love.graphics.print("", 10, 10)

end

function love.keypressed(key)

  if key == "r" then
   print("yippee")
  end


  if key == "escape" then
    love.event.quit()
  end
end
