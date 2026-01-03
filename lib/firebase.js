// Import the Firebase SDK functions
import { initializeApp } from "firebase/app";
import { getAnalytics } from "firebase/analytics";

// Your web app's Firebase configuration
const firebaseConfig = {
  apiKey: "AIzaSyB4a9xVY3n7_w5YsP4fIFR70iCZv3sqDx4",
  authDomain: "vplay-3d123.firebaseapp.com",
  projectId: "vplay-3d123",
  storageBucket: "vplay-3d123.firebasestorage.app",
  messagingSenderId: "760888138773",
  appId: "1:760888138773:web:10955496a46ab8ba9e821c",
  measurementId: "G-EYF9T1GZTG"
};

// Initialize Firebase
const app = initializeApp(firebaseConfig);
const analytics = getAnalytics(app);

export { app };
