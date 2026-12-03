//class to set speed based on data
class TimeSpeed {

  float getSpeed(String busTiming, String trainTiming) {

    float busSpeed = getTimingValue(busTiming);
    float trainSpeed = getTimingValue(trainTiming);

    // Both timings null
    if (busSpeed == -1 && trainSpeed == -1) {
      return 2.0;
    }

    // Bus data null
    if (busSpeed == -1) {
      return trainSpeed;
    }

    // Train null
    if (trainSpeed == -1) {
      return busSpeed;
    }

    // Average both available timings
    return (busSpeed + trainSpeed) / 2.0;
  }

    // based on timing speed of a ball will vary
  float getTimingValue(String timing) {
    timing = timing.trim();
  
    if (timing.equals("Early")) {
      return 5.0;
    }

    if (timing.equals("On time")) {
      return 1.0;
    }

    if (timing.equals("<5mins late")) {
      return 1.3;
    }

    if (timing.equals(">5mins late")) {
      return 0.1;
    }

    if (timing.equals("Walked") || timing.equals("N/a")) {
      return -1;
    }

    return 2.0;
  }
}
