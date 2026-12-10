
class Goal {
  int x;
  int y;
  int w;
  int h;
  color c;

  //constructor
  Goal(int goalX, int goalY, int goalW, int goalH, color goalC) {
    x = goalX;
    y = goalY;
    w = goalW;
    h = goalH;
    c = goalC;
  }

  //methods
  void render() {
    fill(c);
    rect(x, y, w, h);
  }
}
