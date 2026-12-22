# Mealie met AH-knop en prijzen

De officiële Mealie-image met drie toevoegingen:
- de knop **Naar AH-mandje** op de boodschappenlijst;
- het blok **Winkel en prijs** bij een levensmiddel (Gegevensbeheer);
- de kosten van een recept: afrekenen bij AH en verbruik.

## Werking
- Bij een levensmiddel kies je Albert Heijn, andere winkel of voorraadkast, met AH-code, inhoud, prijs en bonus. Dit staat in de extra velden (`extras`) van het levensmiddel. Is er niets gekozen, dan telt een omschrijving als `AH:<productnummer>:<verpakkingsinhoud>` of `Voorraadkast` nog.
- Hoeveelheden worden per AH-product opgeteld en dan pas naar hele verpakkingen afgerond.
- Theelepels, eetlepels en snufjes tellen in het mandje als één verpakking en staan standaard uit. Bij verbruik telt een theelepel als 5 en een eetlepel als 15 gram.
- Regels zonder AH-code krijgen een zoeklink naar ah.nl.
- "Open AH" opent `https://www.ah.nl/mijnlijst/add-multiple?p=<nr>:<aantal>&...`. Er wordt niets besteld. Daarna kun je de regels laten afvinken.

## Gekozen aanpak
Een kleine patch in plaats van een volledige fork: bij elke Mealie-versie hoeft alleen `ah-mandje.patch` opnieuw te passen. Afgevallen: een losse pagina naast Mealie (extra adres om open te zetten) en een pull request met alleen AH (weinig kans).
Database en backend blijven ongewijzigd, dus teruggaan is de officiële image met hetzelfde versienummer terugzetten. De extra velden blijven dan bewaard, maar zijn daar niet zichtbaar.

## Updates
De workflow kijkt dagelijks of er een nieuwe Mealie-versie is en bouwt dan een image met hetzelfde versienummer. Past de patch niet meer of falen de tests, dan komt er geen nieuwe image en blijft de vorige beschikbaar.

De patch valt net als Mealie onder AGPL-3.0.
