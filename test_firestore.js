const admin = require("firebase-admin");
const serviceAccount = require("./firebase.json");

admin.initializeApp({
  credential: admin.credential.cert(serviceAccount)
});

const db = admin.firestore();

async function testFirestore() {
  const docRef = db.collection("test").doc("ping");
  await docRef.set({ timestamp: new Date().toISOString() });
  console.log("✅ Documento gravado com sucesso!");

  const doc = await docRef.get();
  console.log("📄 Documento lido:", doc.data());
}

testFirestore().catch(err => console.error("Erro Firestore:", err));
