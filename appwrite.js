// Appwrite Web SDK is loaded as a browser global by each HTML page.
const { Client, Account, TablesDB, Storage, Query, ID, Permission, Role } = window.Appwrite || {};
if (!Client || !Account || !TablesDB || !Storage) {
  throw new Error("Appwrite SDK load nahi hua. Internet connection ya CDN check karein.");
}

export const PROJECT_ID = "6b2516dd00212f997fdd";
export const DATABASE_ID = "6b2518dd000b1cee8b9b";
export const TABLE_ID = "shayari";
export const BUCKET_ID = "6b275ae8001a107493fc";
export const ADMIN_USER_ID = "6b251d80001b5017656e";

export const client = new Client()
  .setEndpoint("https://nyc.cloud.appwrite.io/v1")
  .setProject(PROJECT_ID);

export const account = new Account(client);
export const tablesDB = new TablesDB(client);
export const storage = new Storage(client);
export { Query, ID, Permission, Role };

