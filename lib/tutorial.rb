require "gosu"
require "pry-byebug"
require_relative "player"

class Tutorial < Gosu::Window
  def initialize
    super(640, 480)
    self.caption = "Tutorial Game"

    @background_image = Gosu::Image.new("media/40029.jpg", tileable: false)

    @player = Player.new
    @player.warp(320, 240)
  end

  def update
    # should contain all the main game logic
    @player.turn_left if Gosu.button_down? Gosu::KB_LEFT or Gosu.button_down? Gosu::GP_LEFT

    @player.turn_right if Gosu.button_down? Gosu::KB_RIGHT or Gosu.button_down? Gosu::GP_RIGHT

    @player.accelerate if Gosu.button_down? Gosu::KB_UP or Gosu.button_down? Gosu::GP_BUTTON_0
    # binding.pry
    @player.move
  end

  def draw
    # should contain code to redraw the whole scene, but no game logic
    @player.draw
    @background_image.draw(0, 0, 0)
  end

  def button_down(id)
    if id == Gosu::KB_ESCAPE
      close
    else
      super
    end
  end
end

Tutorial.new.show
