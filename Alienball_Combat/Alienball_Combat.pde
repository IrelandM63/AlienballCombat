
int state = 0;
int gScore = 0;
int zScore = 0;
int winScore = 10;
//declare global fonts
PFont gameFont;
//declare global objects
Button playButton;
Border gameBorder;
Ball startingBall;
Spaceship gSpaceship;
Spaceship zSpaceship;
Target regTarget;
Goal gGoal;
Goal zGoal;
//declare global arraylists
ArrayList<Ball> regBallList;
ArrayList<Ball> uselessBallList;
//declare images
//declare animations
PImage backgroundArt;
PImage ballArt;
PImage gSpaceshipArt;
PImage zSpaceshipArt;
PImage trophyArt;
PImage buttonArt;
PImage blackholeArt;
PImage [] glepBasicImages;
Animation glepBasicAnimation;
PImage [] gWinImages;
Animation gWinAnimation;
PImage [] gLossImages;
Animation gLossAnimation;
PImage [] zorpynBasicImages;
Animation zorpynBasicAnimation;
PImage [] zWinImages;
Animation zWinAnimation;
PImage [] zLossImages;
Animation zLossAnimation;
//declare sfx and background music
import processing.sound.*;
SoundFile backgroundMusic;
SoundFile ballHitSpaceshipSound;
SoundFile scorePointSound;
SoundFile multiballActivateSound;

void setup() {
  size (1400, 800);
  rectMode(CENTER);
  imageMode(CENTER);
  initializeFont();
  backgroundMusic = new SoundFile(this, "Aphex Twin - Ageispolis 4.mp3");
  backgroundMusic.loop();
  ballHitSpaceshipSound = new SoundFile(this, "ballHitSpaceship.mp3");
  scorePointSound = new SoundFile(this, "scorePoint.mp3");
  multiballActivateSound = new SoundFile(this, "multiballActivate.mp3");
  backgroundArt = loadImage("SpaceBackground.png");
  backgroundArt.resize(width, height);
  buttonArt = loadImage("PlayButton.png");
  ballArt = loadImage("StarBall.png");
  gSpaceshipArt = loadImage("GSpaceship.png");
  zSpaceshipArt = loadImage("ZSpaceship.png");
  trophyArt = loadImage("Trophy.png");
  blackholeArt = loadImage("Blackhole.png");
  startingBall = new Ball(width/2, height/2, 30, 8, 10, ballArt);
  initializeGlepBasicImages();
  initializeZBasicImages();
  initializeSpaceships();
  initializeBallLists();
  initializeTarget();
  initializeGoals();
  initializePlayButton();
  initializeGameBorder();
  initializeZLossImages();
  initializeGWinImages();
  initializeZWinImages();
  initializeGLossImages();
}


void draw() {
  background(42);
  switchLevels();
}

void switchLevels() {
  switch (state) {
  case 0:
    //home screen
    background(backgroundArt);
    displayGameTitle();
    setUpPlayButton();
    break;
  case 1:
  //instructions screen
    background(backgroundArt);
    displayInstructions();
  break;
  case 2:
    background(backgroundArt);
    displayTargets();
    displayStartingBall();
    loopThruRegBallList();
    displayGoals();
    displayGSpaceship();
    displayZSpaceship();
    displayGameBorder();
    displayScores();
    displayGlepBasicAnimation();
    displayZBasicAnimation();
    ballHitGSpaceship();
    ballHitZSpaceship();
    ballOverTarget();
    gWinScreen();
    zWinScreen();
    break;
  case 3:
    //p1 win screen
    background(backgroundArt);
    displayGWinText();
    displayGTrophy();
    displayZLossAnimation();
    displayGWinAnimation();
    break;
  case 4:
    //p2 win screen
    background(backgroundArt);
    displayZWinText();
    displayZTrophy();
    displayZWinAnimation();
    displayGLossAnimation();
    break;
  }
}

void initializeFont(){
  gameFont = createFont("slkscrb.ttf", 72);
}

void initializeGlepBasicImages(){
  int numGlepBasicImages = 13;
  glepBasicImages = new PImage [numGlepBasicImages];
  for (int index = 0; index < numGlepBasicImages; index += 1){
    glepBasicImages[index] = loadImage("Glep" + index + ".png");
  }
  glepBasicAnimation = new Animation(glepBasicImages, 0.15, 1.0);
}

void displayGlepBasicAnimation(){
  glepBasicAnimation.display(100, height - 100);
  glepBasicAnimation.isAnimating = true;
}

void initializeGWinImages(){
  int numGWinImages = 9;
  gWinImages = new PImage [numGWinImages];
  for (int index = 0; index < numGWinImages; index += 1){
    gWinImages[index] = loadImage("GWin" + index + ".png");
  }
  gWinAnimation = new Animation(gWinImages, 0.15, 1.0);  
}

void displayGWinAnimation(){
  gWinAnimation.display(width/4, height/2);
  gWinAnimation.isAnimating = true;
}

void initializeGLossImages(){
  int numGLossImages = 9;
  gLossImages = new PImage [numGLossImages];
  for (int index = 0; index < numGLossImages; index += 1){
    gLossImages[index] = loadImage("GLoss" + index + ".png");
  }
  gLossAnimation = new Animation(gLossImages, 0.15, 1.0);  
}

void displayGLossAnimation(){
  gLossAnimation.display(width/4, height/2);
  gLossAnimation.isAnimating = true;
}

void initializeZBasicImages(){
  int numZBasicImages = 15;
  zorpynBasicImages = new PImage [numZBasicImages];
  for (int index = 0; index < numZBasicImages; index += 1){
    zorpynBasicImages[index] = loadImage("Zorp'yn" + index + ".png");
  }
  zorpynBasicAnimation = new Animation(zorpynBasicImages, 0.15, 1.0);
}

void displayZBasicAnimation(){
  zorpynBasicAnimation.display(width - 100, height - 100);
  zorpynBasicAnimation.isAnimating = true;
}

void initializeZWinImages(){
  int numZWinImages = 10;
  zWinImages = new PImage [numZWinImages];
  for (int index = 0; index < numZWinImages; index += 1){
    zWinImages[index] = loadImage("ZWin" + index + ".png");
  }
  zWinAnimation = new Animation(zWinImages, 0.15, 1.0);
}

void displayZWinAnimation(){
  zWinAnimation.display(3*width/4, height/2);
  zWinAnimation.isAnimating = true;
}

void initializeZLossImages(){
  int numZLossImages = 16;
  zLossImages = new PImage [numZLossImages];
  for (int index = 0; index < numZLossImages; index += 1){
    zLossImages[index] = loadImage("ZLoss" + index + ".png");
  }
  zLossAnimation = new Animation(zLossImages, 0.15, 1.0);
}

void displayZLossAnimation(){
  zLossAnimation.display(3*width/4, height/2);
  zLossAnimation.isAnimating = true;
}

void displayGTrophy(){
  image(trophyArt, width/2 - 150, height/2);
}

void displayZTrophy(){
  image(trophyArt, width/2 + 150, height/2);
}

void initializeBallLists() {
  regBallList = new ArrayList<Ball>();
  uselessBallList = new ArrayList<Ball>();
}

void initializePlayButton(){
  playButton = new Button(width/2, 3*height/4, 200, 200, buttonArt);
}

void initializeSpaceships(){
  gSpaceship = new Spaceship(75, height/2, 150, 125, gSpaceshipArt, 12);
  zSpaceship = new Spaceship(1325, height/2, 150, 125, zSpaceshipArt, 12);
}

void initializeGoals(){
  gGoal = new Goal(0, height/2 - 75, 25, 500, color(#26FF4D));
  zGoal = new Goal(width, height/2 - 75, 25, 500, color(#9B00FF));
}

void initializeTarget(){
  regTarget = new Target(width/2, height/2 - 100 , 50, 50, blackholeArt);
}

void initializeGameBorder(){
  gameBorder = new Border(width/2, height - 75, width, 150, color(0));
}

void displayGameTitle(){
  fill(255);
  textAlign(CENTER);
  textFont(gameFont);
  textSize(150);
  text("Alienball\nCombat", width/2 - 7, height/3);
  fill(#C05EFF);
  textAlign(CENTER);
  textFont(gameFont);
  textSize(150);
  text("Alienball\nCombat", width/2, height/3);
}

void displayInstructions(){
  fill(0);
  rect(width/2, height/2, 1200, 600);
  fill(255);
  textAlign(CENTER);
  textFont(gameFont);
  textSize(30);
  text("Player One: Press W and S to move up and down.", width/2, height/4);
  text("Player Two: Press W and S to move up and down.", width/2, height/4 + 50);
  text("Get the ball into your opponent's goal line", width/2, height/4 + 150);
  text("to earn points.", width/2, height/4 + 200);
  text("Score 10 points to win!", width/2, height/4 + 250);
  text("Be careful, though. Hitting the center of the", width/2, height/4 + 350);
  text("multiball galaxy comes with an added surprise...", width/2, height/4 + 400);
  textSize(70);
  text("Press space to begin", width/2, height - 30);
}

void displayScores(){
  gSpaceship.drawScore(gScore, 300, height - 50, color(#26FF4D));
  zSpaceship.drawScore(zScore, width - 300, height - 50, color(#9B00FF));
}

void setUpPlayButton(){
  playButton.render();
    if (playButton.isPressed()){
    state = 1;
}
}

void displayGameBorder(){
  gameBorder.render();
}

void displayStartingBall(){
  startingBall.render();
  startingBall.move();
  startingBall.wallDetect();
}

void displayGSpaceship(){
  gSpaceship.render();
  gSpaceship.move();
}

void displayZSpaceship(){
  zSpaceship.render();
  zSpaceship.move();
}

void displayTargets(){
regTarget.render();
}

void displayGoals(){
  gGoal.render();
  zGoal.render();
}

void loopThruRegBallList () {
  for (int index = 0; index < regBallList.size(); index += 1) {
    Ball regBall = regBallList.get(index);
    regBall.render();
    regBall.move();
    regBall.wallDetect();
  }
}

void ballHitGSpaceship(){
startingBall.isHittingSpaceship(gSpaceship);
  if (startingBall.hitX){
    ballHitSpaceshipSound.play();
    startingBall.xSpeed = abs(startingBall.xSpeed);
  }
  if(startingBall.hitTop){
    ballHitSpaceshipSound.play();
    startingBall.ySpeed = -abs(startingBall.ySpeed);
  }
  if(startingBall.hitBottom){
    ballHitSpaceshipSound.play();
    startingBall.ySpeed = abs(startingBall.ySpeed);
  }
  for (Ball aBall : regBallList){
    aBall.isHittingSpaceship(gSpaceship);
  if (aBall.hitX){
    ballHitSpaceshipSound.play();
    aBall.xSpeed = abs(aBall.xSpeed);
  }
  if (aBall.hitTop){
    ballHitSpaceshipSound.play();
    aBall.ySpeed = -abs(aBall.ySpeed);
  }
  if (aBall.hitBottom){
    ballHitSpaceshipSound.play();
    aBall.ySpeed = abs(aBall.ySpeed);
  }
  }
}

void ballHitZSpaceship(){
  startingBall.isHittingSpaceship(zSpaceship);
  if (startingBall.hitX){
    ballHitSpaceshipSound.play();
    startingBall.xSpeed = -abs(startingBall.xSpeed);
  }
  if(startingBall.hitTop){
    ballHitSpaceshipSound.play();
    startingBall.ySpeed = -abs(startingBall.ySpeed);
  }
  if(startingBall.hitBottom){
    ballHitSpaceshipSound.play();
    startingBall.ySpeed = abs(startingBall.ySpeed);
  }
  for (Ball aBall : regBallList){
    aBall.isHittingSpaceship(zSpaceship);
  if (aBall.hitX){
    ballHitSpaceshipSound.play();
    aBall.xSpeed = -abs(aBall.xSpeed);
  }
  if (aBall.hitTop){
    ballHitSpaceshipSound.play();
    aBall.ySpeed = -abs(aBall.ySpeed);
  }
  if (aBall.hitBottom){
    ballHitSpaceshipSound.play();
    aBall.ySpeed = abs(aBall.ySpeed);
  }
  }
}

void ballOverTarget(){
  regTarget.isActive(startingBall);
  if (regTarget.hitTarget && regBallList.size() < 2){
    multiballActivateSound.play();
  regBallList.add(new Ball(width/2, height/2, random(20,40), 8, 10, ballArt));
}}

void gWinScreen(){
  if (gScore >= winScore){
    state = 3;
  }
}

void displayGWinText(){
  fill(255);
  textAlign(CENTER);
  textFont(gameFont);
  textSize(100);
  text("Player One Wins!", width/2 - 7, height/3);
  fill(#26FF4D);
  textAlign(CENTER);
  textFont(gameFont);
  textSize(100);
  text("Player One Wins!", width/2, height/3);
}

void zWinScreen(){
  if (zScore >= winScore){
    state = 4;
  }
}

void displayZWinText(){
  fill(255);
  textAlign(CENTER);
  textFont(gameFont);
  textSize(100);
  text("Player Two Wins!", width/2 - 7, height/3);
  fill(#9B00FF);
  textAlign(CENTER);
  textFont(gameFont);
  textSize(100);
  text("Player Two Wins!", width/2, height/3);
}

void keyPressed() {
  if (key == 'w' && state == 2){
    gSpaceship.playerUp = true;
  }
  
  if (key == 's' && state == 2){
    gSpaceship.playerDown = true;
  }
  
  if (keyCode == UP && state == 2){
    zSpaceship.playerUp = true;
  }
  
  if (keyCode == DOWN && state == 2){
    zSpaceship.playerDown = true;
  }
  if (key == ' ' && state == 1){
    state = 2;
  }
}

void keyReleased(){
  if (key == 'w' && state == 2){
    gSpaceship.playerUp = false;
  }
  
  if (key == 's' && state == 2){
    gSpaceship.playerDown = false;
  }
  
    if (keyCode == UP && state == 2){
    zSpaceship.playerUp = false;
  }
  
  if (keyCode == DOWN && state == 2){
    zSpaceship.playerDown = false;
  }
}
