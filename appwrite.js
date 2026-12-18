import { Client } from "https://esm.sh/appwrite@17.0.0";

export const client = new Client()
  .setEndpoint("https://nyc.cloud.appwrite.io/v1")
  .setProject("6b2516dd00212f997fdd");

// Runs once when the website starts. Check the browser console or
// document.documentElement.dataset.appwriteConnection for the result.
client.ping()
  .then(() => {
    document.documentElement.dataset.appwriteConnection = "connected";
    console.info("CHANDAN SHAYARI: Appwrite connection successful.");
  })
  .catch((error) => {
    document.documentElement.dataset.appwriteConnection = "error";
    console.error("CHANDAN SHAYARI: Appwrite connection failed.", error);
  });
