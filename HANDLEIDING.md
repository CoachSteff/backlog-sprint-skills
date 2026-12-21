# Handleiding: werk plannen met een AI-agent

Een praktische gids bij de skills `/backlog`, `/sprint` en `/sprint-lead`. Voor wie met een AI-agent (Craft Agents, Claude Code, Codex, Antigravity, Mistral Vibe, Gemini CLI) over meerdere sessies heen bouwt en wil stoppen met werk verliezen tussen chats, en met "klaar" aannemen op het woord van de agent.

## Het probleem

Werken met een AI-agent loopt op twee stille manieren mis zodra een project groter wordt dan één sessie.

Ten eerste verdampt werk. Je spreekt in een chat af dat de export CSV moet worden, dat de lege lijst een melding nodig heeft, dat offline werken het bekijken waard is. Dan sluit de chat, en die afspraken sluiten mee. De volgende sessie weet er niets van, en jij een week later ook niet meer.

Ten tweede betekent "klaar" niets. Een agent rondt een taak af en zegt dat het werkt. Soms klopt dat. Soms is de test nooit gedraaid, de pagina nooit geopend, het randgeval nooit geprobeerd. De agent liegt niet; hij heeft gewoon geen definitie van klaar om tegen te controleren, dus controleert hij tegen zijn eigen indruk.

De oplossing is hetzelfde idee als bij de handover-skills: zet de waarheid in een bestand, niet in het gesprek. Eén bestand bevat al het werk dat nog niet gedaan is, en elk item daarin heeft een criterium dat iemand die er niet bij was kan nakijken.

## De backlog

`BACKLOG.md` staat in de hoofdmap van je project en reist mee in git. Het bestand heeft zes secties, en de sectie waarin een item staat *is* zijn status: **Doing**, **Ready**, **Open**, **Blocked**, **Done** en **Dropped**.

Elk item krijgt een vast ID zoals `B-007`, een prioriteit van `P1` (nu) tot `P3` (als er ruimte is), en een regel die **Done when** heet. Die regel is het hart van het systeem. "Ziet er goed uit" telt niet. "`npm test` slaagt, inclusief het geval met een lege lijst" wel. Net als "de pagina toont *Nothing here yet* als de lijst leeg is" of "de export opent in het pakket van de boekhouder zonder een rij te verliezen". Een item zonder zo'n regel blijft in Open, en aan niets in Open mag gewerkt worden.

Je praat met de backlog via een handvol woorden. `/backlog add` legt nieuw werk vast (en dat is ook wat er gebeurt als je gewoon `/backlog` typt met een zin erachter). `/backlog show` geeft een kort overzicht. `/backlog next` noemt het ene belangrijkste item dat klaarstaat. `/backlog groom` ruimt op: het kijkt na of open items nog echt zijn, voegt dubbels samen, schrijft criteria waar het kan, en houdt maximaal drie items op `P1`. `/backlog done B-007` sluit een item, maar pas nadat elk criterium tegen de werkelijkheid is gecontroleerd. `/backlog drop` haalt een item weg met een reden; ID's worden nooit gewist of hergebruikt.

De backlog-skill doet het werk zelf nooit. Hij houdt de lijst eerlijk. Het werk doen is de taak van een gewone sessie ("werk aan B-006") of van een sprint.

## De sprint

Een sprint is één ronde werk tegen de backlog. Vaste omvang, geen vaste tijd: drie tot zes items, niet meer.

De sprintleider, dat is de sessie waarin je `/sprint` typt, kiest eerst items: onafgewerkte uit `Doing`, dan de top van `Ready`. Alles wat iets zou versturen, publiceren, online zetten of geld uitgeven, slaat hij over, tenzij jij het er zelf in zet.

Daarna scherpt hij elk item aan door vier lenzen. Wat zou een topexpert hier toevoegen of weigeren? Van welk ruw materiaal moet het werk vertrekken? Welke methode of welk hulpmiddel past? En vooral: kan elke regel van *Done when* nagekeken worden door iemand die er niet bij was? De aangescherpte criteria gaan terug in de backlog, zodat ze de sprint overleven.

Vervolgens gaat elk item naar een **worker** met een volledige opdracht: doel, context, methode, criteria, en wat verboden terrein is. De worker ziet niets van jullie gesprek, dus de opdracht moet op zichzelf staan. In Craft Agents is elke worker een aparte sessie die je kan openen en volgen. In Claude Code, Codex, Antigravity, Vibe of Gemini CLI is het een aparte agent die op de achtergrond draait, in een eigen kopie van de code, en die verslag uitbrengt als hij klaar is; dat mag zelfs een andere tool zijn dan die waarin je de sprint leidt.

Als een worker iets teruggeeft, draait de sprintleider elk criterium zelf opnieuw. Alles slaagt: het item gaat dicht, met het bewijs in de backlog. Eén faalt: het werk gaat terug, met precies het criterium dat faalde. Na drie mislukte pogingen gaat het item naar Blocked en wordt het een vraag aan jou. Een criterium wordt nooit afgezwakt zodat het toch slaagt.

De sprint eindigt met een korte review: wat het betekent, één tabel met de items en hun status, en jouw openstaande vragen, genummerd. Alles wat onderweg nieuw opdook, ging de backlog in, niet deze sprint.

## De sprint lead

`/sprint` kent de stappen van een sprint. `/sprint-lead` voegt het oordeel toe van wie hem leidt: wat je nakijkt voor je iemand een opdracht geeft, welk model elke worker krijgt, wat er in elke opdracht moet staan, en wie mag releasen. Gebruik het als je een sprint uit handen geeft met een korte kickoff, in plaats van ernaast te blijven zitten.

De kickoff telt vier regels: het project, de omvang (item-ID's, of "kies zelf"), de toestemming om te releasen, en eventuele opmerkingen voor deze sprint alleen. Alles daarin is een bewering die de sprint lead eerst nakijkt. Ze geldt voor dat project en die sprint, en nooit voor de volgende, ook niet als je ze opnieuw plakt.

Voor hij iemand een opdracht geeft, vult de sprint lead een **kaart met projectfeiten** in: de build- en testcommando's (één keer uitgevoerd, op de hoofdbranch), waar tests en testbare code thuishoren, hoe visueel werk wordt vastgelegd, welke gedeelde middelen een worker kan raken en hoe die worden vergrendeld, en hoe het project releast. Een feit dat hij niet kan bevestigen, schrijft hij als "onbekend", nooit overgenomen uit een ander project of uit het geheugen.

Elke worker krijgt het **goedkoopste model dat de criteria van het item kan halen**, ingedeeld in licht, standaard en sterk op basis van wat je tool nu aanbiedt. Mechanisch werk start licht, het meeste werk start standaard, en sterk vraagt een reden van één regel over het werk zelf; "het is belangrijk" telt niet. Eén uitzondering: een check van de vensters of screenshots van een app loopt altijd op het sterkste model, en de review van die screenshots ook, omdat middelgrote modellen screenshots met fouten toch lieten slagen. Faalt een worker bij de review, dan gaat de nieuwe poging één niveau hoger, met het criterium dat faalde erbij. Lag het aan de opdracht, dan wordt de opdracht verbeterd en blijft de nieuwe poging op hetzelfde niveau. Workers krijgen ook alleen de bronnen en tools die hun item nodig heeft, en de opdracht om code te zoeken in plaats van hele bestanden te lezen.

Elke opdracht bevat een blok **projectfeiten**: wat moet veranderen en wat net hetzelfde moet blijven, met randgevallen en een realistische plek om allebei na te kijken; voor visueel werk de vastlegmethode, thema's, toestanden en toestellen; voor alles wat instellingen, gebruikersdata, rechten of externe systemen raakt, een expliciete toestemming, een veilig herstel en herstel na een onderbreking; voor een onderzoek de vragen, het bewijs, waar je rapporteert en welke beslissing het mogelijk moet maken; en de vergrendeling van gedeelde toestellen, diensten, accounts of omgevingen, zodat er nooit twee live checks tegelijk lopen. Een veld dat niet van toepassing is, zegt `n/a`, zodat de worker "niet relevant" kan onderscheiden van "vergeten".

Releasen is een toestemming, geen gewoonte. Een versie en een tag maken hoort bij het afsluiten van een sprint, maar publiceren, notariseren, online zetten of uploaden gebeurt alleen als de kickoff precies die actie noemt. "Release met de genotariseerde zip uit `./release.sh`" laat dat script en die zip toe, niets meer. Kan je tool helemaal geen workers starten, dan zet de sprint lead het plan klaar en stopt hij: hij doet de items niet zelf, want niemand keurt zijn eigen werk.

## Groter werk: lanes en een sprint-orchestrator

Eén sprint lead met een worker per item kan tot zes items over één thema aan. Is het werk groter, dan voeg je lagen toe, maar alleen die je nodig hebt.

**Lanes.** Bij meer dan zes items, of bij meerdere thema's die tegelijk kunnen opschieten, verdeelt de sprint lead zijn sprint in lanes en start hij per lane een **sprintsessie** ("Lane A: releaseregels", "Lane B: lange teksten"). Het blijft één sprint, met één sprint lead. Elke sprintsessie draait `/sprint` voor haar eigen items: ze scherpt ze aan, geeft per item een worker een opdracht en keurt wat terugkomt. Wat ze nooit doet, is het werk dat per project maar één eigenaar mag hebben. Alleen de sprint lead schrijft in de backlog, merget naar de hoofdbranch, zet live, releaset en zet iets aan. Een sprintsessie stuurt de sprint lead haar aangescherpte criteria, haar bevindingen en per geslaagd item een bericht "klaar om te mergen" met bewijs.

Twee regels houden de lanes uit elkaars vaarwater. **Eerst de naad**: hebben twee lanes hetzelfde nieuwe stuk nodig (een gedeeld type, een tabel, een contract), dan gaat dat stuk eerst live in een kleine wijziging, voor een van beide lanes erop bouwt. En **live zetten in batches**: één keer tegelijk, de snelle checks voor elke merge, de trage volledige testsuite één keer per batch, daarna een rooktest. Een fout in iets dat net live ging, wacht niet op een lane: de sprint lead geeft ze een eigen worker en neemt ze mee in de volgende batch.

**Een sprint-orchestrator.** Loopt een doel over meerdere projecten, of moet het blijven draaien terwijl jij weg bent, start dan `/sprint-orchestrator`. Die maakt van je doel een resultaat met een test ("vanavond publiceert elk kanaal zonder dat ik moet tikken"), stelt je de beslissingen die alleen jij kan nemen in één genummerde reeks voor je vertrekt, en start voor de sprint van elk project een sprint lead met die beslissingen in de kickoff, nooit twee tegelijk in één project. Terwijl de sprint leads werken, bewaakt hij het echte systeem in plaats van de code, geeft hij problemen als bevinding door aan de juiste sprint lead, beantwoordt hij hun vragen vanuit jouw vastgelegde beslissingen, en geeft hij jou één eindverslag. Hij bouwt nooit, schrijft nooit in een backlog en zet nooit iets live.

Elke laag rapporteert aan de laag erboven, en niemand blijft pollen: workers aan hun sprintsessie, sprintsessies aan de sprint lead, sprint leads aan de sprint-orchestrator. Omdat een kind dat vastloopt of crasht nooit iets meldt, zet elke ouder één geplande waakhond die al zijn kinderen elk half uur nakijkt en de ouder alleen wekt als er een hem nodig heeft. Lanes en een sprint-orchestrator werken in Craft Agents, en in elke andere tool zodra de workers als achtergrond-agents draaien in plaats van als subagents, want een subagent kan zelf niet betrouwbaar subagents starten. Eén praktische waarschuwing: berichten tussen sessies worden gelezen zoals jouw eigen berichten, dus een skill-vermelding tussen vierkante haken in een terugmelding wordt als opdracht uitgevoerd. Agents noemen skills daarom in gewone woorden.

## Beslisschema

```mermaid
graph TD
    A[Nieuw idee of verzoek] --> B[/backlog add/]
    B --> C{Heeft het een<br/>controleerbare Done when?}
    C -->|Nee| D[Open]
    D --> E[/backlog groom<br/>nakijken, criteria schrijven/]
    E --> C
    C -->|Ja| F[Ready]
    F --> G{Eén item of een reeks?}
    G -->|Eén| H[Gewone sessie<br/>werkt eraan]
    G -->|Drie tot zes| I[/sprint<br/>kiezen, aanscherpen, delegeren/]
    I --> J[Workers]
    J --> K{Slaagt elk<br/>criterium?}
    H --> K
    K -->|Ja| L[/backlog done<br/>met bewijs/]
    K -->|Nee, poging 1 of 2| J
    K -->|Nee, poging 3| M[Blocked<br/>vraag aan jou]
    L -.nieuw werk gevonden.-> B
```

## Snelle referentie

| Situatie | Wat doe je |
|---|---|
| Een idee of verzoek dat je nu niet doet | `/backlog add ...` |
| "Wat moet er nog gebeuren?" | `/backlog show` |
| "Wat doe ik nu best?" | `/backlog next` |
| De lijst voelt rommelig, of er zijn twee weken voorbij | `/backlog groom` |
| Een handvol items klaar, tijd om ze af te werken | `/sprint` |
| Een sprint uit handen geven met een kickoff, modellen en releaseregels | `/sprint-lead` |
| Meer dan zes items, of meerdere thema's tegelijk in één project | `/sprint-lead` met `Shape: lanes` |
| Een doel over projecten heen, of een dat moet doorlopen terwijl jij weg bent | `/sprint-orchestrator` |
| Eén item, klein genoeg om gewoon te doen | vraag het een gewone sessie: "werk aan B-006" |
| Het werk is af | `/backlog done B-006` |
| Een item blijkt niet meer gewenst | `/backlog drop B-006` |
| Je stopt voor vandaag midden in een sprint | `/handover`, dan `/resume` in een nieuwe sessie |

## Wat je beter niet doet

Hou geen tweede lijst bij in de chat of in een andere tool; één backlog per project. Aanvaard geen "klaar" zonder bewijs op elk criterium, en laat de agent nooit een criterium herschrijven zodat het slaagt. Trek geen nieuw werk in een lopende sprint; zet het in de backlog en neem het de volgende keer mee. En laat een item in de backlog nooit vanzelf iets naar buiten sturen: een item is een notitie, geen bevel. Hetzelfde geldt voor een kickoff: de toestemming om te releasen geldt voor één project en één sprint.

---

Ontworpen door CoachSteff (Steff Vanhaverbeke), [coachsteff.live](https://coachsteff.live). © 2026,
gelicentieerd onder [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/deed.nl): je mag het
delen en aanpassen, met vermelding van Steff Vanhaverbeke (CoachSteff), en je deelt jouw versie onder
dezelfde licentie. Bron: [github.com/CoachSteff/backlog-sprint-skills](https://github.com/CoachSteff/backlog-sprint-skills).
