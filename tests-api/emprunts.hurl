# Emprunter un document disponible
POST {{base}}/api/emprunts
{ "adherent": "A-0002", "document": "L-00002" }
HTTP 201
[Asserts]
jsonpath "$.document" == "L-00002"

# Emprunter un document inconnu
POST {{base}}/api/emprunts
{ "adherent": "A-0002", "document": "L-00065465446502" }
HTTP 404

# Emprunter un document pour un adherent inconnu
POST {{base}}/api/emprunts
{ "adherent": "A-000azezaezaezaeaz2", "document": "L-00002" }
HTTP 404

# Emprunter un document déja emprunté
POST {{base}}/api/emprunts
{ "adherent": "A-0002", "document": "L-00001" }
HTTP 409
