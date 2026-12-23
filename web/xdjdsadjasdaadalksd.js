var FirebaseOptions=(
      apiKey:"",
      authDomain:"",
      projectId:"",
      storageBucket:"",
      messagingSenderId:"",
      appId:"",
      measurementId: ""
  );
  firebase.initializeApp(FirebaseOptions);
   var messaging=firebase.messaging();
   messaging.usePublicVapiKey("dQnygQMNXtGAJaEXXg4djHCMttwRvl5-E8c66GUi04o");
