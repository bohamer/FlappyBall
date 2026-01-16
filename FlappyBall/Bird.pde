class Bird {
  float xPos, yPos, ySpeed;
  Bird() {
    xPos = 250;
    yPos = 400;
  }
  void drawBird() {
    //stroke(255);
    //noFill();
    //strokeWeight(2);
    //   ellipse(xPos, yPos, 20, 20);
    if ( potmeterValue < 1023 / 3 ) {
      image(blauweFlappy, xPos, yPos, 40, 40);
    } else if ( potmeterValue < 2 * 1023 / 3 ) {
      image(groeneFlappy, xPos, yPos, 40, 40);
    } else if( potmeterValue < 4 * 1023 / 4 ){
      image(rodeFlappy, xPos, yPos, 40, 40);
    } else{
    image( rozeFlappy, xPos, yPos, 40, 40);
    }
  
  }
  void jump() {
    ySpeed=-10;
  }
  void drag() {
    ySpeed+=0.4;
  }
  void move() {
    yPos+=ySpeed; 
    for (int i = 0; i<3; i++) {
      pillars[i].xPos-=3;
    }
  }
  void checkCollisions() {
    if (yPos>800) {
      isGameStarted=false;
    }
    for (int i = 0; i<3; i++) {
      if ((xPos<pillars[i].xPos+10&&xPos>pillars[i].xPos-10)&&(yPos<pillars[i].opening-100||yPos>pillars[i].opening+100)) {
        isGameStarted=false;
      }
    }
  }
}