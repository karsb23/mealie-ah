# Mealie met AH-knop en prijzen

De officiële Mealie-image met vijf toevoegingen:
- de knop **Naar AH-mandje** op de boodschappenlijst;
- het blok **Winkel en prijs** bij een levensmiddel (Gegevensbeheer);
- de kosten van een recept: verbruik en afrekenen, per ingrediënt en per verpakking;
- bedragen op de receptkaarten (per portie), op de boodschappenlijst en in het AH-mandje;
- meerdere AH-verpakkingen per levensmiddel, waaruit de goedkoopste combinatie wordt gekozen.

## Werking
- Bij een levensmiddel kies je Albert Heijn, andere winkel of voorraadkast, met AH-code, inhoud, prijs en bonus. Dit staat in de extra velden (`extras`) van het levensmiddel. Is er niets gekozen, dan telt een omschrijving als `AH:<productnummer>:<verpakkingsinhoud>` of `Voorraadkast` nog.
- Andere verpakkingen van hetzelfde levensmiddel staan als JSON-tekst in `ah_verpakkingen`, elk met dezelfde velden. Gekozen wordt de goedkoopste combinatie (na bonus) die genoeg is, en bij gelijke prijs die met het minste over. "1 pak" in een recept betekent de eerste verpakking.
- Voorraadkast is Mealie's eigen instelling **In bezit**. Zo'n levensmiddel telt niet mee in de kosten. Winkel, AH-code en prijs blijven bewaard en gelden weer als "In bezit" uit gaat.
- Staat iets dat in bezit is toch op de boodschappenlijst, dan neemt de AH-knop het gewoon mee.
- Hoeveelheden worden per AH-product opgeteld en dan pas naar hele verpakkingen afgerond.
- In het AH-mandje staat per ingrediënt wat er nodig is, met daaronder elke verpakking apart om aan of uit te vinken.
- Theelepels, eetlepels en snufjes tellen in het mandje als één verpakking en staan standaard uit. Bij de kosten van een recept tellen ze niet mee; ze staan dan bij "Niet meegeteld" als "lepelmaat".
- Het prijsblok, het mandje en de verpakkingen op de boodschappenlijst gebruiken de afkorting die in Mealie bij de eenheid staat. Zonder afkorting staat de naam er voluit.
- Een receptkaart toont het verbruik per portie. Zonder porties geldt het bedrag voor het hele recept; "vanaf" betekent dat nog niet elke prijs bekend is.
- De boodschappenlijst rekent met hele verpakkingen van wat niet is afgevinkt. Lepelmaten en regels zonder prijs staan bij "Niet meegeteld".
- Regels zonder AH-code krijgen een zoeklink naar ah.nl.
- "Open AH" opent `https://www.ah.nl/mijnlijst/add-multiple?p=<nr>:<aantal>&...`. Er wordt niets besteld. Daarna kun je de regels laten afvinken.

## Gekozen aanpak
Kleine patches in plaats van een volledige fork: bij elke Mealie-versie hoeven alleen `ah-mandje.patch`, `in-bezit.patch`, `bedragen.patch`, `verpakkingen.patch` en `prijsblok.patch`, in die volgorde, opnieuw te passen. Afgevallen: een losse pagina naast Mealie (extra adres om open te zetten) en een pull request met alleen AH (weinig kans).
Database en backend blijven ongewijzigd, dus teruggaan is de officiële image met hetzelfde versienummer terugzetten. De extra velden blijven dan bewaard, maar zijn daar niet zichtbaar.

## Updates
De workflow kijkt dagelijks of er een nieuwe Mealie-versie is en bouwt dan een image met hetzelfde versienummer. Passen de patches niet meer of falen de tests, dan komt er geen nieuwe image en blijft de vorige beschikbaar.

De patches vallen net als Mealie onder AGPL-3.0.
