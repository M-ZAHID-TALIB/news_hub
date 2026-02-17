import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for macos - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      case TargetPlatform.windows:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for windows - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      case TargetPlatform.linux:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for linux - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyAeWUJa6X4ZHS4WZPWFR-kn8SbDTczmjYQ',
    appId: '1:624216046049:web:f17fc137b5d396703f7aa0',
    messagingSenderId: '624216046049',
    projectId: 'ai-pos-201df',
    authDomain: 'ai-pos-201df.firebaseapp.com',
    storageBucket: 'ai-pos-201df.firebasestorage.app',
    measurementId: 'G-E6F53TZZ8X',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyBQdoP25gWg-o2hUOIAq3aypMvzPs_xJhY',
    appId: '1:624216046049:android:7019280be4c84f153f7aa0',
    messagingSenderId: '624216046049',
    projectId: 'ai-pos-201df',
    storageBucket: 'ai-pos-201df.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyDwOvYNbjDEw6irSQYZz-6x-3-gw1sSGr8',
    appId: '1:624216046049:ios:0180416a7dcf1d753f7aa0',
    messagingSenderId: '624216046049',
    projectId: 'ai-pos-201df',
    storageBucket: 'ai-pos-201df.firebasestorage.app',
    iosBundleId: 'com.example.newsReaderApp',
  );
}
