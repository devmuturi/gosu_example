require "gosu"

class Tutorial < Gosu::Window
  def initialize
    super(640, 480)
    self.caption = "Tutorial Game"

    @background_image = Gosu::Image.new("media/40029.jpg", tileable: false)
  end

  def update
    # should contain all the main game logic
  end

  def draw
    # should contain code to redraw the whole scene, but no game logic
    @background_image.draw(0, 0, 0)
  end
end

Tutorial.new.show
