//Initialisation
int buzzerPin = 4; 
int buttonPin = 2;
int switchPin = 3;
int pwmLedstripGreen = 5;
int pwmLedstripBlue = 6;
int pwmLedstripRed = 9;
int ledPinRed = 10;
int ledPinGreen = 11;
int ledPinYellow = 12;
int ledPinOrange = 13;
int servoTurnPin = 4;
int servo7Pin = 7;
int servo8Pin = 8;
int potMeterPin = 0;
int LightSensorPin = 1;
int analog2Pin = 2;
int analog3Pin = 3;
int analog4Pin = 4;
int analog5Pin = 5;
int ldrPin = 17; 

// Declaration
int buzzerValue = 0; 
int buttonValue = 0;
int switchValue = 0;
int ledRedValue = 0;
int ledGreenValue = 0;
int ledYellowValue = 0;
int ledOrangeValue = 0;
int pwmLedstripGreenValue = 0;
int pwmLedstripBlueValue = 0;
int pwmLedstripRedValue = 0;
int servoTurnValue = 0;
int servo7Value = 0;
int servo8Value = 0;
int potmeterValue = 0;
int LightSensorValue = 0;
int analog2Value = 0;
int analog3Value = 0;
int analog4Value = 0;
int analog5Value = 0;
int ldrValue = 0; 

Arduino arduino;


void initializeArduino() {
  // Prints out the available serial ports.
  println(Arduino.list());

  // Modify this line, by changing the "0" to the index of the serial
  // port corresponding to your Arduino board (as it appears in the list
  // printed by the line above).
  // arduino = new Arduino(this, Arduino.list()[0], 57600);

  // Alternatively, use the name of the serial port corresponding to your
  // Arduino (in double-quotes), as in the following line.
  // For windows write down the com port number (COM?) instead of /dev/tty.usbmodem?????:
  arduino = new Arduino(this, "COM3", 57600);

  // Set the Arduino digital pins as inputs.
  arduino.pinMode(buttonPin, Arduino.INPUT);
  arduino.pinMode(switchPin, Arduino.INPUT);
  arduino.pinMode(ldrPin, Arduino.INPUT);
  // Set the Arduino digital pins as on/off outputs.  
  arduino.pinMode(ledPinRed, Arduino.OUTPUT);
  arduino.pinMode(ledPinGreen, Arduino.OUTPUT);
  arduino.pinMode(ledPinYellow, Arduino.OUTPUT);
  arduino.pinMode(ledPinOrange, Arduino.OUTPUT);
  // Set the Arduino digital pins as servo.  
  arduino.pinMode(buzzerPin, Arduino.OUTPUT);
  arduino.pinMode(servo7Pin, Arduino.SERVO); 
  arduino.pinMode(servo8Pin, Arduino.SERVO);
  // PWM outputs not necesarry toe declare
}