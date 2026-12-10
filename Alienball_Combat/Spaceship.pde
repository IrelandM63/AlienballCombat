
class Spaceship {
  int x;
  int y;
  int w;
  int h;
  int speed;
  PImage spaceshipImage;
  boolean playerUp = false;
  boolean playerDown = false;

  //constructor function
  Spaceship(int playerX, int playerY, int playerW, int playerH, PImage spaceshipPixelArt, int playerSpeed) {
    x = playerX;
    y = playerY;
    w = playerW;
    h = playerH;
    spaceshipImage = spaceshipPixelArt;
    speed = playerSpeed;
  }

  //methods
  void render() {
    noFill();
    noStroke();
    rect(x, y, w, h);
    image(spaceshipImage, x, y, w, h);
  }

  void move() {
    if (playerUp == true && y - h/2 > 0) {
      y -= speed;
    }
    if (playerDown == true && y + h/2 < height - 150) {
      y += speed;
    }
  }
  void drawScore(int scoreNumber, int scoreX, int scoreY, color scoreColor){
  fill(scoreColor);
  textAlign(CENTER);
  textFont(gameFont);
  textSize(75);
  text(scoreNumber, scoreX, scoreY);
  }
}
