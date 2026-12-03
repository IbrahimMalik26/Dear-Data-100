//class to determine ball colour depending on mood in rec data
class MoodColour {

  color getColour(String mood) {

    if (mood.equals("Happy")) {
      return color(50, 200, 100);
    }

    if (mood.equals("Angry")) {
      return color(230, 60, 60);
    }

    if (mood.equals("Sad")) {
      return color(60, 120, 230);
    }

    if (mood.equals("Tired")) {
      return color(150, 150, 150);
    }

    return color(200);
  }
}
