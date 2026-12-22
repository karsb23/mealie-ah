# Mealie met AH-knop

De officiële Mealie-image met één toevoeging: de knop **Naar AH-mandje** op de boodschappenlijst.

## Werking
- Producten komen uit de omschrijving van een levensmiddel: `AH:<productnummer>:<verpakkingsinhoud>`.
- Hoeveelheden worden per AH-product opgeteld en dan pas naar hele verpakkingen afgerond.
- Theelepels, eetlepels en snufjes tellen als één verpakking en staan standaard uit.
- Regels zonder AH-code krijgen een zoeklink naar ah.nl.
- "Open AH" opent `https://www.ah.nl/mijnlijst/add-multiple?p=<nr>:<aantal>&...`. Er wordt niets besteld. Daarna kun je de regels laten afvinken.

## Gekozen aanpak
Een kleine patch in plaats van een volledige fork: bij elke Mealie-versie hoeft alleen `ah-mandje.patch` opnieuw te passen. Afgevallen: een losse pagina naast Mealie (extra adres om open te zetten) en een pull request met alleen AH (weinig kans).
Database en backend blijven ongewijzigd, dus teruggaan is de officiële image met hetzelfde versienummer terugzetten.

## Updates
De workflow kijkt dagelijks of er een nieuwe Mealie-versie is en bouwt dan een image met hetzelfde versienummer. Past de patch niet meer of falen de tests, dan komt er geen nieuwe image en blijft de vorige beschikbaar.

De patch valt net als Mealie onder AGPL-3.0.
