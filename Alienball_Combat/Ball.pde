
class Ball {
  float x;
  float y;
  float size;
  float xSpeed;
  float ySpeed;
  PImage ballImage;
  boolean hitX = false;
  boolean hitTop = false;
  boolean hitBottom = false;

  //constructor function
  Ball(float startingX, float startingY, float startingSize, float startingXS, float startingYS, PImage ballPixelArt) {
    x = startingX;
    y = startingY;
    size = startingSize;
    xSpeed = startingXS;
    ySpeed = startingYS;
    ballImage = ballPixelArt;
  }

  //methods
  void render() {
    noFill();
    noStroke();
    rect(x, y, size, size);
    image(ballImage, x, y, size, size);
  }
  void move() {
    x += xSpeed;
    y += ySpeed;
  }

  void wallDetect() {
    // YOU EVENTUALLY NEED TO REMOVE DETECT FOR LEFT AND RIGHT WALL
    // wall detection for the right wall
    if (x + size/2 >= width) {
      xSpeed = -abs(xSpeed);
    }
    // wall detection for left wall
    if (x - size/2 <= 0) {
      xSpeed = abs(xSpeed);
    }
    // wall detection for the bottom wall (w/ border)
    if (y + size/2 >= height - 150) {
      ySpeed = -abs(ySpeed);
    }
    // wall detection for top wall
    if (y - size/2 <= 0) {
      ySpeed = abs(ySpeed);
    }
    if (x + size/2 >= width
        && 75 <= y 
        && y <= 575) {
          scorePointSound.play();
      gScore++;
    }
    // wall detection for left wall
    if (x - size/2 <= 0
        && 75 <= y 
        && y <= 575) {
          scorePointSound.play();
      zScore++;
    }
  }
  
  /*boolean isHittingSpaceship(Spaceship aSpaceship) {
    if (x + size/2 > aSpaceship.x - aSpaceship.w/2
      && x - size/2 < aSpaceship.x + aSpaceship.w/2
      && y + size/2 > aSpaceship.y - aSpaceship.h/2
      && y - size/2 < aSpaceship.y + aSpaceship.h/2) {
      return true;
    } else {
      return false;
    }
  }*/
  
  void isHittingSpaceship(Spaceship aSpaceship) {
    if (x + size/2 > aSpaceship.x - aSpaceship.w/2
      && x - size/2 < aSpaceship.x + aSpaceship.w/2
      && y + size/2 > aSpaceship.y - aSpaceship.h/2
      && y - size/2 < aSpaceship.y + aSpaceship.h/2) {
      
      // if hitting the top
      if (y < aSpaceship.y - aSpaceship.h/2){
       hitTop = true; 
       hitX = false;
       hitBottom = false;
      }
      // if hitting the bottom
      else if (y > aSpaceship.y + aSpaceship.h/2){
       hitBottom = true;
       hitTop = false;
       hitX = false;
      }
      // if not hitting the top or bottom, but you are colliding
      else {
       hitX = true; 
       hitTop = false;
       hitBottom = false;
      }
      // if not colliding
    } else {
      hitX = false;
      hitTop = false;
      hitBottom = false;
    }
    //if (x + size/2 > aSpaceship.x - aSpaceship.w/2
    //  && x - size/2 < aSpaceship.x + aSpaceship.w/2
    //  && y + size/2 > aSpaceship.y - aSpaceship.h/2){
    //  hitTop = true;
    //}
    //else {
    //  hitTop = false;
    //}
    //if (y - size/2 < aSpaceship.y + aSpaceship.h/2
    //  && x + size/2 > aSpaceship.x - aSpaceship.w/2
    //  && x - size/2 < aSpaceship.x + aSpaceship.w/2){
    //  hitBottom = true;
    //}
    //else {
    //  hitBottom = false;
    //}
  }
}
