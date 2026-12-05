function love.load()
  local screenWidth = love.graphics.getWidth()
  local screenHeight = love.graphics.getHeight()
  local wallWidth = 20

  Ceiling = {
    xposition = 0,
    yposition = 0,
    width = screenWidth,
    height = 28,
  }
  Ground = {
    xposition = 0,
    yposition = screenHeight - 40,
    width = screenWidth,
    height = 40
  }
  Grass = {
    xposition = 0,
    yposition = Ground.yposition - 12,
    width = screenWidth,
    height = 12
  }
  LeftWall = {
    xposition = 0,
    yposition = Ceiling.height,
    width = wallWidth,
    height = screenHeight - Ceiling.height -Grass.height - Ground.height
  }
  RightWall = {
    xposition = screenWidth - wallWidth,
    yposition = Ceiling.height,
    width = wallWidth,
    height =screenHeight - Ceiling.height - Grass.height - Ground.height
  }

  local blockWidth = 25
  local blockHeight = 25
  Block = {
    xposition = (screenWidth / 2 )- (blockWidth / 2),
    yposition = (screenHeight / 2) - (blockHeight / 2),
    width = blockWidth,
    height = blockHeight,
    dx = 200,
    dy = 250
  }

  local userBlockWidth = 100
  local userBlockHeight = 25

  UserBlock = {
    xposition = (screenWidth / 2) - (userBlockWidth / 2 ),
    yposition = Grass.yposition - userBlockHeight - 45,
    width = userBlockWidth,
    height = userBlockHeight
  }

  CurrentScore = 0
end

function love.update(dt)

end


function love.draw()
  -- Sky(Ceiling)
  love.graphics.setColor(0, 0, 0.58, 1)
  love.graphics.rectangle("fill", Ceiling.xposition, Ceiling.yposition, Ceiling.width, Ceiling.height)
-- Grass
  love.graphics.setColor(0, 0.8, 0, 1)
  love.graphics.rectangle("fill", Grass.xposition, Grass.yposition, Grass.width, Grass.height)
-- Ground
  love.graphics.setColor(0.55, 0.27, 0.07, 1)
  love.graphics.rectangle("fill", Ground.xposition, Ground.yposition, Ground.width, Ground.height)
-- Walls
  love.graphics.setColor(0.76, 0.60, 0.42, 1)
  love.graphics.rectangle("fill", LeftWall.xposition, LeftWall.yposition, LeftWall.width, LeftWall.height)
  love.graphics.rectangle("fill", RightWall.xposition,RightWall.yposition, RightWall.width, RightWall.height)

  -- Block
  love.graphics.setColor(0.55, 0.27, 0.07, 1)
  love.graphics.rectangle("fill", Block.xposition, Block.yposition, Block.width, Block.height)


  love.graphics.setColor(0.75, 0.57, 0.57, 1)
  love.graphics.rectangle("fill", UserBlock.xposition, UserBlock.yposition, UserBlock.width, UserBlock.height)
end