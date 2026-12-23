// Vianočný e-mail ku knihe Prísne tajné -- poslanie z Gmailu cez Google Apps Script.
// 1. Na server nahraj darcek.html a obalka-email.jpg (vedľa prisne-tajne.pdf).
// 2. Otvor https://script.google.com, Nový projekt, zmaž všetko a vlož tento kód.
// 3. Doplň Marcelovu adresu do KOMU nižšie a ulož (Ctrl+S).
// 4. Hore vyber funkciu posliSebe a klikni Spustiť. Google sa raz opýta na povolenie
//    (posielanie e-mailov a prístup na web) -- povoľ.
// 5. Pozri si e-mail vo svojej schránke. Ak je v poriadku, vyber posliMarcelovi a Spustiť.

const KOMU = 'sem-napis-marcelovu@adresu.sk';
const PREDMET = 'Prísne tajná zásielka pod stromček';
const ODOSIELATEL = 'Erik';
const EMAIL_HTML = 'https://skripta.mechatronika.cool/darcek.html';

const TEXT = [
  'Milý Marcel,',
  '',
  'k Vianociam Ti posielam nezvyčajný darček: knihu, ktorú som napísal ja s využitím umelej inteligencie.',
  'Prísne tajné – Dejiny špionáže, jej remesla a vynálezov.',
  '',
  'Pre Kindle (AZW3): https://skripta.mechatronika.cool/prisne-tajne.azw3',
  'PDF: https://skripta.mechatronika.cool/prisne-tajne.pdf',
  '',
  'Pokojné Vianoce a veľa zdravia v novom roku!',
  'Erik',
].join('\n');

function posli_(komu) {
  const html = UrlFetchApp.fetch(EMAIL_HTML).getContentText('UTF-8');
  GmailApp.sendEmail(komu, PREDMET, TEXT, { htmlBody: html, name: ODOSIELATEL });
  Logger.log('Odoslané na ' + komu);
}

function posliSebe() {
  posli_(Session.getActiveUser().getEmail());
}

function posliMarcelovi() {
  if (KOMU.indexOf('sem-napis') === 0) throw new Error('Najprv doplň Marcelovu adresu do KOMU.');
  posli_(KOMU);
}
