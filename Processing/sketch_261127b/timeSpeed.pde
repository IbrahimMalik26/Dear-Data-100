//class to set speed based on data
class TimeSpeed {

  float getSpeed(String busTiming, String trainTiming) { //timing array values
    // needs to be put here
    float busSpeed = getTimingValue(busTiming);
    float trainSpeed = getTimingValue(trainTiming);
    // Both timings null
    if (busSpeed == -1 && trainSpeed == -1) {
      return 0.0; // default speed
    }
    // Bus data null
    if (busSpeed == -1) {
      return trainSpeed; //if busSpeed doesnt exist use train speed
    }
    // Train null
    if (trainSpeed == -1) {
      return busSpeed; //if trainSpeed doesnt exist use busSpeed
    }
    // Average both available timings
    return (busSpeed + trainSpeed) / 2.0;
  }

  // based on timing speed of a ball will vary
  float getTimingValue(String timing) {
    timing = timing.trim();

    if (timing.equals("Early")) {
      return 10.0;
    }

    if (timing.equals("On time")) {
      return 6.0;
    }
    //if (timing.equals("")) {
    //  return 1.5;
    //}
    //else
    if (timing.equals("<5mins late")) {
      return 3;
    }

    if (timing.equals(">5mins late")) {
      return 0.9;
    }

    if (timing.equals("Walked") || timing.equals("N/a")) {
      return -1; //ignore walked or n/a - never had a use for it :(
    }
    return 2.0; //default speed
  }
}
