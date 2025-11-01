require "gosu"

class Tutorial < Gosu::Window
  def initialize
    super(640, 480)
    self.caption = "Tutorial Game"
  end

  def update
    # should contain all the main game logic
  end

  def draw
    # should contain code to redraw the whole scene, but no game logic
  end
end

Tutorial.new.show
