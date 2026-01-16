void readInputs() {

  //read Inputs
  buttonValue = arduino.digitalRead(buttonPin);
  println("buttonValue = " + buttonValue);

  potmeterValue = arduino.analogRead(potMeterPin);
  println("potMeterValue = " + potmeterValue);
  
  ldrValue = arduino.digitalRead(ldrPin);
  println("ldrValue = " + ldrValue);
}