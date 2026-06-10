import firebase_admin
from firebase_admin import credentials, firestore
from datetime import datetime

# Carrega credenciais locais
cred = credentials.Certificate("./firebase.json")
firebase_admin.initialize_app(cred)

# Conecta ao Firestore
db = firestore.client()

# Teste de escrita
doc_ref = db.collection("test").document("ping")
doc_ref.set({"timestamp": datetime.now().isoformat()})
print("✅ Documento gravado com sucesso!")

# Teste de leitura
doc = doc_ref.get()
print("📄 Documento lido:", doc.to_dict())
