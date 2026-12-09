import processing.sound.*;
String[] playlist = {"mondamusic-8-bit-retro-589114.mp3", "djlofi-pixel-dreams-259187.mp3", "moodmode-game-8-bit-on-278083.mp3"};
int songIndex = 0; // start the playlist at 3rd index of playlist array
SoundFile song;
//Music pixabay :
//  https://pixabay.com/music/search/8bit/
//  https://pixabay.com/music/synthwave-8-bit-retro-589114/
//  https://pixabay.com/music/video-games-pixel-dreams-259187/

int amountOfStarsOfDOOM = 200;
//initilise arrays for stars using amount of starts for quant
float[] starX = new float[amountOfStarsOfDOOM]; //horiz pos
float[] starY = new float[amountOfStarsOfDOOM];//vertic pos
float[] starState = new float[amountOfStarsOfDOOM];//to store starting point, use sine wave?, control when fade
float[] starSpeed = new float[amountOfStarsOfDOOM];//speed of how fast starofdoom will fade
color top, mid, bottom;
boolean showKeyBox = false;

Ball[] balls; //call
PFont emojiFont;

void setup() {
  size(800, 800);
  //-------------------------------------------------------------------- colour

  top = color(10, 12, 32);
  mid = color(48, 18, 76);
  bottom = color(8, 22, 42);

  for (int i = 0; i < amountOfStarsOfDOOM; i++) {
    starX[i] = random(width);
    starY[i] = random(height);
    starState[i] = random(TWO_PI);
    starSpeed[i] = random(0.015, 0.05);
  }



  //  ----------------------------------------------------------------------

  textSize(8);
  //fullScreen();

  // ------------------------------------------------------------------------ MUSIc
  // Load and play the first song
  loadAndPlay();
  // print current song in console check
  println(playlist[songIndex]);
  //--------------------------------------------------------------------------

  //-------------------------------------------------------------------------data balls and font spec
  // pfont specifiy the font in creation
  textAlign(CENTER, CENTER);
  emojiFont = createFont("Segoe UI Emoji", 20);
  textFont(emojiFont);

  Table data = loadTable("Dear data.csv");
  //if data file doesnt load/doesnt exist close the program
  if (data == null) {
    println("could not find ddear data.csv file");
    //println("check");
    exit();
    return;
  }

  balls = new Ball[data.getRowCount()];
  for (int i = 0; i < data.getRowCount(); i++) {
    TableRow row = data.getRow(i);
    // store data from the csv in the corresponding arrays
    int id = row.getInt(0);
    String busTiming = row.getString(2).trim();
    String trainTiming = row.getString(3).trim();
    String mood = row.getString(4).trim();
    String activity = row.getString(5).trim();

    balls[i] = new Ball(id, busTiming, trainTiming, mood, activity);
  }

  println("asteroids spawned from thin air: " + balls.length); //balls quant SHOULD= data rec
  // ---------------------------------------------------------------------------------
}

void draw() {
  //background(58, 33, 82); // could keep it off makes cool art ig //#1A0F2E // edit: keep galaxy/stars this could be an option if i fail
  frameRate(-1); //play as fast as possible

  //could reuse
  //  noStroke();
  //  color black   = color(8, 8, 16);     // assign colour black
  //  color purple  = color(58, 33, 82);   // assign colour purple
  //  for (int r = width; r > 0; r -= 4) {// loop size of width, decr by 4 - r must be>0
  //    float amt = map(r, 0, width, 1, 0);  //using r as input 0 to width, out range = between1,0
  //    fill(lerpColor(black, purple));//using r as input 0 to width
  //fill col blending - black and purple

  galaxy();//this is called in place of background, cool effect of a planet/ball trail
           //(maybe becuase of how it gets called?? cool bug thats now a feature LOL)
           //(key also gets a bit distorted/fadey bc of it)

  strokeWeight(4);
  for (int i = 0; i < amountOfStarsOfDOOM; i++) {
    starState[i] += starSpeed[i];
    float alpha = map(sin(starState[i]), -1, 1, 0, 255);
    stroke(255, alpha);
    point(starX[i], starY[i]);
  }

  if (!song.isPlaying()) {
    songIndex = (songIndex + 1) % playlist.length; //does not exceed playlist length
    // If the song finished, go to the next one automatically by increm
    //if (songIndex>=2) {
    //  songIndex = 0
    //}
    loadAndPlay();
  }

  // Draw all balls - call ball class
  textFont(emojiFont);
  for (Ball ball : balls) {
    ball.drawBall();
    //keyBox();
  }

  // Check to see if any balls have collided
  for (int i = 0; i < balls.length; i++) {
    // Compare each ball with any untested others//collisions
    for (int j = i + 1; j < balls.length; j++) {
      if (balls[i].hasCollidedWith(balls[j])) {
        balls[i].bounce(balls[j]);
      }
    }
  }
  // call method to pull balls
  asteroidDestroyingBlackhole();
  // Move all the balls by one step
  for (Ball ball : balls) {
    ball.move();
  }

  if (showKeyBox) {
    keyBox();
    // Restore ball text settings if keyBox() runs before your balls are drawn
    textAlign(CENTER, CENTER);
    textFont(emojiFont);
  }
}

// checks if song is valid, stops song and inititates the next song to be played in playlist
void loadAndPlay() {
  if (song != null) {
    song.stop();
  }
  song = new SoundFile(this, playlist[songIndex]);
  song.play();
}



// function that makes balls pull together based on mouse pos if m1 held
void asteroidDestroyingBlackhole() {
  if (mousePressed) {
    for (Ball ball : balls) {
      float distanceX = mouseX - ball.x; //diff between mouse and ball
      float distanceY = mouseY - ball.y;
      float distance = dist(mouseX, mouseY, ball.x, ball.y);
      if (distance > 1) {
        float force = 0.1; // 0.1 works the best any values higher cause collision issues
        ball.dx += (distanceX / distance) * force;//force horiz
        ball.dy += (distanceY / distance) * force;//force vertic
        float speed = sqrt(ball.dx * ball.dx + ball.dy * ball.dy);
        if (speed > 5) {
          ball.dx = (ball.dx / speed) * 5;
          ball.dy = (ball.dy / speed) * 5;
        }
      }
    }
  }

  if (!showKeyBox) { //if false then will show
    fill(255);
    textSize(20);
    text("toggle button is 'k' to show key", 200, 25); // k is keybind text
  }
}
void keyBox() {
  fill(#5213A7);
  stroke(0);
  rect(15, 15, 500, 110);
  fill(255);
  textAlign(LEFT, TOP);
  textSize(20);
  text("key:", 25, 25);
  textSize(14);
  text("mood: red=angry,blue=sad,green=happy,grey=tired", 25, 55);
  textSize(14);
  text("activity: texting=smartphone,on a call=phone,reading=book,music=chords", 25, 75);
  textSize(14);
  text("speed: >5min late=super slow, <5mins late=slow,Early=Fast,On time=Avg", 25, 95);
}

void keyPressed() {
  //'k' or 'K' will toggle the key info thing
  if (key == 'k' || key == 'K') {
    showKeyBox = !showKeyBox;
  }
}

//keyBox();
//if (keyPress == false) {
//  println("false");
//} else {
//  println("true");
//}

void galaxy() {
  //loop lasts the entire window height (800loops #) and increments by 1
  for (int y = 0; y < height; y++) {
    //this will store a value each loop to store blendvalue in row y
    color rowColor;
    //check if y is in top 55% of the window
    if (y < height * 0.55) {
      //this alters the value/converts y to a value between float 0.0 and 1.0 using map()
      float t = map(y, 0, height * 0.55, 0, 1);
      //using colours top/mid and converted value to give a kind of blend effect background where
      // 0 is closer to top and 1 is closer to mid
      rowColor = lerpColor(top, mid, t);
      //else get bottom 45%
    } else {
      //this alters the value/converts t to a value between float 0.0 and 1.0 using map()
      float t = map(y, height * 0.55, height, 0, 1);
      //using colours top/mid and converted value to give a kind of blend effect background where
      // 0 is closer to mid and 1 is closer to bottom
      rowColor = lerpColor(mid, bottom, t);
    }
    stroke(rowColor); //set colour of the line
    line(0, y, width, y); //draw line with colour across all window horizontally with y horiz val
    if (y + 1 < height) {
      line(0, y + 1, width, y + 1);
    }
  }
}
