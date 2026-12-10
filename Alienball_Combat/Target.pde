
class Target {
  int x;
  int y;
  int w;
  int h;
  PImage blackholeImage;
  boolean hitTarget = false;

  //constructor
  Target (int targetX, int targetY, int targetW, int targetH, PImage blackholePixelArt) {
    x = targetX;
    y = targetY;
    w = targetW;
    h = targetH;
    blackholeImage = blackholePixelArt;
  }

  void render() {
    rect(x, y, w, h);
    image(blackholeImage, x, y, w + 300, h + 300);
  }

  void isActive(Ball aBall) {
    //hit box variables
    int top = y - h/2;
    int bottom = y + h/2;
    int left = x - w/2;
    int right = x + w/2;

    if (aBall.x + aBall.size/2 > left &&
      aBall.x - aBall.size/2 < right &&
      aBall.y + aBall.size/2 > top &&
      aBall.y - aBall.size/2 < bottom) {
      hitTarget = true;
    } else {
      hitTarget = false;
    }
  }
}
