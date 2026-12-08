//class to determine ball colour depending on mood in rec data
class MoodColour {
  
  color getColour(String mood) {
    
    //pass value from array
    if (mood.equals("Happy")) {
      return color(#9AF079);
    }
    if (mood.equals("Angry")) {
      return color(#FF0000);
    }
    if (mood.equals("Sad")) {
      return color(#9AE4F2);
    }
    if (mood.equals("Tired")) {
      return color(#BAC2C4);
    }
    return color(200);
  }
  
}
