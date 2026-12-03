// sketch calls on ball - ball class takes from activity emoji,moodColour,timeSpeed classes

import processing.sound.*;
SoundFile slurp,bounceSound;

Ball[] balls;
// Font used to display activity emojis
PFont emojiFont;
void setup() {
  size(1100, 800);

  //sound >:)
  slurp = new SoundFile(this, "freesound_community-sucking-in-48042.mp3");
  bounceSound = new SoundFile(this,"blendertimer-bounce-8111.mp3");
  
  textAlign(CENTER, CENTER);
  // load emoji font so i can put them on balls.
  emojiFont = createFont("Segoe UI Emoji", 24);
  textFont(emojiFont);
  // load csv to use
  Table data = loadTable("Dear data.csv");

  // failsafe just in caseeee data go poof so program doesnt get stick
  if (data == null) {
    println("ERROR: Could not find Dear data.csv");
    exit();
    return;
  }
  // Create one ball for every data point/row
  balls = new Ball[data.getRowCount()];
  // loop through all data points in csv
  for (int i = 0; i < data.getRowCount(); i++) {
    //current row appointed by loop num i
    TableRow row = data.getRow(i);

    // Read data from csv
    int id = row.getInt(0);
    String busTiming = row.getString(2).trim();
    String trainTiming = row.getString(3).trim();
    String mood = row.getString(4).trim();
    String activity = row.getString(5).trim();

    // create a new ball using data from csv
    balls[i] = new Ball(id, busTiming, trainTiming, mood, activity);
  }

  // DEBUG CHECK DATA POINTS CORRECTLY, ball amoount should be = amoount of data entries
  println("balls created: " + balls.length);
}
void draw() {
  //run as fast as possible
  frameRate(-1);
  
  // yellow.
  background(255, 230, 0);
  // Draw all balls
  textFont(emojiFont);
  for (Ball ball : balls) {
    ball.drawBall();
  }
  // check collisions between all balls
  for (int i = 0; i < balls.length; i++) {
    for (int j = i + 1; j < balls.length; j++) {
      if (balls[i].hasCollidedWith(balls[j])) {
        balls[i].bounce(balls[j]);
          //bounceSound.play();  // remove this? it gets kinda annoying fast 
      }
    }
  }
  // call func to attract balls towards the mouse
  attractBallsToMouse();
  // move all balls via ball class
  for (Ball ball : balls) {
    ball.move();
  }
}
void attractBallsToMouse() {
  // check mouse is being held down
  if (mousePressed) {
    //slurp.play();
    if (!slurp.isPlaying()) {
      slurp.play();
    }
    // apply attraction to every ball
    for (Ball ball : balls) {
      //horizontal and vertical distances
      float distanceX = mouseX - ball.x;
      float distanceY = mouseY - ball.y;
      // calculate the distance between the ball and mouse for pull
      float distance = dist(mouseX, mouseY, ball.x, ball.y);
      if (distance > 1) {
        //strength of suckyclick
        float force = 0.1; //this value CANNOT exceed like 0.1 or its hella buggy, 0.025 good
        // incr horizontal velocity towards the mouse
        ball.dx += (distanceX / distance) * force;
        // incr vertical velocity towards the mouse
        ball.dy += (distanceY / distance) * force;
        // find ball's overall speed
        float speed = sqrt(ball.dx * ball.dx+ball.dy * ball.dy);
        //max speed to prevent infinite/uneeded
        //acceleration of doom
        if (speed > 5) {
          ball.dx = (ball.dx / speed) * 5;
          ball.dy = (ball.dy / speed) * 5;
        }
      }
    }
  }
}
