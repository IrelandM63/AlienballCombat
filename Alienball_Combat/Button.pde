
class Button {
  int x;
  int y;
  int w;
  int h;
  PImage buttonImage;

  //constructor
  Button (int buttonX, int buttonY, int buttonW, int buttonH, PImage buttonPixelArt) {
    x = buttonX;
    y = buttonY;
    w = buttonW;
    h = buttonH;
    buttonImage = buttonPixelArt;
  }

  void render() {
    noFill();
    rect(x, y, w, h);
    image(buttonImage, x, y, w + 120, h + 150);
  }

  boolean isPressed() {
    //hit box variables
    int top = y - h/2;
    int bottom = y + h/2;
    int left = x - w/2;
    int right = x + w/2;

    if (mousePressed == true &&
      mouseX > left &&
      mouseX < right &&
      mouseY > top &&
      mouseY < bottom) {
      return true;
    } else {
      return false;
    }
  }
}
