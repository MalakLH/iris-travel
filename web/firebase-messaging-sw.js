
importScripts("https://www.gstatic.com/firebasejs/8.10.0/firebase-app.js");
importScripts("https://www.gstatic.com/firebasejs/8.10.0/firebase-messaging.js");

// Use the config you just shared here:
firebase.initializeApp({
  apiKey: "AIzaSyDR711BLcicES1uVKDdU27KfAO10M_a_uc",
  authDomain: "iris-travel-27cea.firebaseapp.com",
  projectId: "iris-travel-27cea",
  storageBucket: "iris-travel-27cea.firebasestorage.app",
  messagingSenderId: "539833225120",
  appId: "1:539833225120:web:8d8051f08b77f5d7e81ec5"
});

const messaging = firebase.messaging();

// Background handler for Web
messaging.onBackgroundMessage((payload) => {
  console.log('Received background message ', payload);
  const notificationTitle = payload.notification.title;
  const notificationOptions = {
    body: payload.notification.body,
    icon: '/icons/Icon-192.png' // Make sure this path is correct
  };

  self.registration.showNotification(notificationTitle, notificationOptions);
});