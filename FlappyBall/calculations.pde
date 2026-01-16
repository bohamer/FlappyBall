void calculations() {

  // Calculations
  pwmLedstripGreenValue = (int) map(potmeterValue, 0, 1023, 0, 255 );
  servoTurnValue = (int) map(potmeterValue, 0, 1023, 0, 180 );

  if ( buttonValue == 1) {
    buzzerValue = 1;
  } else {
    buzzerValue = 0;
  }

  //if ( score == 1) {
  //  ledRedValue = 1;} 
  //else { 
  //ledRedValue = 0;} 

  if ( score == 0) {
    ledRedValue = 0;
    ledGreenValue = 0;
    ledYellowValue = 0;
    ledOrangeValue = 0;
  }  
  if (score >= 1) { 
    ledRedValue = 1;
  }  
  if (score >=2) {
    ledGreenValue = 1;
  }  
  if (score >= 3) {
    ledYellowValue = 1;
  }  
  if (score >= 4) {
    ledOrangeValue = 1;
  }
}