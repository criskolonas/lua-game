local anim8 = require "anim8"


---@class Player
---@field name string
---@field posX number
---@field posY number
---@field speed number
---@field sprite any
---@field grid table
---@field animations table
---@field state table

local Player = {}
Player.__index = Player

---@return Player
function Player.new(x, y, name, speed)
    local self = setmetatable({}, Player)

    self.posX = x
    self.posY = y
    self.name = name
    self.speed = speed
    self.sprite = love.graphics.newImage('/sprites/player-sheet.png')
    self.grid = anim8.newGrid (12,18, self.sprite:getWidth(), self.sprite:getHeight())
    self.animations = {
    ["down"] = anim8.newAnimation(self.grid('1-4', 1),0.2),
    ["left"] = anim8.newAnimation(self.grid('1-4', 2),0.2),
    ["right"] = anim8.newAnimation(self.grid('1-4', 3),0.2),
    ["up"] = anim8.newAnimation(self.grid('1-4', 4),0.2)
    }
    self.state = {
        ["currentAnimation"] = self.animations["down"]
    }

   return self
end

function Player:update(dt)
    self.state.currentAnimation:update(dt)
end

---@param dx number
---@param dy number
---@param direction string
function Player:move(dx, dy, direction)
    self.posX = self.posX + dx
    self.posY = self.posY + dy
    self.state["currentAnimation"] = self.animations[direction]
    self.speed = self.speed
end

return Player