void writeOutputs() {

  //Output On/Off
  arduino.digitalWrite(ledPinRed, ledRedValue);
  arduino.digitalWrite(ledPinGreen, ledGreenValue);
  arduino.digitalWrite(ledPinYellow, ledYellowValue);
  arduino.digitalWrite(ledPinOrange, ledOrangeValue);
  arduino.digitalWrite(buzzerPin, buzzerValue);

  // PWM
  // Output analog values (PWM waves) to digital pins 5,6 and 9.
  // Note that only certain Arduino pins support analog output (PWM).
  arduino.analogWrite(pwmLedstripGreen, pwmLedstripGreenValue);

  // Servo
  // Write an value to the servos, telling them to go to the corresponding
  // angle (for standard servos) or move at a particular speed (continuous
  // rotation servos).
  arduino.servoWrite(servoTurnPin, servoTurnValue);
}