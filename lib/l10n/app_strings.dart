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

  static AppStrings read(BuildContext context) {
    return AppStrings(context.read<LanguageProvider>().languageCode);
  }

  String _localized(
    String english,
    String telugu,
    String hindi,
    String sanskrit,
  ) {
    return switch (language) {
      'te' => telugu,
      'hi' => hindi,
      'sa' => sanskrit,
      _ => english,
    };
  }

  String verseReference(int chapterNumber, int verseNumber) =>
      '${chapter(chapterNumber)} • ${verse(verseNumber)}';

  String get goBack =>
      _localized('Go Back', 'వెనక్కి వెళ్లండి', 'वापस जाएँ', 'प्रतिगच्छतु');

  String get noChapters => _localized(
    'No chapters found.',
    'అధ్యాయాలు కనపడలేదు.',
    'कोई अध्याय नहीं मिला।',
    'अध्यायाः न प्राप्ताः।',
  );

  String get exploreGita => _localized(
    'Explore the Gita',
    'గీతను అన్వేషించండి',
    'गीता का अन्वेषण करें',
    'गीताम् अन्वेषयतु',
  );

  String get loadChaptersError => _localized(
    'Could not load the chapters.',
    'అధ్యాయాలను తెరవలేకపోయాము.',
    'अध्याय लोड नहीं हो सके।',
    'अध्यायान् उद्घाटयितुं न शक्यते।',
  );

  String get noVerses => _localized(
    'No verses found',
    'శ్లోకాలు కనపడలేదు',
    'कोई श्लोक नहीं मिला',
    'श्लोकाः न प्राप्ताः',
  );

  String get openVerseError => _localized(
    'Could not open the selected verse.',
    'ఎంచుకున్న శ్లోకాన్ని తెరవలేకపోయాము.',
    'चुना हुआ श्लोक नहीं खुल सका।',
    'चयनितं श्लोकम् उद्घाटयितुं न शक्यते।',
  );

  String get myBookmarks => _localized(
    'My Bookmarks',
    'నా బుక్‌మార్క్‌లు',
    'मेरे बुकमार्क',
    'मम चिह्नितश्लोकाः',
  );

  String get savedWisdom => _localized(
    'YOUR SAVED WISDOM',
    'మీరు భద్రపరచిన జ్ఞానం',
    'आपका सहेजा हुआ ज्ञान',
    'भवता रक्षितं ज्ञानम्',
  );

  String get yourSavedVerses => _localized(
    'Your Saved Verses',
    'మీరు భద్రపరచిన శ్లోకాలు',
    'आपके सहेजे हुए श्लोक',
    'भवता रक्षिताः श्लोकाः',
  );

  String get emptyBookmarks => _localized(
    'You have not bookmarked any verses yet.\n\nWhile reading the Bhagavad '
        'Gita, tap the bookmark icon to save verses that inspire you.',
    'మీరు ఇంకా ఏ శ్లోకాన్నీ భద్రపరచలేదు.\n\nభగవద్గీత చదువుతున్నప్పుడు మీకు '
        'స్ఫూర్తినిచ్చే శ్లోకాలను భద్రపరచడానికి బుక్‌మార్క్ గుర్తును తాకండి.',
    'आपने अभी तक कोई श्लोक सहेजा नहीं है।\n\nभगवद्गीता पढ़ते समय प्रेरक श्लोक'
        ' सहेजने के लिए बुकमार्क चिह्न दबाएँ।',
    'भवता अद्यापि कोऽपि श्लोकः न रक्षितः।\n\nभगवद्गीतायाः पठने प्रेरकान् '
        'श्लोकान् रक्षितुं चिह्नं स्पृशतु।',
  );

  String get searchGita => _localized(
    'Search Gita',
    'గీతలో వెతకండి',
    'गीता में खोजें',
    'गीतायाम् अन्वेषयतु',
  );

  String get searchPlaceholder => _localized(
    'Search karma, yoga, Krishna...',
    'కర్మ, యోగం, కృష్ణుడు వంటివి వెతకండి…',
    'कर्म, योग, कृष्ण आदि खोजें…',
    'कर्म योगः कृष्णः इत्यादीन् अन्वेषयतु…',
  );

  String get clearSearch => _localized(
    'Clear search',
    'వెతుకులాటను తొలగించండి',
    'खोज मिटाएँ',
    'अन्वेषणं मार्जयतु',
  );

  String get searchHint => _localized(
    'Try a topic such as karma, yoga or dharma, or search by chapter and '
        'verse, such as 2:47.',
    'కర్మ, యోగం లేదా ధర్మం వంటి అంశాన్ని లేదా 2:47 వంటి అధ్యాయ, శ్లోక సంఖ్యను'
        ' వెతకండి.',
    'कर्म, योग या धर्म जैसे विषय से खोजें, या 2:47 जैसे अध्याय और श्लोक की '
        'संख्या लिखें।',
    'कर्म योगः धर्मः इत्यादिविषयम् अथवा 2:47 इव अध्यायश्लोकसङ्ख्यां लिखतु।',
  );

  String get searchAgain => _localized(
    'Try a different word, topic or verse number.',
    'మరో పదం, అంశం లేదా శ్లోక సంఖ్యతో వెతకండి.',
    'कोई दूसरा शब्द, विषय या श्लोक संख्या आज़माएँ।',
    'अन्यं शब्दं विषयं वा श्लोकसङ्ख्यां प्रयुङ्क्ताम्।',
  );

  String get share => _localized('Share', 'పంచుకోండి', 'साझा करें', 'संविभजतु');

  String get explain =>
      _localized('Explain', 'వివరించండి', 'समझाएँ', 'व्याख्यातु');

  String get previous => _localized('Previous', 'మునుపటి', 'पिछला', 'पूर्वः');

  String get next => _localized('Next', 'తరువాతి', 'अगला', 'अग्रिमः');

  String get bookmarkVerse => _localized(
    'Bookmark verse',
    'శ్లోకాన్ని భద్రపరచండి',
    'श्लोक सहेजें',
    'श्लोकं रक्षतु',
  );

  String get removeBookmark => _localized(
    'Remove bookmark',
    'బుక్‌మార్క్ తొలగించండి',
    'बुकमार्क हटाएँ',
    'चिह्नम् अपसारयतु',
  );

  String get bookmarkAdded => _localized(
    'Verse added to bookmarks',
    'శ్లోకం భద్రపరచబడింది',
    'श्लोक सहेज लिया गया',
    'श्लोकः रक्षितः',
  );

  String get bookmarkRemoved => _localized(
    'Verse removed from bookmarks',
    'శ్లోకం బుక్‌మార్క్‌ల నుంచి తొలగించబడింది',
    'श्लोक बुकमार्क से हटाया गया',
    'श्लोकः चिह्नितसूच्याः अपसारितः',
  );

  String get sanskrit =>
      _localized('Sanskrit', 'సంస్కృతం', 'संस्कृत', 'संस्कृतम्');

  String get transliteration => _localized(
    'Transliteration',
    'లిప్యంతరీకరణ',
    'लिप्यंतरण',
    'लिप्यन्तरणम्',
  );

  String get translation =>
      _localized('Translation', 'అనువాదం', 'अनुवाद', 'अनुवादः');

  String get detailedMeaning => _localized(
    'Detailed Meaning',
    'వివరణాత్మక అర్థం',
    'विस्तृत अर्थ',
    'विस्तृतार्थः',
  );

  String get detailedMeaningPending => _localized(
    'Detailed Meaning (existing commentary)',
    'వివరణాత్మక అర్థం (ప్రస్తుత వ్యాఖ్యానం)',
    'विस्तृत अर्थ (वर्तमान टिप्पणी)',
    'विस्तृतार्थः (वर्तमानव्याख्या)',
  );

  String get practicalWisdom => _localized(
    'Practical Wisdom',
    'ఆచరణాత్మక జ్ఞానం',
    'व्यावहारिक ज्ञान',
    'व्यावहारिकज्ञानम्',
  );

  String get listenToShloka => _localized(
    'Listen to Shloka',
    'శ్లోకం వినండి',
    'श्लोक सुनें',
    'श्लोकं शृणुत',
  );

  String get audioComingSoon => _localized(
    'Audio coming soon',
    'శ్రవణ సదుపాయం త్వరలో',
    'ऑडियो जल्द उपलब्ध होगा',
    'श्रवणसुविधा शीघ्रम् उपलब्धा भविष्यति',
  );

  String get commentary =>
      _localized('Commentary', 'వ్యాఖ్యానం', 'टीका', 'टीका');

  String get commentaryPending => _localized(
    'Commentary will be added soon.',
    'వ్యాఖ్యానం త్వరలో జోడించబడుతుంది.',
    'टीका जल्द जोड़ी जाएगी।',
    'टीका शीघ्रं योजयिष्यते।',
  );

  String get simpleMeaning =>
      _localized('Simple Meaning', 'సరళమైన అర్థం', 'सरल अर्थ', 'सरलार्थः');

  String get lifeLesson =>
      _localized('Life Lesson', 'జీవిత పాఠం', 'जीवन की सीख', 'जीवनोपदेशः');

  String get modernExample => _localized(
    'Modern Example',
    'ఆధునిక ఉదాహరణ',
    'आधुनिक उदाहरण',
    'आधुनिकम् उदाहरणम्',
  );

  String get reflection =>
      _localized('Reflection', 'మననం', 'चिंतन', 'चिन्तनम्');

  String get meditation =>
      _localized('Meditation', 'ధ్యానం', 'ध्यान', 'ध्यानम्');

  String get keywords =>
      _localized('Keywords', 'ముఖ్య పదాలు', 'मुख्य शब्द', 'मुख्यशब्दाः');

  String get explanation =>
      _localized('Explanation', 'వివరణ', 'व्याख्या', 'व्याख्या');

  String get wordMeaning =>
      _localized('Word Meaning', 'పదాల అర్థాలు', 'शब्दार्थ', 'शब्दार्थः');

  String get shortStory =>
      _localized('A Short Story', 'ఒక చిన్న కథ', 'एक छोटी कहानी', 'लघुकथा');

  String get lesson => _localized('Lesson', 'పాఠం', 'सीख', 'उपदेशः');

  String get aiExplanation => _localized(
    'AI Explanation',
    'కృత్రిమ మేధ వివరణ',
    'एआई व्याख्या',
    'कृत्रिमबुद्धेः व्याख्या',
  );

  String get preparingExplanation => _localized(
    'Preparing your explanation...',
    'వివరణ సిద్ధమవుతోంది…',
    'व्याख्या तैयार हो रही है…',
    'व्याख्या सज्जीक्रियते…',
  );

  String get loadExplanationError => _localized(
    'Unable to load explanation',
    'వివరణ అందుబాటులో లేదు',
    'व्याख्या प्राप्त नहीं हो सकी',
    'व्याख्या न प्राप्ता',
  );

  String get gitaWisdom => _localized(
    'Wisdom of the Bhagavad Gita',
    'భగవద్గీత జ్ఞానం',
    'भगवद्गीता का ज्ञान',
    'भगवद्गीतायाः ज्ञानम्',
  );

  String get reminderUpdateError => _localized(
    'Could not update daily reminder time.',
    'రోజువారీ గుర్తింపు సమయాన్ని మార్చలేకపోయాము.',
    'दैनिक अनुस्मारक का समय बदल नहीं सका।',
    'दैनिकस्मारकस्य समयः परिवर्तयितुं न शक्यते।',
  );

  String get appStoreError => _localized(
    'App store could not be opened.',
    'యాప్ స్టోర్ తెరవలేకపోయాము.',
    'ऐप स्टोर नहीं खुल सका।',
    'अनुप्रयोगापणः उद्घाटयितुं न शक्यते।',
  );

  String get personalise => _localized(
    'Personalise Your Experience',
    'మీ అనుభవాన్ని అనుకూలీకరించండి',
    'अपना अनुभव अनुकूलित करें',
    'स्वानुभवं अनुकूलयतु',
  );

  String get personaliseDescription => _localized(
    'Make your Gita reading experience your own.',
    'గీత పఠనాన్ని మీకు అనుకూలంగా మార్చుకోండి.',
    'गीता पढ़ने का अनुभव अपनी पसंद के अनुसार बदलें।',
    'गीतापठनं स्वेच्छया अनुकूलयतु।',
  );

  String get shareApp => _localized(
    'Share App',
    'యాప్‌ను పంచుకోండి',
    'ऐप साझा करें',
    'अनुप्रयोगं संविभजतु',
  );

  String get shareAppHint => _localized(
    'Share Bhagavad Gita with others',
    'భగవద్గీత యాప్‌ను ఇతరులతో పంచుకోండి',
    'भगवद्गीता ऐप दूसरों के साथ साझा करें',
    'भगवद्गीतानुप्रयोगम् अन्यैः सह संविभजतु',
  );

  String get shareAppMessage => _localized(
    'Bhagavad Gita App\n\nExplore the Bhagavad Gita, read verses, search '
        'teachings, and save your favourite verses.\n\nBhagavad Gita',
    'భగవద్గీత యాప్\n\nగీతను అన్వేషించండి, శ్లోకాలు చదవండి, బోధనలు వెతకండి, '
        'మీకు ఇష్టమైన శ్లోకాలను భద్రపరచండి.\n\nభగవద్గీత',
    'भगवद्गीता ऐप\n\nगीता का अन्वेषण करें, श्लोक पढ़ें, उपदेश खोजें और अपने '
        'पसंदीदा श्लोक सहेजें।\n\nभगवद्गीता',
    'भगवद्गीतानुप्रयोगः\n\nगीताम् अन्वेषयतु, श्लोकान् पठतु, उपदेशान् '
        'अन्वेषयतु, प्रियश्लोकांश्च रक्षतु।\n\nभगवद्गीता',
  );

  String get rateApp => _localized(
    'Rate App',
    'యాప్‌కు రేటింగ్ ఇవ్వండి',
    'ऐप को रेटिंग दें',
    'अनुप्रयोगं मूल्याङ्कयतु',
  );

  String get rateAppHint => _localized(
    'Rate your experience',
    'మీ అనుభవానికి రేటింగ్ ఇవ్వండి',
    'अपने अनुभव को रेटिंग दें',
    'स्वानुभवं मूल्याङ्कयतु',
  );

  String get about =>
      _localized('About', 'యాప్ గురించి', 'ऐप के बारे में', 'अनुप्रयोगविषये');

  String get privacyPolicy => _localized(
    'Privacy Policy',
    'గోప్యతా విధానం',
    'गोपनीयता नीति',
    'गोपनीयतानीतिः',
  );

  String get reminderBody => _localized(
    'Take a moment to read today’s verse.',
    'నేటి శ్లోకాన్ని చదవడానికి కాసేపు కేటాయించండి.',
    'आज का श्लोक पढ़ने के लिए कुछ समय निकालें।',
    'अद्यतनं श्लोकं पठितुं क्षणं ददातु।',
  );

  String get reminderChannelDescription => _localized(
    'Daily Bhagavad Gita verse reminders',
    'రోజువారీ భగవద్గీత శ్లోక గుర్తింపులు',
    'भगवद्गीता के दैनिक श्लोक के अनुस्मारक',
    'भगवद्गीताश्लोकानां दैनिकस्मारकाणि',
  );

  String get features =>
      _localized('Features', 'విశేషాలు', 'विशेषताएँ', 'विशेषाः');

  String get aboutDescription => _localized(
    'A simple and peaceful way to explore the Bhagavad Gita, read its verses,'
        ' reflect on their meanings, and apply their teachings to everyday life.',
    'భగవద్గీతను అన్వేషించడానికి, శ్లోకాలు చదవడానికి, వాటి అర్థాలను మననం '
        'చేయడానికి, బోధనలను నిత్యజీవితంలో ఆచరించడానికి ఒక సరళమైన మార్గం.',
    'भगवद्गीता को समझने, उसके श्लोक पढ़ने, उनके अर्थों पर चिंतन करने और उनकी '
        'शिक्षाओं को दैनिक जीवन में अपनाने का एक सरल और शांत तरीका।',
    'भगवद्गीताम् अन्वेष्टुं तस्याः श्लोकान् पठितुं तदर्थान् चिन्तयितुं '
        'तदुपदेशांश्च दैनन्दिनजीवने प्रयोक्तुं सरलः शान्तश्च मार्गः।',
  );

  String get aboutRead => _localized(
    'Explore all 18 chapters and 700 verses',
    'మొత్తం 18 అధ్యాయాలు, 700 శ్లోకాలను అన్వేషించండి',
    'सभी 18 अध्याय और 700 श्लोक पढ़ें',
    'सर्वान् 18 अध्यायान् 700 श्लोकांश्च पठतु',
  );

  String get aboutSearch => _localized(
    'Search verses, teachings and keywords',
    'శ్లోకాలు, బోధనలు, ముఖ్య పదాలను వెతకండి',
    'श्लोक, शिक्षाएँ और मुख्य शब्द खोजें',
    'श्लोकान् उपदेशान् मुख्यशब्दांश्च अन्वेषयतु',
  );

  String get aboutSave => _localized(
    'Save and revisit your favourite verses',
    'ఇష్టమైన శ్లోకాలను భద్రపరచి మళ్లీ చదవండి',
    'प्रिय श्लोक सहेजें और फिर से पढ़ें',
    'प्रियश्लोकान् रक्षतु पुनः पठतु च',
  );

  String get aboutShare => _localized(
    'Share verses with others',
    'శ్లోకాలను ఇతరులతో పంచుకోండి',
    'श्लोक दूसरों के साथ साझा करें',
    'श्लोकान् अन्यैः सह संविभजतु',
  );

  String get aboutThemes => _localized(
    'Light and dark reading modes',
    'లైట్, డార్క్ పఠన మోడ్‌లు',
    'उजला और गहरा पठन मोड',
    'प्रकाशितं तमोमयं च पठनरूपम्',
  );

  String get aboutFooter => _localized(
    'Made for reading, reflection and learning.',
    'పఠనం, మననం, అభ్యాసం కోసం రూపొందించబడింది.',
    'पठन, चिंतन और सीखने के लिए बनाया गया।',
    'पठनाय चिन्तनाय अध्ययनाय च निर्मितम्।',
  );

  String get introduction =>
      _localized('Introduction', 'పరిచయం', 'परिचय', 'परिचयः');

  String get privacyIntro => _localized(
    'This Privacy Policy explains how the Bhagavad Gita app handles '
        'information when you use the application.',
    'భగవద్గీత యాప్‌ను ఉపయోగించినప్పుడు అది సమాచారాన్ని ఎలా నిర్వహిస్తుందో ఈ '
        'గోప్యతా విధానం వివరిస్తుంది.',
    'यह गोपनीयता नीति बताती है कि भगवद्गीता ऐप इस्तेमाल के दौरान जानकारी को '
        'कैसे संभालता है।',
    'भगवद्गीतानुप्रयोगस्य उपयोगकाले सूचना कथं व्यवह्रियते इति एषा '
        'गोपनीयतानीतिः विवृणोति।',
  );

  String get privacyCollectHeading => _localized(
    'Information We Collect',
    'మేము సేకరించే సమాచారం',
    'हम कौन-सी जानकारी एकत्र करते हैं',
    'सङ्गृहीता सूचना',
  );

  String get privacyCollect => _localized(
    'The app is designed to provide access to Bhagavad Gita content, search '
        'functionality, bookmarks and reading preferences. The app does not '
        'require you to create an account or provide personal information to use '
        'its core features.',
    'ఈ యాప్ భగవద్గీత విషయాలు, శోధన, బుక్‌మార్క్‌లు, పఠన ప్రాధాన్యాలను '
        'అందిస్తుంది. ప్రధాన సదుపాయాల కోసం ఖాతా సృష్టించడం లేదా వ్యక్తిగత సమాచారం'
        ' ఇవ్వడం అవసరం లేదు.',
    'ऐप भगवद्गीता की सामग्री, खोज, बुकमार्क और पठन प्राथमिकताएँ उपलब्ध कराता '
        'है। इसकी मुख्य सुविधाओं के लिए खाता बनाना या व्यक्तिगत जानकारी देना '
        'ज़रूरी नहीं है।',
    'अनुप्रयोगः गीताविषयान्, अन्वेषणं, चिह्नितश्लोकान् पठनविकल्पांश्च '
        'प्रददाति। प्रधानसुविधानाम् उपयोगाय लेखासृजनं वैयक्तिकसूचनाप्रदानं वा '
        'नापेक्षितम्।',
  );

  String get privacyBookmarksHeading => _localized(
    'Bookmarks and Settings',
    'బుక్‌మార్క్‌లు, సెట్టింగ్‌లు',
    'बुकमार्क और सेटिंग्स',
    'चिह्नितश्लोकाः विन्यासाश्च',
  );

  String get privacyBookmarks => _localized(
    'Bookmarks and certain app preferences, such as font size and theme '
        'settings, may be stored locally on your device. This information is used'
        ' only to provide the corresponding app functionality.',
    'బుక్‌మార్క్‌లు, అక్షర పరిమాణం, థీమ్ వంటి కొన్ని ఎంపికలు మీ పరికరంలోనే '
        'భద్రపరచబడవచ్చు. వాటికి సంబంధించిన సదుపాయాలను అందించడానికే ఈ సమాచారం '
        'ఉపయోగించబడుతుంది.',
    'बुकमार्क और फ़ॉन्ट आकार व थीम जैसी कुछ प्राथमिकताएँ आपके डिवाइस पर '
        'स्थानीय रूप से सहेजी जा सकती हैं। यह जानकारी केवल संबंधित सुविधाओं के '
        'लिए उपयोग होती है।',
    'चिह्नितश्लोकाः, अक्षरपरिमाणादयः केचन विन्यासाश्च स्वयन्त्रे रक्षिताः '
        'स्युः। एषा सूचना तत्सम्बद्धसुविधायै एव उपयुज्यते।',
  );

  String get privacySharingHeading =>
      _localized('Sharing', 'పంచుకోవడం', 'साझा करना', 'संविभागः');

  String get privacySharing => _localized(
    'When you choose to share a verse or share the app, the content is passed'
        ' to the sharing functionality provided by your device and operating '
        'system.',
    'శ్లోకాన్ని లేదా యాప్‌ను పంచుకున్నప్పుడు, ఆ విషయం మీ పరికరం, ఆపరేటింగ్ '
        'సిస్టమ్ అందించే పంచుకునే సదుపాయానికి పంపబడుతుంది.',
    'श्लोक या ऐप साझा करते समय सामग्री आपके डिवाइस और ऑपरेटिंग सिस्टम की '
        'साझाकरण सुविधा को भेजी जाती है।',
    'श्लोकम् अनुप्रयोगं वा संविभजितुं चिते सति विषयः यन्त्रस्य '
        'सञ्चालनतन्त्रस्य च संविभागसुविधायै प्रेष्यते।',
  );

  String get privacyThirdPartyHeading => _localized(
    'Third-Party Services',
    'మూడవ పక్ష సేవలు',
    'तृतीय-पक्ष सेवाएँ',
    'तृतीयपक्षसेवाः',
  );

  String get privacyThirdParty => _localized(
    'The app may use third-party Flutter packages and platform services to '
        'provide features such as sharing and local storage. These services may '
        'have their own privacy policies.',
    'పంచుకోవడం, స్థానిక భద్రపరచడం వంటి సదుపాయాల కోసం యాప్ మూడవ పక్ష Flutter '
        'ప్యాకేజీలు, ప్లాట్‌ఫారమ్ సేవలు ఉపయోగించవచ్చు. ఆ సేవలకు సొంత గోప్యతా '
        'విధానాలు ఉండవచ్చు.',
    'साझाकरण और स्थानीय संग्रह जैसी सुविधाओं के लिए ऐप तृतीय-पक्ष Flutter '
        'पैकेज और प्लेटफ़ॉर्म सेवाएँ इस्तेमाल कर सकता है। उन सेवाओं की अपनी '
        'गोपनीयता नीतियाँ हो सकती हैं।',
    'संविभागस्य स्थानीयसङ्ग्रहस्य च कृते अनुप्रयोगः तृतीयपक्षस्य '
        'Flutter-सङ्कुलानि मञ्चसेवाश्च उपयोक्तुं शक्नोति। तासां सेवानां स्वकीयाः '
        'गोपनीयतानीतयः स्युः।',
  );

  String get privacySecurityHeading => _localized(
    'Data Security',
    'డేటా భద్రత',
    'डेटा सुरक्षा',
    'दत्तांशसुरक्षा',
  );

  String get privacySecurity => _localized(
    'We aim to keep app data limited to what is necessary for the '
        'application\'s functionality. Local preferences and bookmarks remain on '
        'your device unless you choose to share information using another '
        'application.',
    'యాప్ పని చేయడానికి అవసరమైన సమాచారానికే డేటాను పరిమితం చేయడం మా లక్ష్యం. '
        'మరో యాప్ ద్వారా మీరు సమాచారాన్ని పంచుకుంటే తప్ప, స్థానిక ఎంపికలు, '
        'బుక్‌మార్క్‌లు మీ పరికరంలోనే ఉంటాయి.',
    'हम ऐप का डेटा उसकी कार्यक्षमता के लिए आवश्यक जानकारी तक सीमित रखने का '
        'प्रयास करते हैं। स्थानीय प्राथमिकताएँ और बुकमार्क आपके डिवाइस पर रहते '
        'हैं, जब तक आप किसी अन्य ऐप से जानकारी साझा नहीं करते।',
    'अनुप्रयोगस्य कार्याय यावती सूचना आवश्यकी तावत्येव स्थापयितुम् इच्छामः। '
        'अन्येन अनुप्रयोगेण सूचनां संविभजितुं न चिनोति चेत् स्थानीयविकल्पाः '
        'चिह्नितश्लोकाश्च स्वयन्त्रे तिष्ठन्ति।',
  );

  String get privacyChildrenHeading => _localized(
    'Children\'s Privacy',
    'పిల్లల గోప్యత',
    'बच्चों की गोपनीयता',
    'बालानां गोपनीयता',
  );

  String get privacyChildren => _localized(
    'The app does not intentionally collect personal information from '
        'children or other users.',
    'పిల్లల నుంచి లేదా ఇతర వినియోగదారుల నుంచి యాప్ ఉద్దేశపూర్వకంగా వ్యక్తిగత '
        'సమాచారం సేకరించదు.',
    'ऐप जानबूझकर बच्चों या अन्य उपयोगकर्ताओं से व्यक्तिगत जानकारी एकत्र नहीं '
        'करता।',
    'अनुप्रयोगः बालेभ्यः अन्येभ्यो वा उपयोक्तृभ्यः वैयक्तिकसूचनां साभिप्रायं '
        'न सङ्गृह्णाति।',
  );

  String get privacyChangesHeading => _localized(
    'Changes to This Policy',
    'ఈ విధానంలో మార్పులు',
    'इस नीति में बदलाव',
    'अस्याः नीतेः परिवर्तनानि',
  );

  String get privacyChanges => _localized(
    'This Privacy Policy may be updated when the app\'s features or data '
        'practices change. Any updated version will be made available within the '
        'application.',
    'యాప్ సదుపాయాలు లేదా డేటా నిర్వహణ మారినప్పుడు ఈ విధానం నవీకరించబడవచ్చు. '
        'నవీకరించిన సంచిక యాప్‌లో అందుబాటులో ఉంటుంది.',
    'ऐप की सुविधाएँ या डेटा प्रथाएँ बदलने पर यह नीति अद्यतन की जा सकती है। '
        'अद्यतन संस्करण ऐप में उपलब्ध कराया जाएगा।',
    'अनुप्रयोगस्य सुविधासु दत्तांशव्यवहारे वा परिवर्तिते सति एषा नीतिः '
        'नवीक्रियेत। नूतनं संस्करणम् अनुप्रयोगे उपलब्धं भविष्यति।',
  );

  String get privacyContactHeading =>
      _localized('Contact', 'సంప్రదించండి', 'संपर्क', 'सम्पर्कः');

  String get privacyContact => _localized(
    'If you have questions about this Privacy Policy or the app, please use '
        'the contact information provided with the app or its distribution '
        'listing.',
    'గోప్యతా విధానం లేదా యాప్ గురించి ప్రశ్నలు ఉంటే, యాప్‌లో లేదా దాని పంపిణీ'
        ' పేజీలో ఇచ్చిన సంప్రదింపు వివరాలను ఉపయోగించండి.',
    'इस गोपनीयता नीति या ऐप पर प्रश्न हों तो ऐप या उसके वितरण पृष्ठ पर दी गई '
        'संपर्क जानकारी का उपयोग करें।',
    'गोपनीयतानीतिम् अनुप्रयोगं वा अधिकृत्य प्रश्नाः सन्ति चेत् अनुप्रयोगे '
        'वितरणपृष्ठे वा प्रदत्तां सम्पर्कसूचनाम् उपयुङ्क्ताम्।',
  );

  String get privacyUpdated => _localized(
    'Last updated: September 2026',
    'చివరి నవీకరణ: సెప్టెంబర్ 2026',
    'अंतिम अद्यतन: सितंबर 2026',
    'अन्तिमं नवीकरणम्: सेप्टेम्बर 2026',
  );

  String version(String version) => _localized(
    'Version $version',
    'సంచిక $version',
    'संस्करण $version',
    'संस्करणम् $version',
  );

  String chaptersCount(int count) => count == 1
      ? _localized('1 chapter', '1 అధ్యాయం', '1 अध्याय', '1 अध्यायः')
      : _localized(
          '$count chapters',
          '$count అధ్యాయాలు',
          '$count अध्याय',
          '$count अध्यायाः',
        );

  String versesCount(int count) => count == 1
      ? _localized('1 verse', '1 శ్లోకం', '1 श्लोक', '1 श्लोकः')
      : _localized(
          '$count verses',
          '$count శ్లోకాలు',
          '$count श्लोक',
          '$count श्लोकाः',
        );

  String resultsCount(int count) => count == 1
      ? _localized(
          '1 verse found',
          '1 శ్లోకం దొరికింది',
          '1 श्लोक मिला',
          '1 श्लोकः प्राप्तः',
        )
      : _localized(
          '$count verses found',
          '$count శ్లోకాలు దొరికాయి',
          '$count श्लोक मिले',
          '$count श्लोकाः प्राप्ताः',
        );

  String savedCount(int count) => count == 1
      ? _localized(
          '1 verse saved for reflection',
          'మననం కోసం 1 శ్లోకం భద్రపరిచారు',
          'चिंतन के लिए 1 श्लोक सहेजा गया',
          'चिन्तनाय 1 श्लोकः रक्षितः',
        )
      : _localized(
          '$count verses saved for reflection',
          'మననం కోసం $count శ్లోకాలు భద్రపరిచారు',
          'चिंतन के लिए $count श्लोक सहेजे गए',
          'चिन्तनाय $count श्लोकाः रक्षिताः',
        );

  String verseMissing(int chapter, int verse) => _localized(
    'Verse $chapter.$verse could not be found.',
    '$chapter.$verse శ్లోకం కనపడలేదు.',
    'श्लोक $chapter.$verse नहीं मिला।',
    '$chapter.$verse श्लोकः न प्राप्तः।',
  );

  String availableVerses(int available, int expected) => _localized(
    '$available of $expected verses available',
    '$expected శ్లోకాలలో $available అందుబాటులో ఉన్నాయి',
    '$expected में से $available श्लोक उपलब्ध हैं',
    '$expected श्लोकेषु $available उपलब्धाः',
  );

  String loadChapterError(int chapter) => _localized(
    'Could not load Chapter $chapter.',
    '$chapterవ అధ్యాయాన్ని తెరవలేకపోయాము.',
    'अध्याय $chapter लोड नहीं हो सका।',
    '$chapter अध्यायम् उद्घाटयितुं न शक्यते।',
  );

  String speakerQuestion(String speaker) => _localized(
    'Question from $speaker',
    '$speaker అడిగిన ప్రశ్న',
    '$speaker का प्रश्न',
    '$speaker इत्यस्य प्रश्नः',
  );

  String reminderUpdated(String time) => _localized(
    'Daily reminder updated to $time',
    'రోజువారీ గుర్తింపు సమయం $timeకి మార్చబడింది',
    'दैनिक अनुस्मारक का समय $time कर दिया गया',
    'दैनिकस्मारकस्य समयः $time इति परिवर्तितः',
  );

  String reminderAt(String time) => _localized(
    'Receive your daily verse at $time',
    'మీ రోజువారీ శ్లోకాన్ని $timeకి పొందండి',
    'अपना दैनिक श्लोक $time पर पाएँ',
    'दैनिकं श्लोकं $time समये प्राप्नोतु',
  );
}
