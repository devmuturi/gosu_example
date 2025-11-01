require "gosu"
require "pry-byebug"
require_relative "player"
require_relative "star"
require_relative "zorder_helper"

# Tutorial is the main game window for the Gosu game.
class Tutorial < Gosu::Window
  def initialize
    super(640, 480)
    self.caption = "Tutorial Game"

    @background_image = Gosu::Image.new("media/space.png", tileable: false)

    @player = Player.new
    @player.warp(320, 240)

    @star_anim = Gosu::Image.load_tiles("media/star.png", 25, 25)
    @stars = []
  end

  def update
    # should contain all the main game logic
    @player.turn_left if Gosu.button_down? Gosu::KB_LEFT or Gosu.button_down? Gosu::GP_LEFT

    @player.turn_right if Gosu.button_down? Gosu::KB_RIGHT or Gosu.button_down? Gosu::GP_RIGHT

    @player.accelerate if Gosu.button_down? Gosu::KB_UP or Gosu.button_down? Gosu::GP_BUTTON_0
    # binding.pry
    @player.move
    @player.collect_stars(@stars)

    return unless (rand(100) < 4) && (@stars.size < 25)

    @stars.push(Star.new(@star_anim))
  end

  def draw
    # should contain code to redraw the whole scene, but no game logic
    @background_image.draw(0, 0, ZOrder::BACKGROUND)
    @player.draw
    @stars.each(&:draw)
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
