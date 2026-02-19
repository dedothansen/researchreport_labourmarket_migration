********************************************************************************
********************************************************************************
********************************************************************************
********************************************************************************
* Autor: Dominik Hansen
* Projekt: Sozialwissenschaftliche Arbeitsmarktforschung Projektgruppe Migration
* Datum: 29.03.2021
********************************************************************************
********************************************************************************
********************************************************************************
********************************************************************************

version 14.2
clear all
capture log close
set more off
set scheme s1mono
* set dp comma


* Pfade:
global ORIGINAL "K:\buermann_arbeitsmarktforschung2\readonly\soepteaching"
global LOGFILE "K:\buermann_arbeitsmarktforschung2\public\dhansen\logfile"
global DERIVED "K:\buermann_arbeitsmarktforschung2\public\dhansen\derived"
global RESULTS "K:\buermann_arbeitsmarktforschung2\public\dhansen\results"

* logfile anlegen:
*log using "$LOGFILE\201207_SwAF_Migration_2017.smcl", replace


display "$S_TIME $S_DATE"

********************************************************************************
********************************************************************************
*****1. Datensaetze
********************************************************************************
********************************************************************************

use "$ORIGINAL\pgen.dta" if syear==2017, clear

merge 1:1 pid using "$ORIGINAL\ppath.dta"
keep if _merge==3
drop _merge

merge 1:1 pid syear using "$ORIGINAL\pl_2017_short.dta", keepusing(pid syear plm0562 plj0691 plj0692 plj0693 plj0071 plj0072 plj0073 plj0074 plj0075 plj0076 plj0698 plj0699 plj0700)
keep if _merge==3
drop _merge

merge 1:1 pid syear using "$ORIGINAL\raw\bhp.dta"
keep if _merge==3
drop _merge

* Gewichtungsvariable anspielen
merge 1:1 pid using "$ORIGINAL\raw\phrf.dta", keepusing(pid bhphrf)
keep if _merge==3
drop _merge

* Zweisteller (Berufshauptgruppen) erstellen
gen kldb2010_2 = int(pgkldb2010/1000) if pgkldb2010>0
gen jahr = 2013

* Haupttasks-Informationen an Zweisteller anspielen
merge m:1 kldb2010_2 jahr using "K:\buermann_arbeitsmarktforschung2\readonly\tasks_kldb2010_2.dta"










********************************************************************************
********************************************************************************
*****1. Variablen
********************************************************************************
********************************************************************************

**Gefundene (relevante) Variablen aus den Dateien:
*sammlunginteressantervariablen
*Vorgehen2021_01_16
*variablen_zsmf_re
*sprachkenntnisse_englisch_deutsch


*************************************
***** a. Gefundene Variablen
*************************************

*** Variablen Sprache - sortiert nach Priorität im Projekt
* Tipp von Buermann: Ueberlegen, wie Sprachniveau bei Deutschen ohne Migrationshintergrund aussehen koennte

*Englisch: Sprechen
tab plj0698 migback

*Englisch: Schreiben
tab plj0699 migback

*Englisch: Lesen
tab plj0700 migback

*Sprachkompetenz: Herkunfts-, Elternsprache
tab plj0074 migback

*Schreibkompetenz: Herkunfts-, Elternsprache
tab plj0075 migback

*Lesekompetenz: Herkunfts-, Elternsprache
tab plj0076 migback

*Muttersprache: Sprechen
tab plj0691 migback

*Muttersprache: Schreiben
tab plj0692 migback

*Muttersprache: Lesen
tab plj0693 migback

*Beide Eltern Deutsch als Muttersprache
tab bhp_191 migback

*Deutsche Sprache: Sprechen
tab bhp_192_01 migback

*Deutsche Sprache: Schreiben
tab bhp_192_02 migback

*Deutsche Sprache: Lesen
tab bhp_192_03 migback

*Sprache der Eltern: Sprechen
tab bhp_192_04 migback

*Sprache der Eltern: Schreiben
tab bhp_192_05 migback

*Sprache der Eltern: Lesen
tab bhp_192_06 migback

*Sprache in D mit Familienmitgliedern
tab bhp_193_01 migback

*Sprache in D mit Freunden
tab bhp_193_02 migback

*Sprache in D bei der Arbeit
tab bhp_193_03 migback

*Sprache in Deutschland im Rahmen der Ausbildung
tab bhp_105_q57 migback

*Erlernen der deutschen Sprache Std./Werktag
tab bhp_30_q57 migback

*Sprache Mediennutzung
tab bhp_106_q57 migback

*Offizielle Landessprache
tab bhp_113_01_q56 migback


** Unterstuetzung nach Migration

*Hilfe: Erlernen der deutschen Sprache
tab bhp_174_q56 migback

*Hilfe: Arbeitssuche
tab bhp_175_q56 migback

*Hilfe: Rechtliche Beratung in Asylfragen
tab bhp_173_q56 migback

*Hilfe: Anerkennung des Bildungsabschlusses o. Berufsbildungsabschlusses 
tab bhp_177_q56 migback

*Hilfe: Schulen, Hochschulen, Ausbildungsplaetze oder Weiterbildungsangebote
tab bhp_176_q56 migback

*Hilfe: Wohnungssuche
tab bhp_178_q56 migback

*Hilfe: Medizinische Versorgung
tab bhp_179_q56 migback

*Auslaendische Bildungsabschluesse Ja/Nein
tab bhp_180_q57

*Anzahl auslaendischer Bildungsabschluesse
tab bhp_181_q57

*Hoechster auslaendischer Bildungsabschluss: Land
tab bhp_182_01_q57

*Erforderliche Ausbildung im Beruf
tab pgausb migback, co row


*** Voll-/Teilzeit ***


*vereinbarte Arbeitszeit/woche
tab pgvebzeit

*Arbeitsmarkterfahrung Vollzeit
tab pgexpft

*Arbeitsmarkterfahrung Teilzeit
tab pgexppt

*vereinbarte Arbeitszeit ohne Überstunden Std/Woche
tab bhp_79_01

*tatsächliche Arbeitszeit mit Überstd Std/woche
tab bhp_80

*Zeit-/Leiharbeit
tab bhp_59

*arbeitslos gemeldet 
tab bhp_122_06

*derzeit in Ausbildung
tab bhp_15_01

*Labor Force Status
tab pglfs


**wichtig: Hochschule Frage: derzeit in Ausbildung/Studium?
tab bhp_16_02


** Berufsausbildung oder Studium im Ausland
tab bhp_152_q55

**aktueller Aufenthaltstitel
tab bhp_161_q57

**aktueller Beruf
tab bhp_52_isco08

***noch interessant: bhp_141_q57 --> Einstiegskurs zur Deutsch Sprachförderung der Ag für Arbeit





*****************
********* davon die Missings entfernt
*****************


*** Voll-/Teilzeit ***

*tatsächliche Arbeitszeit/woche
tab pgtatzeit 
clonevar pgtatzeit_clean = pgtatzeit
mvdecode pgtatzeit_clean, mv(-3 -2 -1)


*Erwerbsstatus
tab bhp_33
clonevar vz_tz = bhp_33
mvdecode vz_tz, mv(3/10)



*** Aufenthaltsstatus ***

*wenige die in dem Fragebogen enthalten sind 
*Befehl:
tab migback bhp_161_q57 /*--> insgesamt 10,090 Menschen (davon 2,116 mit direktem Migrationshintergrund) nicht im Fragebogen ethalten 
--> Stichprobe verkleinert sich auf 2,720 */

**Missings entfernen: 
clonevar aufenthaltst = bhp_161_q57
mvdecode aufenthaltst, mv(-1 -5)
lab var aufenthaltst "Aufenthaltstatus der Personen"


***Bildung***


*Anerkennung Bildungsabschluss in DE
tab bhp_177_q56
tab bhp_177_q56 migback 

clonevar anerkennung_educ = bhp_177_q56
mvdecode anerkennung_educ, mv(-1 -5)
lab var anerkennung_educ "Anerkennung der Bildungabschlüsse in DE"

tab anerkennung_educ migback

*Schulen, Hochschulen, Ausbildungsplätze 
tab bhp_176_q56 

clonevar bildungschance_erh = bhp_176_q56
mvdecode bildungschance_erh, mv(-1 -5)
lab var bildungschance_erh "Bildungschance an Schulen, Hochschulen, Ausbildungsplätzen, Weiterbilldung erhalten"

*Bildungsabschluss im Ausland
tab bhp_180_q57

clonevar bildungsab_ausl = bhp_180_q57
mvdecode bildungsab_ausl, mv(-1 -5)
lab var bildungsab_ausl "erfolg. Bildungsabschluss im Ausland"

*erforderliche Ausbildung im Beruf 
tab pgausb migback, co row

clonevar ausb = pgausb
mvdecode ausb, mv(-1 -2)
lab var ausb "erforderliche Ausbildung für den Beruf"

tab ausb migback, co row

* Hochschule derzeit im Studium 
tab bhp_16_02

clonevar hochsch_stud= bhp_16_02
mvdecode hochsch_stud, mv(-1 -2)
lab var hochsch_stud "derzeit Studium"

*Schulabschluss im Ausland
tab pgpsbila

clonevar schulab_ausl = pgpsbila
mvdecode schulab_ausl, mv(-1 -2 -5)
lab var schulab_ausl "Art Schulabschluss im Ausland"

*Schulabschluss in Deutschland
tab pgpsbil

clonevar schulab_de = pgpsbil
mvdecode schulab_de, mv(-1 -2)
lab var schulab_de "Art Schulabschluss in DE"

tab schulab_de migback /*gewichten?*/



*** Jahre seit Migration***
tab immiyear 

clonevar migjahr = immiyear
mvdecode migjahr, mv(-1 -2)
lab var migjahr "Jahr der Einwanderung"



*** Betriebszugehörigkeit***
tab pgerwzeit

clonevar betrzug = pgerwzeit
mvdecode betrzug, mv(-1 -2)
lab var betrzug "Dauer der Betriebszugehörigkeit"


*** Sprachkenntnisse ***

*Deutsche Sprache: Sprechen CLEAN
clonevar plj0071_clean = plj0071
mvdecode plj0071_clean, mv(-1 -2) 
lab var plj0071_clean "Deutsch: Sprechen"


*Deutsche Sprache: Schreiben
tab plj0072 migback

*Deutsche Sprache: Schreiben CLEAN
clonevar plj0072_clean = plj0072
mvdecode plj0072_clean, mv(-1 -2) 
lab var plj0072_clean "Deutsch: Schreiben"

*Deutsche Sprache: Lesen
tab plj0073 migback

*Deutsche Sprache: Lesen CLEAN
clonevar plj0073_clean = bhp_192_03
mvdecode plj0073_clean, mv(-1 -2) 
lab var plj0073_clean "Deutsch: Lesen"


*Englisch: Sprechen
tab plj0698 migback

*Englisch: Sprechen CLEAN
clonevar plj0698_clean = plj0698 
mvdecode plj0698_clean, mv(-5 -2 -1) 
lab var plj0698_clean "Englisch: Sprechen"

*Englisch: Schreiben
tab plj0699 migback

*Englisch: Schreiben CLEAN
clonevar plj0699_clean = plj0699 
mvdecode plj0699_clean, mv(-5 -2) 
lab var plj0699_clean "Englisch: Schreiben"

*Englisch: Lesen
tab plj0700 migback

*Englisch: Lesen CLEAN
clonevar plj0700_clean = plj0700 
mvdecode plj0700_clean, mv(-5 -2 -1) 
lab var plj0700_clean "Englisch: Lesen"






*************************************
***** b. Editierte, gekuerzte Variablen
*************************************

*Var dafür, seit wie vielen Jahren jemand in Dtl. ist
 gen ysm = syear - migjahr


* Alter erstellen
gen alter = 2017 - gebjahr  if gebjahr!=.

*alter quadrieren, weil status nicht linear zu alter ansteigt
gen alter_quadriert = alter * alter

*Alter bei Migration
gen altermig = alter - ysm 

*Erstellen einer neuen Variable mit gruppierten ISEI Werten
recode pgisei08 (-2 -1=.) (11/20=1) (20/30=2) (30/40=3) (40/50=4) (50/60=5) (60/70=6) (70/80=7) (80/90=8), gen (iseiwerte_short)
lab var iseiwerte_short "ISEI Werte Gruppiert"
lab def iseiwerte_short 1 "11 bis 20" 2 "20 bis 30" 3 "30 bis 40" 4 "40 bis 50" 5 "50 bis 60" 6 "60 bis 70" 7 "70 und 80" 8 "ab 80"
lab val iseiwerte_short iseiwerte_short

/* Betriebszugehoerigkeit: Zusammenfassung in Jahresgruppen*/
recode betrzug (.1/1=1) (1.1/2=2) (2.1/3=3) (3.1/4=4) (4.1/5=5) (5.1/6=6) (6.1/7=7) (7.1/8=8) (8.1/9=9) (9.1/10=10) (10.1/12=12) (12.1/14=14) (14.1/16=16) (16.1/18=18) (18.1/20=20) (20.1/25=25) (25.1/30=30) (30.1/35=35) (35.1/40=40) (40.1/45=45) (45.1/50=50) (50.1/55=55) (55.1/60=60) (60.1/64.6=65), gen (betrzug_short)
lab var betrzug_short "Betriebszugehörigkeitsjahre gruppiert"
lab def betrzug_short 1 "bis ein Jahr" 2 "1-2 Jahre" 3 "2-3 Jahre" 4 "3-4 Jahre" 5 "4-5 Jahre" 6 "5-6 Jahre" 7 "6-7 Jahre" 8 "7-8 jahre" 9 "8-9 Jahre" 10 "9-10 Jahre" 12 "10-12 Jahre" 14 "12-14 Jahre" 16 "14-16 Jahre" 18 "16-18 Jahre" 20 "18-20 Jahre" 25 "20-25 Jahre" 30 "25-30 Jahre" 35 "30-35 Jahre" 40 "35-40 Jahre" 45 "40-45 Jahre" 50 "45-50 Jahre" 55 "50-55 Jahre" 60 "55-60 Jahre" 65 "60-65 Jahre"
lab val betrzug_short betrzug_short


*** Vollzeitbeschäftigte ***
tab bhp_33
clonevar vollzeit = bhp_33
mvdecode vollzeit, mv(2/10)
lab var vollzeit "Beschäftigte in Vollzeit"

*** Teilzeitbeschäftigte ***
tab bhp_33
clonevar teilzeit = bhp_33
mvdecode teilzeit, mv(1 3 4 5 6 7 8 9 10)
lab var teilzeit "Beschäftigte in Teilzeit"


*** Unternehmensgroesse ***
tab pgbetr
recode pgbetr (-1=.) (11=.)

*missings der Bildungsvar entfernt
recode pgisced11 (-1=.)

*** Sprache ***

** Erstellen der neuen Variablen

gen deutsch_sprechen = 5 - plj0071 if plj0071>0

gen deutsch_schreiben = 5 - plj0072 if plj0072>0

gen deutsch_lesen = 5 - plj0073 if plj0073>0

egen deutsch_gesamt = rowmean(deutsch_lesen deutsch_schreiben deutsch_sprechen)





gen englisch_sprechen = 5 - plj0698 if plj0698>0

gen englisch_schreiben = 5 - plj0699 if plj0699>0

gen englisch_lesen = 5 - plj0700 if plj0700>0

egen englisch_gesamt = rowmean(englisch_lesen englisch_schreiben englisch_sprechen)


*Begrenzen auf Personen mit direkter Mig.erfahrung
replace deutsch_gesamt = . if migback!=2

* replace deutsch_gesamt = 1.deutsch_gesamt if syear==2020 & (pid==1.pid)

* replace englisch_gesamt = 1.englisch_gesamt if syear==2020 & (pid==1.pid)

******************************************************************
******** Begrenzen der Stichprobe
**************************************************************


keep if alter>=18 & alter<=65 
keep if pgemplst==1 | pgemplst==2
keep if migback==1 | migback==2
replace deutsch_gesamt = . if migback!=2


*Tabelle Abbildung 2. Generation
*tab migback [aweight=bhphrf], sum(pgisei08)


********************************************************************************
********************************************************************************
*****2. Deskriptive Statistik
********************************************************************************
********************************************************************************


tab migback [aweight=bhphrf], sum(pgisei08)
/* M.m. direktem Migrationshintergrund wesentlich geringeren ISEI-Wert als ohne Mig.*/

* Betrachtung Kreuztabelle Migrationserfahrung Berufl. Status Gruppiert 10er Schritte
tab migback iseiwerte_short

* Betrachtung Kreuztabelle Berufl. Status  Haupttaskgruppen
tab iseiwerte_short haupttask


* Betrachtung Kreuztabelle Berufl. Status Gruppiert  Deutschkenntnisse
tab iseiwerte_short deutsch_gesamt

* Betrachtung Kreuztabelle Berufl. Status Gruppiert  Englischkenntnisse
tab iseiwerte_short englisch_gesamt


* Betrachtung Mittelwerte Berufl. Status - aufgeteilt nach Haupttaskgruppe und Migrationserfahrung
tab haupttask migback, sum(pgisei08)


*Pearson's r Korrelation - Zusammenhang Berufl. Status Sprache - übergreifend
pwcorr pgisei08 deutsch_gesamt, star(0.001) 
*--> positiver Zusammenhang, mittel-stark, aber signifikant
pwcorr pgisei08 englisch_gesamt, star(0.05)
*--> s.o.

/*T-Test, um Signifikanz des Zusammenhangs feststellen */
ttest pgisei08, by(migback)


*Pearson's r Korrelation - Zusammenhang Berufl. Status Sprache - Gruppiert nach Haupttask
tab haupttask if pgisei08!=. & deutsch_gesamt!=.
bys haupttask: pwcorr pgisei08 deutsch_gesamt, star(0.05)

tab haupttask if pgisei08!=. & englisch_gesamt!=.
bys haupttask: pwcorr pgisei08 englisch_gesamt, star(0.05)

*in Bezug auf Betriebsgröße
tab haupttask if pgisei08!=. & deutsch_gesamt!=.
bys haupttask: pwcorr pgisei08 deutsch_gesamt if pgbetr<6, star(0.05)
bys haupttask: pwcorr pgisei08 deutsch_gesamt if pgbetr>=6, star(0.05)
/* Deutschkenntnisse haben im Bezug auf Status in größeren Betrieben der 
HT-Gruppe 5 eine größere Bedeutung als in Kleinbetrieben*/

bys haupttask: pwcorr pgisei08 migback if pgbetr<6, star(0.05)
bys haupttask: pwcorr pgisei08 migback if pgbetr>=6, star(0.05)
/* der negative Zusammenhang in Kleinbetrieben der HT-Gruppe 5 ist 
größer als in größeren Betrieben(in Bezug auf Migrationserfahrung und Status)*/

*Berufe für einzelne Haupttaskgruppen anzeigen lassen
*Bsp:
tab pgisco08 if haupttask==3


*Boxsplot-Diagramm erstellen (z.B. einzeln für alle Haupttask-Gruppen)
graph box pgisei08 if haupttask==1, over(migback)



/* Vergleich Mittelwertunterschiede mit oder ohne Migrationserfahrung
und Unterscheidung Klein-/ größere Betriebe in HT-Gruppe 5*/
tab pgbetr if haupttask==5 & migback==2 & pgbetr<6, sum(pgisei08)
tab pgbetr if haupttask==5 & migback==2 & pgbetr>5, sum(pgisei08)
tab pgbetr if haupttask==5 & migback==1 & pgbetr<6, sum(pgisei08)
tab pgbetr if haupttask==5 & migback==1 & pgbetr>5, sum(pgisei08)
/* --> in kleineren Betrieben  erreichen M. ohne Migrationshintergrund
einen höheren Status als mit Mig.hintergrund --> Vermutung, dass M.
ohne Mig.hintergrund eher leitende Positionen innehaben 
in größeren Betrieben erreichen Menschen generell einen höheren Status
(vmtl. mehr Aufstiegschancen). M. ohne Migrationshintergrund erreichen
dennoch wieder einen höheren Status*/

tab pgbetr haupttask, col








********************************************************************************
********************************************************************************
*****3. Induktive, statistische Analyse
********************************************************************************
********************************************************************************

*In Frage kommende Variablen fuer die Regression ausgeben
tab1 migback ///
 aufenthaltst anerkennung_educ bildungschance_erh bildungsab_ausl ausb ///
 hochsch_stud schulab_ausl schulab_de migjahr betrzug betrzug_short

*Informationen über Missings und nicht-missings der einzelnen Var --> relevant für aussortieren von Var, die zu viele Menschen rauswerfen 
misstable summarize pgisei08 deutsch_gesamt pgisced11 ausb ///
   schulab_de ysm betrzug
misstable summarize pgisei08 deutsch_gesamt pgisced11 ausb ///
  schulab_de ysm betrzug if migback==2
  

***Regressionsanalsen***

*Variablen: Berufl. Status  <-   Deutschkenntnisse
reg pgisei08 deutsch_gesamt

*Bildungskontrolle:
reg pgisei08 deutsch_gesamt i.pgisced11

*Einbeziehung der Haupttaskgruppen (mit Bildungskontrolle):
reg pgisei08 deutsch_gesamt i.pgisced11 i.haupttask



*Regressionsanalyse mit allen Kontrollvar
* Variablen: Berufl. Status <- Deutschkenntnisse Bildungsstand Berufl/ Schulabschluss JahreSeitMigration LaengeBetriebszugehoerigkeit
reg pgisei08 deutsch_gesamt i.pgisced11 i.ausb ///
 i.schulab_de ysm betrzug
 
* hier noch hingefuegt: Alter  Alter quadiert  Geschlecht 
reg pgisei08 deutsch_gesamt i.pgisced11 ysm betrzug alter alter_quadriert i.sex

*beste Version:
* hier wurde JahreSeitMigration herausgenommen und das Alter bei der Migration mitreingenommen
* es wurde getestet, welche der beiden Variablen mehr Erklärkraft besitzt
reg pgisei08 deutsch_gesamt i.pgisced11 betrzug alter altermig alter_quadriert i.sex

*Reduziert auf die signifikanten Variablen:
reg pgisei08 deutsch_gesamt i.pgisced11 alter alter_quadriert altermig



*Interaktions-Regressionsanalyse
* Variablen: Berufl. Status    <- Interaktion: Deutschkenntnisse  - Haupttaskgruppen Bildungsstand
reg pgisei08 c.deutsch_gesamt##i.haupttask i.pgisced11
margins , dydx(deutsch_gesamt) over(haupttask)

*Grafik:
marginsplot


  







display "$S_TIME $S_DATE"

log close 


