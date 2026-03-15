importScripts("https://www.gstatic.com/firebasejs/10.7.0/firebase-app-compat.js");
importScripts("https://www.gstatic.com/firebasejs/10.7.0/firebase-messaging-compat.js");

firebase.initializeApp({
  apiKey: "AIzaSyAX5ou-lbo_DIp4IIuCkddfdU1tFPnM1S4",
  authDomain: "chats-cecf0.firebaseapp.com",
  projectId: "chats-cecf0",
  storageBucket: "chats-cecf0.firebasestorage.app",
  messagingSenderId: "519869936032",
  appId: "1:519869936032:web:da7240ffa4e691446874c5",
  measurementId: "G-H8EX52BGLC"
});

const messaging = firebase.messaging();