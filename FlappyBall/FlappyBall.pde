import processing.serial.*;
import cc.arduino.*;

//Flappy Code
Bird bird = new Bird();
Pillar[] pillars = new Pillar[3];

boolean isGameStarted = false;
boolean isStartScreen = true;
boolean isJumpPressed = false;
int score=0;

PImage blauweFlappy;
PImage rodeFlappy;
PImage rozeFlappy;
PImage groeneFlappy; 

void setup() {
  size(500, 800);
  initializeArduino();
  for (int i = 0; i<3; i++) {
    pillars[i]=new Pillar(i);
  }
  // Images must be in the "data" directory to load correctly
  blauweFlappy = loadImage("kleineblauw.png");    
  rodeFlappy = loadImage("kleinerood.png");
  rozeFlappy = loadImage("kleineroze.png");
  groeneFlappy = loadImage("kleinegroen.png");
}


void draw() {
  processUserInput();
  processFlappyBallGame();


  readInputs();
  calculations();
  writeOutputs();
  drawDisplay();
  
  drawGame();
}


void processFlappyBallGame() {
  if ( buttonValue == 1) {
    bird.jump();
    isStartScreen = false;
    if (isGameStarted==false) {
      reset();
    }
  }    
  if (isGameStarted) {
    bird.move();
  }

  if (isGameStarted) {
    bird.drag();
  }

  bird.checkCollisions();

  for (int i = 0; i<3; i++) {
    pillars[i].checkPosition();
  }
}

void drawGame() {
  if (ldrValue == 1)
  {
    background(192, 239, 250);
  } 
  if (ldrValue == 0)
  {
    background (45,182,255);
  } 

  fill(27, 130, 4);
  stroke(27, 130, 4);
  strokeWeight(4); 
  textSize(32);
  if (isGameStarted) {
    rect(20, 20, 100, 50);
    fill(255);
    text(score, 30, 58);
    bird.drawBird();
    for (int i = 0; i<3; i++) {
      pillars[i].drawPillar();
    }
  } else {
    rect(150, 100, 200, 50);
    rect(150, 200, 200, 50);
    fill(255);
    if (isStartScreen) {
      text("Flappy Code", 155, 140);
      text("Click to Play", 155, 240);
    } else {
      text("game over", 170, 140);
      text("score", 180, 240);
      text(score, 280, 240);
    }
  }
}


void reset() {
  isGameStarted = true;
  isStartScreen = false;
  score=0;
  bird.yPos=400;
  for (int i = 0; i<3; i++) {
    pillars[i].xPos+=550;
    pillars[i].cashed = false;
  }
}