function love.load()
  ScreenWidth = love.graphics.getWidth()
  ScreenHeight = love.graphics.getHeight()
  local wallWidth = 20

  Ceiling = {
    xposition = 0,
    yposition = 0,
    width = ScreenWidth,
    height = 28,
  }
  Ground = {
    xposition = 0,
    yposition = ScreenHeight - 40,
    width = ScreenWidth,
    height = 40
  }
  Grass = {
    xposition = 0,
    yposition = Ground.yposition - 12,
    width = ScreenWidth,
    height = 12
  }
  LeftWall = {
    xposition = 0,
    yposition = Ceiling.height,
    width = wallWidth,
    height = ScreenHeight - Ceiling.height - Grass.height - Ground.height
  }
  RightWall = {
    xposition = ScreenWidth - wallWidth,
    yposition = Ceiling.height,
    width = wallWidth,
    height = ScreenHeight - Ceiling.height - Grass.height - Ground.height
  }

  local blockWidth = 25
  local blockHeight = 25
  Block = {
    xposition = (ScreenWidth / 2) - (blockWidth / 2),
    yposition = (ScreenHeight / 2) - (blockHeight / 2),
    width = blockWidth,
    height = blockHeight,
    xvelocity = 200,
    yvelocity = 250
  }

  local userBlockWidth = 100
  local userBlockHeight = 25
  UserBlock = {
    xposition = (ScreenWidth / 2) - (userBlockWidth / 2),
    yposition = Grass.yposition - userBlockHeight - 45,
    width = userBlockWidth,
    height = userBlockHeight,
    dx = 300,
  }

  CurrentScore = 0
end

function CheckCollision(a, b)
  return a.xposition < b.xposition + b.width and
         b.xposition < a.xposition + a.width and
         a.yposition < b.yposition + b.height and
         b.yposition < a.yposition + a.height
end

function love.update(dt)
  -- Block Logic
  Block.xposition = Block.xposition + Block.xvelocity * dt
  Block.yposition = Block.yposition + Block.yvelocity * dt

  -- Bounce off LeftWall and RightWall
  if Block.xposition <= LeftWall.width then
    Block.xposition = LeftWall.width
    Block.xvelocity = -Block.xvelocity
  elseif Block.xposition + Block.width >= RightWall.xposition then
    Block.xposition = RightWall.xposition - Block.width
    Block.xvelocity = -Block.xvelocity
  end

  -- Bounce off Ceiling and Grass
  if Block.yposition <= Ceiling.height then
    Block.yposition = Ceiling.height
    Block.yvelocity = -Block.yvelocity
  elseif Block.yposition + Block.height >= Grass.yposition then
    Block.yposition = Grass.yposition - Block.height
    Block.yvelocity = -Block.yvelocity * 1.05
    CurrentScore = 0
  end

  -- Collision Program (Block vs UserBlock)
  if CheckCollision(Block, UserBlock) and Block.yvelocity > 0 then
    Block.yposition = UserBlock.yposition - Block.height
    Block.yvelocity = -Block.yvelocity * 1.05
    CurrentScore = CurrentScore + 1
  end

  -- Controls for the bar
  if love.keyboard.isDown("left", "l") then
    UserBlock.xposition = math.max(LeftWall.width, UserBlock.xposition - UserBlock.dx * dt)
  end

  if love.keyboard.isDown("right", "r") then
    UserBlock.xposition = math.min(RightWall.xposition - UserBlock.width, UserBlock.xposition + UserBlock.dx * dt)
  end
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
  love.graphics.rectangle("fill", RightWall.xposition, RightWall.yposition, RightWall.width, RightWall.height)

  -- Block
  love.graphics.setColor(0.55, 0.27, 0.07, 1)
  love.graphics.rectangle("fill", Block.xposition, Block.yposition, Block.width, Block.height)

  -- UserBlock
  love.graphics.setColor(0.75, 0.57, 0.57, 1)
  love.graphics.rectangle("fill", UserBlock.xposition, UserBlock.yposition, UserBlock.width, UserBlock.height)

  -- Score Display
  love.graphics.setColor(1, 1, 1, 1)
  love.graphics.print("Score: " .. CurrentScore, LeftWall.width + 10, 8)
end
