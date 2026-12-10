
class Border {
  int x;
  int y;
  int w;
  int h;
  color c;

  //constructor
  Border(int borderX, int borderY, int borderW, int borderH, color borderC) {
    x = borderX;
    y = borderY;
    w = borderW;
    h = borderH;
    c = borderC;
  }

  //methods
  void render() {
    fill(c);
    rect(x, y, w, h);
  }
}
