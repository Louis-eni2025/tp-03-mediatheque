# Reserver un document disponible avec un adherent connu
POST {{base}}/api/reservations
{ "adherent": "A-0002", "document": "L-00002" }
HTTP 409
[Asserts]
jsonpath "$.erreur" exists

# Reserver un document disponible avec un adherent inconnu
POST {{base}}/api/reservations
{ "adherent": "A-000azezaezaezaeaz2", "document": "L-00002" }
HTTP 404

# Reserver une document inconnu avec un adherent connu
POST {{base}}/api/reservations
{ "adherent": "A-0002", "document": "L-00065465446502" }
HTTP 404

# Reserver un document déja reservé avec un adherent connu
POST {{base}}/api/reservations
{ "adherent": "A-0002", "document": "L-00001" }
HTTP 201

POST {{base}}/api/reservations
{ "adherent": "A-0002", "document": "L-00001" }
HTTP 409
[Asserts]
jsonpath "$.erreur" exists

# Récupérer des reservations pour un adherent connu
GET {{base}}/api/adherents/A-0002/reservations
HTTP 200


# Récupérer des reservations pour un adherent inconnu
GET {{base}}/api/adherents/A-000azezaeza/reservations
HTTP 404

