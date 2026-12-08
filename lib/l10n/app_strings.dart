import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/language_provider.dart';

class AppStrings {
  final String language;

  const AppStrings(this.language);

  static AppStrings of(BuildContext context) {
    final languageCode = context.watch<LanguageProvider>().languageCode;

    return AppStrings(languageCode);
  }

  String get appTitle {
    switch (language) {
      case 'te':
        return 'భగవద్గీత';
      case 'hi':
        return 'भगवद्गीता';
      case 'sa':
        return 'भगवद्गीता';
      default:
        return 'Bhagavad Gita';
    }
  }

  String get welcome {
    switch (language) {
      case 'te':
        return 'స్వాగతం';
      case 'hi':
        return 'स्वागत है';
      case 'sa':
        return 'स्वागतम्';
      default:
        return 'Welcome';
    }
  }

  String get welcomeSubtitle {
    switch (language) {
      case 'te':
        return 'చదవడానికి, ఆలోచించడానికి మరియు నేర్చుకోవడానికి కొంత సమయం కేటాయించండి.';
      case 'hi':
        return 'पढ़ने, चिंतन करने और सीखने के लिए कुछ समय निकालें।';
      case 'sa':
        return 'पठनाय, मननाय च शिक्षणाय किञ्चित् समयं यच्छतु।';
      default:
        return 'Take a moment to read, reflect and learn.';
    }
  }

  String get verseOfTheDay {
    switch (language) {
      case 'te':
        return 'నేటి శ్లోకం';
      case 'hi':
        return 'आज का श्लोक';
      case 'sa':
        return 'अद्यतनः श्लोकः';
      default:
        return 'Verse of the Day';
    }
  }

  String get verseReflection {
    switch (language) {
      case 'te':
        return 'నేటి ఆలోచన కోసం ఒక శ్లోకం';
      case 'hi':
        return 'आज के चिंतन के लिए एक श्लोक';
      case 'sa':
        return 'अद्यतनचिन्तनाय एकः श्लोकः';
      default:
        return "A verse for today's reflection";
    }
  }

  String chapter(int number) {
    switch (language) {
      case 'te':
        return 'అధ్యాయం $number';
      case 'hi':
        return 'अध्याय $number';
      case 'sa':
        return 'अध्यायः $number';
      default:
        return 'Chapter $number';
    }
  }

  String verse(int number) {
    switch (language) {
      case 'te':
        return 'శ్లోకం $number';
      case 'hi':
        return 'श्लोक $number';
      case 'sa':
        return 'श्लोकः $number';
      default:
        return 'Verse $number';
    }
  }

  String get tapToRead {
    switch (language) {
      case 'te':
        return 'శ్లోకాన్ని చదవడానికి నొక్కండి';
      case 'hi':
        return 'श्लोक पढ़ने के लिए टैप करें';
      case 'sa':
        return 'श्लोकं पठितुं स्पृशतु';
      default:
        return 'Tap to read the verse';
    }
  }

  String get explore {
    switch (language) {
      case 'te':
        return 'అన్వేషించండి';
      case 'hi':
        return 'अन्वेषण करें';
      case 'sa':
        return 'अन्वेषणम्';
      default:
        return 'Explore';
    }
  }

  String get exploreSubtitle {
    switch (language) {
      case 'te':
        return 'మీకు ఇష్టమైన శ్లోకాలను చదవండి, శోధించండి మరియు సేవ్ చేయండి';
      case 'hi':
        return 'अपने पसंदीदा श्लोक पढ़ें, खोजें और सहेजें';
      case 'sa':
        return 'प्रियश्लोकान् पठतु, अन्वेषयतु, संरक्षतु च';
      default:
        return 'Read, search and save your favourite verses';
    }
  }

  String get readGita {
    switch (language) {
      case 'te':
        return 'గీతను చదవండి';
      case 'hi':
        return 'गीता पढ़ें';
      case 'sa':
        return 'गीतां पठतु';
      default:
        return 'Read Gita';
    }
  }

  String get exploreChapters {
    switch (language) {
      case 'te':
        return 'అన్ని అధ్యాయాలను చూడండి';
      case 'hi':
        return 'सभी अध्याय देखें';
      case 'sa':
        return 'सर्वान् अध्यायान् पश्यतु';
      default:
        return 'Explore all chapters';
    }
  }

  String get search {
    switch (language) {
      case 'te':
        return 'శోధన';
      case 'hi':
        return 'खोज';
      case 'sa':
        return 'अन्वेषणम्';
      default:
        return 'Search';
    }
  }

  String get findVersesTopics {
    switch (language) {
      case 'te':
        return 'శ్లోకాలు మరియు అంశాలను కనుగొనండి';
      case 'hi':
        return 'श्लोक और विषय खोजें';
      case 'sa':
        return 'श्लोकान् विषयांश्च अन्वेषयतु';
      default:
        return 'Find verses and topics';
    }
  }

  String get bookmarks {
    switch (language) {
      case 'te':
        return 'బుక్‌మార్క్‌లు';
      case 'hi':
        return 'बुकमार्क';
      case 'sa':
        return 'संगृहीतश्लोकाः';
      default:
        return 'Bookmarks';
    }
  }

  String get savedVerses {
    switch (language) {
      case 'te':
        return 'మీరు సేవ్ చేసిన శ్లోకాలు';
      case 'hi':
        return 'आपके सहेजे गए श्लोक';
      case 'sa':
        return 'भवता संरक्षिताः श्लोकाः';
      default:
        return 'Your saved verses';
    }
  }

  String get settings {
    switch (language) {
      case 'te':
        return 'సెట్టింగ్‌లు';
      case 'hi':
        return 'सेटिंग्स';
      case 'sa':
        return 'विन्यासाः';
      default:
        return 'Settings';
    }
  }

  String get customiseApp {
    switch (language) {
      case 'te':
        return 'యాప్‌ను అనుకూలీకరించండి';
      case 'hi':
        return 'ऐप को अनुकूलित करें';
      case 'sa':
        return 'अनुप्रयोगं अनुकूलयतु';
      default:
        return 'Customise the app';
    }
  }

  String get couldNotLoadVerse {
    switch (language) {
      case 'te':
        return 'నేటి శ్లోకాన్ని లోడ్ చేయలేకపోయాము.';
      case 'hi':
        return 'आज का श्लोक लोड नहीं हो सका।';
      case 'sa':
        return 'अद्यतनः श्लोकः लोडितुं न शक्यते।';
      default:
        return 'Could not load the daily verse.';
    }
  }

  String get retry {
    switch (language) {
      case 'te':
        return 'మళ్లీ ప్రయత్నించండి';
      case 'hi':
        return 'पुनः प्रयास करें';
      case 'sa':
        return 'पुनः प्रयतताम्';
      default:
        return 'Retry';
    }
  }

  String get appearance {
    switch (language) {
      case 'te':
        return 'రూపకల్పన';
      case 'hi':
        return 'दिखावट';
      case 'sa':
        return 'स्वरूपम्';
      default:
        return 'Appearance';
    }
  }

  String get reading {
    switch (language) {
      case 'te':
        return 'పఠనం';
      case 'hi':
        return 'पठन';
      case 'sa':
        return 'पठनम्';
      default:
        return 'Reading';
    }
  }

  String get dailyVerse {
    switch (language) {
      case 'te':
        return 'నేటి శ్లోకం';
      case 'hi':
        return 'आज का श्लोक';
      case 'sa':
        return 'अद्यतनः श्लोकः';
      default:
        return 'Daily Verse';
    }
  }

  String get app {
    switch (language) {
      case 'te':
        return 'యాప్';
      case 'hi':
        return 'ऐप';
      case 'sa':
        return 'अनुप्रयोगः';
      default:
        return 'App';
    }
  }

  String get darkMode {
    switch (language) {
      case 'te':
        return 'డార్క్ మోడ్';
      case 'hi':
        return 'डार्क मोड';
      case 'sa':
        return 'अन्धकार-विधिः';
      default:
        return 'Dark Mode';
    }
  }

  String get darkThemeEnabled {
    switch (language) {
      case 'te':
        return 'డార్క్ థీమ్ ప్రారంభించబడింది';
      case 'hi':
        return 'डार्क थीम सक्षम है';
      case 'sa':
        return 'अन्धकार-विषयः सक्रियः अस्ति';
      default:
        return 'Dark theme is enabled';
    }
  }

  String get useLightTheme {
    switch (language) {
      case 'te':
        return 'లైట్ థీమ్ ఉపయోగించండి';
      case 'hi':
        return 'लाइट थीम का उपयोग करें';
      case 'sa':
        return 'प्रकाश-विषयं प्रयुङ्क्ताम्';
      default:
        return 'Use light theme';
    }
  }

  String get fontSize {
    switch (language) {
      case 'te':
        return 'ఫాంట్ పరిమాణం';
      case 'hi':
        return 'फ़ॉन्ट आकार';
      case 'sa':
        return 'अक्षर-परिमाणम्';
      default:
        return 'Font Size';
    }
  }

  String get adjustReadingTextSize {
    switch (language) {
      case 'te':
        return 'పఠన వచన పరిమాణాన్ని సర్దుబాటు చేయండి';
      case 'hi':
        return 'पठन पाठ का आकार समायोजित करें';
      case 'sa':
        return 'पठन-पाठस्य परिमाणं समायोजयतु';
      default:
        return 'Adjust the reading text size';
    }
  }

  String get px {
    switch (language) {
      case 'te':
        return 'పిక్సెల్';
      case 'hi':
        return 'पिक्सेल';
      case 'sa':
        return 'पिक्सेल';
      default:
        return 'px';
    }
  }

  String get languageLabel {
    switch (language) {
      case 'te':
        return 'భాష';
      case 'hi':
        return 'भाषा';
      case 'sa':
        return 'भाषा';
      default:
        return 'Language';
    }
  }

  String get choosePreferredLanguage {
    switch (language) {
      case 'te':
        return 'మీకు ఇష్టమైన భాషను ఎంచుకోండి';
      case 'hi':
        return 'अपनी पसंदीदा भाषा चुनें';
      case 'sa':
        return 'स्वप्रियभाषां चिनुत';
      default:
        return 'Choose your preferred language';
    }
  }

  String get dailyVerseNotification {
    switch (language) {
      case 'te':
        return 'రోజువారీ శ్లోక నోటిఫికేషన్';
      case 'hi':
        return 'दैनिक श्लोक सूचना';
      case 'sa':
        return 'दैनिक-श्लोक-सूचना';
      default:
        return 'Daily Verse Notification';
    }
  }

  String get dailyVerseRemindersEnabled {
    switch (language) {
      case 'te':
        return 'రోజువారీ శ్లోక రిమైండర్‌లు ప్రారంభించబడ్డాయి';
      case 'hi':
        return 'दैनिक श्लोक अनुस्मारक सक्षम हैं';
      case 'sa':
        return 'दैनिक-श्लोक-स्मरणानि सक्रियाणि सन्ति';
      default:
        return 'Daily verse reminders are enabled';
    }
  }

  String get dailyVerseRemindersDisabled {
    switch (language) {
      case 'te':
        return 'రోజువారీ శ్లోక రిమైండర్‌లు నిలిపివేయబడ్డాయి';
      case 'hi':
        return 'दैनिक श्लोक अनुस्मारक अक्षम हैं';
      case 'sa':
        return 'दैनिक-श्लोक-स्मरणानि निष्क्रियाणि सन्ति';
      default:
        return 'Daily verse reminders are disabled';
    }
  }

  String get notificationsCouldNotBeConfigured {
    switch (language) {
      case 'te':
        return 'ఈ పరికరంలో నోటిఫికేషన్‌లను సెటప్ చేయలేకపోయాము.';
      case 'hi':
        return 'इस डिवाइस पर सूचनाएँ कॉन्फ़िगर नहीं की जा सकीं।';
      case 'sa':
        return 'अस्मिन् उपकरणे सूचनाः विन्यस्तुं न शक्यन्ते।';
      default:
        return 'Notifications could not be configured on this device.';
    }
  }

  String get receiveVerseEveryDay {
    switch (language) {
      case 'te':
        return 'ప్రతిరోజూ మీ ఫోన్‌లో భగవద్గీత శ్లోకాన్ని పొందండి.';
      case 'hi':
        return 'हर दिन अपने फ़ोन पर भगवद्गीता का श्लोक पाएँ।';
      case 'sa':
        return 'प्रतिदिन स्वदूरवाण्यां भगवद्गीताश्लोकं प्राप्नुत।';
      default:
        return 'Receive a Bhagavad Gita verse on your phone every day.';
    }
  }

  String get deliveryTime {
    switch (language) {
      case 'te':
        return 'డెలివరీ సమయం';
      case 'hi':
        return 'भेजने का समय';
      case 'sa':
        return 'प्रेषण-समयः';
      default:
        return 'Delivery Time';
    }
  }

  String get chooseVerseDeliveryTime {
    switch (language) {
      case 'te':
        return 'శ్లోకం ఎప్పుడు అందుకోవాలో ఎంచుకోండి';
      case 'hi':
        return 'श्लोक प्राप्त करने का समय चुनें';
      case 'sa':
        return 'श्लोकप्राप्तेः समयं चिनुत';
      default:
        return 'Choose when you would like to receive the verse';
    }
  }
}
