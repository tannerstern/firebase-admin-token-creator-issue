const admin = require("firebase-admin");
const {onCall, HttpsError, onRequest} = require("firebase-functions/https");

admin.initializeApp();

exports.createToken = onRequest(async (request, response) => {
  const { uid } = request.body || {};
  if (!uid) {
    response.status(400).send({ error: 'The function must be called with a uid in the request body.' });
    return;
  }

  try {
    await admin.auth().createCustomToken(uid);
    response.send({ message: 'Token created successfully!' });
  }
  catch (error) {
    response.send({ error: `Failed to create custom token: ${error.message}` });
  }
});
