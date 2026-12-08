//class to display emojis based on data given
class ActivityEmoji {

  String getEmoji(String activity) {
    if (activity.equals("Listening to music")) {
      return "🎶";
    }
    
    if (activity.equals("Texting a friend")) {
      return "📱";
    }
    if (activity.equals("Reading a WebToon")) {
      return "📖";
    }
    if (activity.equals("On a call")) {
      return "📞";
    }
    return "❓";
  }
}
