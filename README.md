This is a minimal Firebase Functions project setup that demonstrates an issue with the Firebase Admin SDK when creating custom tokens.

### Prerequisites
- Node.js (my version: 20.18.1)
- Firebase CLI installed globally (my version: 14.20.0)
- `gcloud` command line utility installed (my version: 470.0.0)
- A Firebase project
- An IAM account (for yourself) in the Firebase project
- A user account (for yourself) in the Firebase project (these don't _have_ to match, but in my testing they do)

### Setup Instructions
1. Clone this repository to your local machine.
2. Navigate to the `functions` directory: `cd functions`.
3. Install the dependencies: `npm install`.
4. Authenticate with Firebase using the CLI: `firebase login`.
5. Switch to your Firebase project: `firebase use YOUR-PROJECT-ID`.
6. Log in to gcloud and application default credentials:
   ```
   gcloud auth login
   gcloud auth application-default login
   ```
7. Ensure your IAM account has the "Service Account Token Creator" role.
8. Run the Firebase Functions emulator:
   ```
   npm run serve
   ```
9. Run the shell script at the root of the repo to test the function (you may need to `chmod +x` it first):
   ```
   ../test-function.sh
   ```

### Expectation
We would expect the "Token created successfully!" message to be returned, where ADC is used by `createCustomToken` automatically.

### What We Get Instead
The function errors:
```
FirebaseAuthError: Failed to determine service account. Make sure to initialize the SDK with a service account credential. Alternatively specify a service account with iam.serviceAccounts.signBlob permission. Original error: Error: Error while making request: getaddrinfo EAI_AGAIN metadata. Error code: EAI_AGAIN
```
