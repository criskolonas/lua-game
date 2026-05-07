local lick = require "lick"
local Player = require "player"
lick.reset = false


function love.load()
    p1 = Player.new(0,0, "player1",400)
    love.graphics.setDefaultFilter("nearest","nearest")
end

function love.update(dt)
    if love.keyboard.isDown("right") then
        p1:move(p1.speed * dt, 0, "right")
    end
    if love.keyboard.isDown("left") then
        p1:move(-p1.speed * dt, 0, "left")
    end
    if love.keyboard.isDown("up") then
        p1:move(0, -p1.speed * dt, "up")
    end
    if love.keyboard.isDown("down") then
        p1:move(0, p1.speed * dt,"down")
    end

    p1:update(dt)
end

function love.draw()
    love.graphics.print(p1.name,p1.posX,p1.posY)
    p1.state.currentAnimation:draw(p1.sprite,p1.posX,p1.posY,nil,4)


end