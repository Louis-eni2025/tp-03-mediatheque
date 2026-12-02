# Un document qui n'existe pas
GET {{base}}/api/documents/X-99999
HTTP 404
[Asserts]
jsonpath "$.erreur" exists

# Un document qui existe
GET {{base}}/api/documents/L-00002
HTTP 200
[Asserts]
jsonpath "$.titre" == "Le Petit Prince"

# Récupérer un document qui existe par titre
GET {{base}}/api/documents?titre=Petit
HTTP 200
[Asserts]
jsonpath "$" count == 1

# Récupérer un document qui n'existe pas par titre
GET {{base}}/api/documents?titre=Le%20Grand%20Prince
HTTP 200
[Asserts]
jsonpath "$" count == 0

# Récupérer un document par titre avec moins de 3 caractères
GET {{base}}/api/documents?titre=Le
HTTP 400

# Récupérer un document qui n'existe pas par titre
GET {{base}}/api/documents?titre=germinal
HTTP 200
[Asserts]
duration < 300