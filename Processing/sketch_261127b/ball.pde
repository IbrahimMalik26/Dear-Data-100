//ball class to create a ball per instance called given the data inputed
class Ball {

  int id; //num

  float x, y; // Ball position.
  float diameter; // ball diameter.
  float dx, dy; // Movement increments.

  color ballColour;
  String emoji;

  // Constructor mthd of DOOOOMMMM
  Ball(int id, String busTiming, String trainTiming, String mood, String activity) {
    // instances of other classes being called into one
    ActivityEmoji activityEmoji = new ActivityEmoji();
    MoodColour moodColour = new MoodColour();
    TimeSpeed timeSpeed = new TimeSpeed();
    //store what emoji/colour will be on theball from activityEmoji Class
    emoji = activityEmoji.getEmoji(activity);
    ballColour = moodColour.getColour(mood);
    //speed
    float speed = timeSpeed.getSpeed(busTiming, trainTiming);
    // Initialise the state of the ball with some random values.
    float minDiameter = sqrt(width * height / balls.length / 12.5);
    diameter = random(1.0, 2.0) * minDiameter;
    //pos
    x = random(diameter/2, width - diameter/2);
    y = random(diameter/2, height - diameter/2);
    // Random direction with speed determined by the timeSpeed Class
    float angle = random(TWO_PI);

    dx = cos(angle) * speed;
    dy = sin(angle) * speed;
  }


  // Draw the ball
  void drawBall() {

    fill(ballColour);
    stroke(0);
    strokeWeight(0);

    circle(x, y, diameter+5);
    // Display emojis of DOOM
    fill(0);
    textAlign(CENTER,CENTER);
    textSize(25);
    text(emoji, x, y);
  }


  // Move the ball
  void move() {

    // logic for ball to Bounce off edges of the screen/reused
    if (x <= diameter / 2) dx = abs(dx);
    if (y <= diameter / 2) dy = abs(dy);
    if (x >= width - diameter / 2) dx = -abs(dx);
    if (y >= height - diameter / 2) dy = -abs(dy);

    x += dx;
    y += dy;
  }

  // Check if two balls have collided T/F
  boolean hasCollidedWith(Ball anotherBall) {
    return dist(x, y, anotherBall.x, anotherBall.y) <= (diameter + anotherBall.diameter) / 2;
  }


  // Calculate bouncing 
  void bounce(Ball anotherBall) {
    float collisionAngle = atan2(anotherBall.y - y, anotherBall.x - x);

    float collisionX = cos(collisionAngle);
    float collisionY = sin(collisionAngle);

    float collisionXAngle = cos(collisionAngle + HALF_PI);
    float collisionYTangent = sin(collisionAngle + HALF_PI);

    float collisionPx = x + diameter / 2 * collisionX;
    float collisionPy = y + diameter / 2 * collisionY;

    float v1 = sqrt(dx * dx + dy * dy);

    float v2 = sqrt(
      anotherBall.dx * anotherBall.dx +
      anotherBall.dy * anotherBall.dy
      );

    float d1 = atan2(dy, dx);
    float d2 = atan2(anotherBall.dy, anotherBall.dx);

    float v1x = v1 * cos(d1 - collisionAngle);
    float v1y = v1 * sin(d1 - collisionAngle);
    float v2x = v2 * cos(d2 - collisionAngle);
    float v2y = v2 * sin(d2 - collisionAngle);

    // Update first ball velocity
    dx = collisionX * v2x + collisionXAngle * v1y;
    dy = collisionY * v2x + collisionYTangent * v1y;

    // reposition first ball
    x = collisionPx - 0.5 * diameter * collisionX;
    y = collisionPy - 0.5 * diameter * collisionY;

    // Update second ball velos
    anotherBall.dx = collisionX * v1x + collisionXAngle * v2y;
    anotherBall.dy = collisionY * v1x + collisionYTangent * v2y;

    // Reposition second ball on hit
    anotherBall.x = collisionPx + 0.5 * anotherBall.diameter * collisionX;
    anotherBall.y = collisionPy+ 0.5 * anotherBall.diameter * collisionY;
  }
}
