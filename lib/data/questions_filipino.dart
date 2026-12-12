import '../models/question_model.dart';

class LocalizedQuestionContent {
  final String question;
  final List<String> options;
  final String explanation;

  const LocalizedQuestionContent({
    required this.question,
    required this.options,
    required this.explanation,
  });
}

/// Curated, reviewed Filipino study translations for LTO Exam Coach reviewer.
/// English remains the canonical original question dataset.
/// Filipino is provided as an optional localized study reviewer version.
/// All translations strictly preserve 1-to-1 option ordering and correctAnswerIndex.
class QuestionsFilipinoData {
  static const Map<String, LocalizedQuestionContent> translations = {
    'tr_001': LocalizedQuestionContent(
      question: 'Sa ilalim ng batas trapiko ng Pilipinas (RA 4136), ano ang kahulugan ng kumikislap na pulang ilaw (flashing red light) sa panulukan?',
      options: [
        'Bumagal at magpatuloy nang may pag-iingat nang hindi humihinto',
        'Ganap na huminto, magbigay-daan sa tumatawid na trapiko at mga naglalakad, saka magpatuloy kung ligtas na',
        'Huminto at maghintay hanggang sa maging berdeng ilaw ito',
        'Bumilis upang makatawid agad sa panulukan bago dumating ang ibang sasakyan',
      ],
      explanation: 'Ang kumikislap na pulang ilaw ay gumagana katulad ng STOP sign. Dapat ganap na huminto ang tsuper bago ang stop line, magbigay-daan sa parating na trapiko at mga naglalakad, at magpatuloy lamang kapag ligtas.',
    ),
    'tr_002': LocalizedQuestionContent(
      question: 'Sa ilalim ng RA 10913 (Anti-Distracted Driving Act), alin sa mga sumusunod ang mahigpit na ipinagbabawal habang nagmamaneho o pansamantalang nakatigil sa pulang ilaw?',
      options: [
        'Paggamit ng hands-free dash-mounted phone para sa nabigasyon gamit ang voice prompts',
        'Paghawak at pagbabasa ng text message o pagtawag gamit ang hawak na cellphone',
        'Pakikinig sa audio ng gabay sa kalsada sa pamamagitan ng vehicular speakers',
        'Pag-aayos ng lakas ng built-in car radio gamit ang controls sa manibela',
      ],
      explanation: 'Ipinagbabawal ng RA 10913 ang paghawak at paggamit ng handheld electronic device habang nagmamaneho o pansamantalang nakatigil sa panulukan, red light, o trapiko.',
    ),
    'tr_003': LocalizedQuestionContent(
      question: 'Ano ang validity period ng isang Student Permit na inisyu ng Land Transportation Office (LTO)?',
      options: [
        '6 na buwan mula sa petsa ng pag-isyu',
        '1 taon mula sa petsa ng pag-isyu',
        '3 buwan mula sa petsa ng pag-isyu',
        '3 taon mula sa petsa ng pag-isyu',
      ],
      explanation: 'Ang LTO Student Permit ay may bisa sa loob ng 1 taon (12 buwan) mula sa petsa ng pag-isyu ayon sa mga alituntunin ng LTO.',
    ),
    'tr_004': LocalizedQuestionContent(
      question: 'Sa ilalim ng RA 4136, ano ang pinakamataas na pinapahintulutang takbo (maximum speed limit) para sa mga pampasaherong kotse at motorsiklo sa bukas na kalsada sa lalawigan na walang blind corners?',
      options: [
        '60 km/h',
        '80 km/h',
        '100 km/h',
        '50 km/h',
      ],
      explanation: 'Itinatakda ng Seksyon 35(b) ng RA 4136 ang maximum speed limit na 80 km/h sa mga bukas na kalsada sa probinsya na walang blind corner para sa mga pampasaherong sasakyan at motorsiklo.',
    ),
    'tr_005': LocalizedQuestionContent(
      question: 'Sa ilalim ng Republic Act No. 10930, ilang taon ang magiging bisa ng driver\'s license kapag nag-renew kung walang anumang tala ng paglabag sa batas trapiko ang tsuper?',
      options: [
        '3 taon',
        '5 taon',
        '10 taon',
        '15 taon',
      ],
      explanation: 'Pinahihintulutan ng RA 10930 ang pagpapalawig ng bisa ng lisensya hanggang 10 taon sa pag-renew para sa mga tsuper na walang anumang demerit points o paglabag.',
    ),
    'tr_006': LocalizedQuestionContent(
      question: 'Ano ang legal na obligasyon ng isang tsuper sa paglapit ng isang opisyal na emergency vehicle na gumagamit ng sirena o kumikislap na ilaw?',
      options: [
        'Bumilis upang manatili sa unahan ng emergency vehicle',
        'Agad na magbigay-daan, tumabi sa kanang gilid ng kalsada, at huminto hanggang sa makalampas ito',
        'Panatilihin ang kasalukuyang bilis at manatili sa sariling linya',
        'Buksan ang hazard lights at sumunod nang dikit sa likod ng emergency vehicle',
      ],
      explanation: 'Sa ilalim ng Seksyon 43 ng RA 4136, dapat agad na magbigay-daan ang tsuper sa emergency vehicle sa pamamagitan ng pagtabi sa kanan at paghinto.',
    ),
    'tr_010': LocalizedQuestionContent(
      question: 'Sa ilalim ng RA 10586 (Anti-Drunk and Drugged Driving Act), ano ang standardized field sobriety tests na dapat isagawa ng traffic enforcer kung pinaghihinalaang nakainom ang tsuper?',
      options: [
        'Eye Exam, Hearing Test, at Pulse Check',
        'Horizontal Gaze Nystagmus (HGN), Walk-and-Turn, at One-Leg Stand',
        'Coin Toss, Fingerprint Scan, at Reflex Tap',
        'Straight Line Run, Squat Jump, at Breath Hold',
      ],
      explanation: 'Itinatakda ng RA 10586 ang tatlong standardized field sobriety tests: ang Horizontal Gaze Nystagmus (HGN), Walk-and-Turn, at One-Leg Stand test.',
    ),
    'rs_001': LocalizedQuestionContent(
      question: 'Ano ang pangunahing dapat gawin kapag papalapit sa isang hugis oktagon na pulang senyas na may puting salitang \'STOP\'?',
      options: [
        'Bumagal at dahan-dahang tumuloy kung walang nakikitang sasakyan',
        'Ganap na huminto sa stop line, magbigay-daan sa lahat ng tumatawid na sasakyan at pedestrian, bago magpatuloy kung ligtas na',
        'Huminto lamang kung may nakatayong traffic enforcer',
        'Bumusina at bumilis sa pagtawid',
      ],
      explanation: 'Ang pulang STOP sign ay isang regulatory sign na nag-aatas ng ganap na paghinto bago ang stop line o pedestrian lane at pagbibigay-daan sa lahat bago magpatuloy.',
    ),
    'rs_002': LocalizedQuestionContent(
      question: 'Ano ang kahulugan ng baligtad na tatsulok (inverted triangle) na senyas na may pulang border at puting background?',
      options: [
        'Stop (Ganap na Huminto)',
        'Yield / Give Way (Magbigay ng Daan sa parating na trapiko)',
        'No Entry (Bawal Pumasok)',
        'Pedestrian Crossing (Tawiran ng Tao)',
      ],
      explanation: 'Ang baligtad na equilateral triangle ay ang internasyonal at LTO standard na hugis para sa "Yield" o "Give Way", na nag-aatas sa tsuper na magbigay-daan sa mga sasakyan sa pangunahing kalsada.',
    ),
    'rs_003': LocalizedQuestionContent(
      question: 'Ano ang ibig sabihin ng pabilog na regulatory sign na may pulang border, itim na kurbang palaso pakaliwa, at may pulang diagonal slash?',
      options: [
        'Matarik na kurba pakaliwa sa unahan',
        'Bawal Kumaliwa (No Left Turn)',
        'Pinapayagan ang U-turn',
        'Magtatapos ang kaliwang linya',
      ],
      explanation: 'Ang pulang bilog na may diagonal slash sa ibabaw ng palaso ay nagpapahiwatig ng pagbabawal — sa sitwasyong ito, Bawal Kumaliwa (No Left Turn).',
    ),
    'rm_001': LocalizedQuestionContent(
      question: 'Ano ang kahulugan ng isang putol-putol na puting linya (broken white line) sa kalsada?',
      options: [
        'Naghihiwalay sa trapikong magkasalubong; mahigpit na bawal mag-overtake',
        'Naghihiwalay sa mga linya ng trapiko sa iisang direksyon; pinapayagan ang pagpapalit ng linya at pag-overtake kung ligtas',
        'Nagpapahiwatig ng daanan para lamang sa mga naglalakad',
        'Nagmamarka sa panlabas na gilid ng shoulder ng kalsada',
      ],
      explanation: 'Ang putol-putol na puting linya ay naghihiwalay sa mga lane na patungo sa parehong direksyon at nagpapahintulot sa ligtas na paglipat ng linya at pag-overtake.',
    ),
    'rm_002': LocalizedQuestionContent(
      question: 'Ano ang panuntunan kapag may dobleng linyang dilaw (double solid yellow line) sa gitna ng two-way na kalsada?',
      options: [
        'Pinapayagan ang pag-overtake anumang oras kung walang kasalubong sa loob ng 50 metro',
        'Mahigpit na ipinagbabawal ang pag-overtake o pagtawid sa linya mula sa magkabilang direksyon',
        'Pinapayagan lamang ang pag-overtake para sa mga motorsiklo',
        'Pinapayagan ang pag-overtake sa oras lamang ng araw',
      ],
      explanation: 'Ang double solid yellow line ay nangangahulugang mahigpit na bawal mag-overtake o lumagpas sa linya ang mga sasakyan mula sa magkabilang direksyon.',
    ),
    'row_001': LocalizedQuestionContent(
      question: 'Sa ilalim ng Seksyon 42(a) ng RA 4136, kapag ang dalawang sasakyan ay sabay na dumating sa isang panulukan na walang senyas, sino ang may karapatan sa daan (Right of Way)?',
      options: [
        'Ang tsuper na nasa kaliwa ay dapat magbigay-daan sa tsuper na nasa kanan',
        'Ang tsuper na nasa kanan ay dapat magbigay-daan sa tsuper na nasa kaliwa',
        'Ang mas malaking sasakyan ang awtomatikong may karapatan sa daan',
        'Ang sasakyang mas mabilis ang takbo ang may karapatan sa daan',
      ],
      explanation: 'Ayon sa Seksyon 42(a) ng RA 4136, ang sasakyan na nasa kaliwa ay dapat magbigay-daan sa sasakyan na nasa kanyang kanang bahagi kung sabay silang dumating sa panulukan.',
    ),
    'ov_001': LocalizedQuestionContent(
      question: 'Ano ang pangkalahatang batas sa pag-overtake ng isa pang sasakyan na kapareho mo ng direksyon sa two-lane na kalsada?',
      options: [
        'Mag-overtake sa kanang bahagi lamang',
        'Lumusot sa kaliwang bahagi sa ligtas na agwat at huwag babalik sa kanan hanggang hindi ligtas na nakalayo',
        'Tuloy-tuloy na bumusina habang tumatabi sa sasakyan',
        'Mag-flash ng high beam at pilitin ang sasakyan na tumabi sa shoulder',
      ],
      explanation: 'Itinatakda ng Seksyon 39 ng RA 4136 na ang pag-overtake ay dapat gawin sa kaliwang bahagi nang may ligtas na agwat at bumalik lamang sa kanang lane kapag ligtas na nakalampas.',
    ),
    'pk_001': LocalizedQuestionContent(
      question: 'Sa ilalim ng Seksyon 46 ng RA 4136, ilang metro ang pinakamababang layo mula sa isang fire hydrant bago maaaring pumarada?',
      options: [
        '2 metro',
        '4 na metro',
        '6 na metro',
        '10 metro',
      ],
      explanation: 'Sa ilalim ng Seksyon 46(f) ng RA 4136, mahigpit na ipinagbabawal ang pagparada sa loob ng apat (4) na metro mula sa anumang fire hydrant upang magamit ito ng mga bumbero.',
    ),
    'dd_001': LocalizedQuestionContent(
      question: 'Ano ang tinatawag na "two-second rule" sa defensive driving?',
      options: [
        'Ang oras bago huminto sa red light',
        'Ang ligtas na agwat (following distance) sa likod ng sinusundang sasakyan sa normal na kondisyon ng panahon',
        'Ang oras na pinapayagan sa paggamit ng busina',
        'Ang tagal ng pag-signal bago lumiko',
      ],
      explanation: 'Ang two-second rule ay standard na gabay para sa ligtas na sumusunod na agwat sa pagitan ng iyong sasakyan at ng sasakyan sa iyong harapan.',
    ),
    'sf_001': LocalizedQuestionContent(
      question: 'Sa ilalim ng RA 10913 (Anti-Distracted Driving Act), saan maaaring legal na ipuwesto ang cellphone para sa nabigasyon?',
      options: [
        'Hawak sa kamay ng tsuper kapantay ng manibela',
        'Naka-mount sa dashboard sa loob ng safe zone nang hindi humaharang sa paningin ng tsuper',
        'Nakapatong sa kandungan (lap) ng tsuper',
        'Naka-kabit mismo sa gitna ng windshield sa tapat ng mata',
      ],
      explanation: 'Pinapayagan ng RA 10913 ang mga navigation device kung nakakabit ito sa itinalagang safe zone sa dashboard at hindi humaharang sa malinaw na paningin sa daan.',
    ),
    'sf_003': LocalizedQuestionContent(
      question: 'Sa ilalim ng Republic Act No. 8750 (Seat Belts Use Act of 1999), sinu-sino ang dapat magsuot ng seatbelt sa loob ng umaandar na sasakyan?',
      options: [
        'Tsuper lamang',
        'Tsuper at pasahero sa unahang upuan lamang',
        'Ang tsuper at lahat ng pasahero sa unahan at likurang upuan',
        'Mga pasahero lamang sa likod',
      ],
      explanation: 'Inoobliga ng RA 8750 ang tsuper at lahat ng pasahero sa unahan at likuran ng pribadong sasakyan na magsuot ng seatbelt habang umaandar ang makina.',
    ),
    'mc_001': LocalizedQuestionContent(
      question: 'Sa ilalim ng RA 10054, sino ang dapat magsuot ng standard na helmet sa motorsiklo?',
      options: [
        'Ang drayber lamang sa national highway',
        'Ang drayber at ang angkas, sa anumang kalsada',
        'Ang mga sakay ng motorsiklo na higit 125cc lamang',
        'Ang mga nagmamaneho sa gabi lamang',
      ],
      explanation: 'Inaatas ng RA 10054 na ang lahat ng drayber ng motorsiklo at ang kanilang angkas ay magsuot ng standard na helmet sa anumang kalsada.',
    ),
    'mc_002': LocalizedQuestionContent(
      question: 'Magkano ang multa sa UNANG paglabag sa hindi pagsusuot ng standard na helmet sa ilalim ng RA 10054?',
      options: [
        'P500',
        'P1,500',
        'P5,000',
        'P10,000',
      ],
      explanation: 'Ayon sa RA 10054, P1,500 ang multa sa unang paglabag, P3,000 sa ikalawa, P5,000 sa ikatlo, at P10,000 kasama ang pagkumpiska ng lisensya sa ikaapat at mga susunod.',
    ),
    'mc_003': LocalizedQuestionContent(
      question: 'Sa ilalim ng RA 10666, kailan maaaring umangkas ang isang bata sa motorsiklo sa pampublikong kalsada na mabilis at mabigat ang trapiko?',
      options: [
        'Kapag ang bata ay hindi bababa sa 5 taong gulang',
        'Kung abot ng paa ng bata ang foot pegs, kaya niyang yakapin ang baywang ng drayber, at may suot na tamang helmet',
        'Anumang oras basta magulang ang nagmamaneho',
        'Sa araw lamang',
      ],
      explanation: 'Pinapayagan lamang ng RA 10666 ang batang angkas kung abot niya ang foot pegs, kaya niyang yakapin ang baywang ng drayber, at may suot na standard na helmet. May eksepsiyon lamang sa medical emergency.',
    ),
    'mc_004': LocalizedQuestionContent(
      question: 'Magkano ang multa sa unang paglabag sa RA 10666 (Children\'s Safety on Motorcycles Act)?',
      options: [
        'P1,000',
        'P3,000',
        'P5,000',
        'P10,000',
      ],
      explanation: 'P3,000 ang multa sa unang paglabag, P5,000 sa ikalawa, at P10,000 na may isang buwang suspensyon ng lisensya sa ikatlo. Ang mga susunod na paglabag ay maaaring magresulta sa pagbawi ng lisensya.',
    ),
    'mc_005': LocalizedQuestionContent(
      question: 'Ayon sa RA 11235 (Motorcycle Crime Prevention Act), ano ang dapat na katangian ng plaka ng motorsiklo?',
      options: [
        'Pininturahan ng may-ari gamit ang kamay',
        'Mas malaki, nababasa, at color-coded na plaka na mababasa mula sa hindi bababa sa 15 metro',
        'Nakalagay lamang sa harap ng motorsiklo',
        'Opsyonal para sa motorsiklong mas mababa sa 150cc',
      ],
      explanation: 'Inaatas ng RA 11235 ang mas malaki, nababasa at color-coded na plaka sa motorsiklo na mababasa mula sa layong hindi bababa sa 15 metro.',
    ),
    'mc_006': LocalizedQuestionContent(
      question: 'Aling preno ang dapat gamitin para sa pinakamaikli at pinakaligtas na paghinto ng motorsiklo?',
      options: [
        'Preno sa likod lamang',
        'Preno sa harap lamang',
        'Sabay ang preno sa harap at likod, nang dahan-dahan',
        'Engine braking lamang',
      ],
      explanation: 'Ang sabay at maayos na paggamit ng dalawang preno ang nagbibigay ng pinakamaikli at pinakaligtas na paghinto. Ang preno sa harap ang may pinakamalaking lakas sa paghinto.',
    ),
    'mc_007': LocalizedQuestionContent(
      question: 'Kapag dumaraan sa kurbada, kailan ka dapat bumagal?',
      options: [
        'Sa gitna ng kurbada',
        'Bago pumasok sa kurbada, saka panatilihing pantay ang gas habang lumiliko',
        'Pagkalabas ng kurbada',
        'Hindi kailangang bumagal kapag naka-motorsiklo',
      ],
      explanation: 'Bumagal bago ang kurbada habang tuwid pa ang motorsiklo. Ang malakas na pagpreno sa gitna ng kurbada ay maaaring magpadulas sa gulong.',
    ),
    'mc_008': LocalizedQuestionContent(
      question: 'Ilang angkas ang maaaring isakay ng karaniwang motorsiklong dalawa ang gulong?',
      options: [
        'Isang angkas lamang',
        'Dalawang adulto',
        'Dalawang adulto at isang bata',
        'Kahit ilan basta ligtas',
      ],
      explanation: 'Isang angkas lamang ang pinapayagan sa motorsiklong dalawa ang gulong. Dapat nakaupo siya nang nakabukaka sa likod ng drayber, nakatapak sa foot pegs, at may suot na standard na helmet.',
    ),
    'mc_009': LocalizedQuestionContent(
      question: 'Bakit dapat iwasan ng rider na pumuwesto sa blind spot ng kotse o truck?',
      options: [
        'Dahil bawal tumabi sa anumang sasakyan',
        'Dahil maaaring hindi ka makita ng drayber at bigla siyang lumipat sa linya mo',
        'Dahil mas malakas ito sa gasolina',
        'Dahil nasisira nito ang salamin ng motorsiklo',
      ],
      explanation: 'Maliit ang motorsiklo at madaling hindi mapansin. Kung nasa blind spot ka, maaaring lumipat ang drayber sa iyong linya nang hindi ka nakikita.',
    ),
    'mc_010': LocalizedQuestionContent(
      question: 'Ano ang pinakaligtas na kasuotan sa pagmamaneho ng motorsiklo?',
      options: [
        'Shorts at tsinelas para komportable',
        'Mahabang pantalon, jacket, gloves, at saradong sapatos',
        'Kahit anong damit basta may helmet',
        'Madilim na damit sa gabi para hindi ka maabala',
      ],
      explanation: 'Pinoprotektahan ng mahabang pantalon, jacket, gloves at saradong sapatos ang iyong balat kapag natumba. Nakakatulong din ang matingkad o reflective na damit para makita ka ng iba.',
    ),
    'mc_011': LocalizedQuestionContent(
      question: 'Ano ang dapat gawin kapag dadaan sa madulas na bahagi tulad ng basang steel plate o pinturang marka sa kalsada?',
      options: [
        'Pumreno nang malakas habang nasa ibabaw nito',
        'Ihilig nang husto ang motorsiklo',
        'Panatilihing tuwid ang motorsiklo, magmaneho nang maayos, at iwasan ang biglang pagpreno o pagliko',
        'Bumilis agad para mas mabilis makatawid',
      ],
      explanation: 'Madulas ang steel plate, pinturang linya at takip ng manhole kapag basa. Manatiling tuwid at iwasan ang biglaang galaw hanggang makalampas.',
    ),
    'mc_012': LocalizedQuestionContent(
      question: 'Paano ligtas na magsakay ng angkas?',
      options: [
        'Paupuin nang patagilid para komportable',
        'Dapat nakaupo nang nakabukaka, nakakapit sa rider o grab rail, nakatapak sa pegs, at sumasabay sa hilig ng rider',
        'Dapat nakatayo ang angkas sa foot pegs',
        'Dapat humilig ang angkas sa kabilang direksyon ng liko',
      ],
      explanation: 'Dapat nakaupo nang nakabukaka ang angkas, nakatapak sa pegs, nakakapit, at sumasabay sa galaw ng rider sa liko para manatiling balanse ang motorsiklo.',
    ),
    'mc_013': LocalizedQuestionContent(
      question: 'Pinapayagan bang dumaan ang motorsiklo sa bangketa para makaiwas sa trapiko?',
      options: [
        'Oo, kung napakabigat ng trapiko',
        'Oo, basta bumusina ka',
        'Hindi, ang bangketa ay para lamang sa mga naglalakad',
        'Oo, pero sa maikling distansya lamang',
      ],
      explanation: 'Ang bangketa ay para sa mga naglalakad. Bawal at mapanganib ang pagdaan dito gaano man kabigat ang trapiko.',
    ),
    'mc_014': LocalizedQuestionContent(
      question: 'Saan sa linya karaniwang dapat pumwesto ang rider para mas makita siya?',
      options: [
        'Laging sa pinakagilid ng kalsada',
        'Sa puwestong makikita ka ng drayber sa harap sa kanyang salamin, kadalasang bahagyang kaliwa ng gitna',
        'Sa linya sa pagitan ng dalawang kotse',
        'Diretso sa likod ng kotse sa harap, nang pinakamalapit',
      ],
      explanation: 'Kapag nasa puwestong makikita ka ng drayber sa harap sa salamin, mas kita ka at may espasyo kang makaiwas. Mapanganib ang pagsingit sa linya o pagdikit.',
    ),
    'mc_015': LocalizedQuestionContent(
      question: 'Sa karaniwang bilis, paano sinisimulan ang pagliko ng motorsiklo?',
      options: [
        'Sa paglipat lamang ng bigat ng katawan',
        'Sa pagtulak pasulong ng manibela sa panig na liliko ka (counter-steering)',
        'Sa malakas na pagpreno',
        'Sa matalas na pagpihit ng manibela papunta sa liko',
      ],
      explanation: 'Sa bilis, ang pagtulak sa kaliwang hawakan ay nagpapahilig at nagpapaliko sa motorsiklo pakaliwa, at ang pagtulak sa kanan ay pakanan. Tinatawag itong counter-steering.',
    ),
    'mc_016': LocalizedQuestionContent(
      question: 'Bago magmaneho, alin sa mga ito ang bahagi ng basic na pagsusuri ng motorsiklo?',
      options: [
        'Hangin ng gulong, preno, ilaw, busina, at kadena',
        'Ang gasolina lamang',
        'Ang side mirror lamang',
        'Wala, kung bago ang motorsiklo',
      ],
      explanation: 'Suriin ang gulong, preno, ilaw, busina, kadena at mga likido bago bumiyahe. Mas madaling makita ang problema habang nakaparada kaysa nasa kalsada.',
    ),
    'mc_017': LocalizedQuestionContent(
      question: 'Bakit mapanganib ang pagsingit-singit sa pagitan ng mga linya (lane splitting) sa umaandar na trapiko?',
      options: [
        'Mapanganib lamang ito sa malalaking motorsiklo',
        'Hindi ka inaasahan ng mga drayber, maaaring may magbukas ng pinto, at maaaring lumipat ng linya ang kotse nang hindi ka nakikita',
        'Hindi ito kailanman mapanganib',
        'Mas malakas lamang ito sa gasolina',
      ],
      explanation: 'Ang pagsingit-singit ay naglalagay sa iyo kung saan hindi ka inaasahan. Maraming aksidente ng motorsiklo ang nangyayari kapag biglang lumipat ng linya ang kotse o may bumukas na pinto.',
    ),
    'mc_018': LocalizedQuestionContent(
      question: 'Karaniwan bang pinapayagan ang tricycle sa national highway?',
      options: [
        'Oo, anumang oras',
        'Hindi, karaniwang bawal sila sa national highway na dinaraanan ng mabibilis na sasakyan',
        'Oo, pero sa gabi lamang',
        'Oo, kung walang pasahero',
      ],
      explanation: 'Karaniwang bawal ang tricycle sa national highway na dinaraanan ng mabibilis na sasakyan. Maaari lamang silang tumawid o dumaan sa maikling bahagi kung pinahintulutan ng lokal na pamahalaan at walang ibang ruta.',
    ),
    'mc_019': LocalizedQuestionContent(
      question: 'Kapag umuulan habang nagmamaneho ng motorsiklo, ano ang dapat gawin?',
      options: [
        'Bumilis para makauwi agad',
        'Bumagal, lumayo sa sinusundan, at pumreno nang mas maaga at mas marahan',
        'Gamitin lamang ang preno sa harap',
        'Dumaan sa pinturang linya para mas makapit',
      ],
      explanation: 'Nababawasan ang kapit ng gulong kapag basa ang kalsada. Bumagal, lumayo, at pumreno nang marahan at maaga.',
    ),
    'mc_020': LocalizedQuestionContent(
      question: 'Ano ang dapat gawin kapag dumulas ang gulong sa likod habang pumepreno?',
      options: [
        'Bitawan agad ang preno sa likod at itumba ang motor',
        'Panatilihing nakadiin ang preno sa likod at idiretso ang manibela hanggang huminto, kung tuwid pa ang motor',
        'Pumreno nang malakas at paulit-ulit sa harap',
        'Ipihit nang matalas ang manibela',
      ],
      explanation: 'Kapag na-lock ang gulong sa likod habang tuwid, kadalasang mas ligtas na panatilihin ito at idiretso kaysa biglang bitawan, na maaaring magpatalsik sa rider. Pinakamainam ang maayos na pagpreno para hindi ito ma-lock.',
    ),
    'mc_021': LocalizedQuestionContent(
      question: 'Aling karga ang hindi ligtas isakay sa motorsiklo?',
      options: [
        'Maliit na backpack',
        'Mahaba o malapad na bagay na lumalampas o humahadlang sa kontrol at paningin mo',
        'Maayos na nakakabit na top box',
        'Maliit na bag na nakatali nang maayos',
      ],
      explanation: 'Mapanganib at maaaring mapagmulta ang kargang lumalampas sa motorsiklo, humaharang sa paningin, o pumipigil sa mahigpit na hawak sa manibela.',
    ),
    'mc_022': LocalizedQuestionContent(
      question: 'Bakit dapat nakabukas ang headlight ng motorsiklo kahit araw?',
      options: [
        'Para lamang ito sa malalaking motor',
        'Mas madaling makita ng ibang motorista ang motorsiklo',
        'Mas mabilis nitong nache-charge ang baterya',
        'Palamuti lamang ito',
      ],
      explanation: 'Nakakatulong ang nakabukas na headlight para mas maagang mapansin ng mga drayber ang maliit na motorsiklo, kaya mas kaunti ang tsansang maharangan ka sa interseksyon.',
    ),
    'mc_023': LocalizedQuestionContent(
      question: 'Aling sitwasyon ang pinakamadalas na sanhi ng banggaan ng motorsiklo at kotse sa interseksyon?',
      options: [
        'Kotseng kumakaliwa sa harap ng paparating na motorsiklo',
        'Motorsiklong naubusan ng gasolina',
        'Kotseng nakaparada nang tama sa gilid',
        'Motorsiklong gumagamit ng signal light',
      ],
      explanation: 'Madalas maling tantyahin ng kumakaliwang drayber ang bilis ng paparating na motorsiklo o hindi ito makita. Bumagal at maging handang huminto kapag may kotseng naghihintay kumaliwa sa harap mo.',
    ),
    'mc_024': LocalizedQuestionContent(
      question: 'Kailan dapat palitan ang helmet ng motorsiklo?',
      options: [
        'Hindi na kailangan, panghabambuhay ang helmet',
        'Pagkatapos ng aksidente o malakas na tama, o kapag sira o luma na',
        'Kapag kumupas lamang ang kulay',
        'Kapag gasgas lamang ang visor',
      ],
      explanation: 'Ang helmet na tinamaan nang malakas ay maaaring sira sa loob kahit mukhang maayos. Palitan ito pagkatapos ng anumang aksidente o tama, at kapag luma na ang shell o padding.',
    ),
    'mc_025': LocalizedQuestionContent(
      question: 'Paano dapat isuot ang chin strap ng helmet?',
      options: [
        'Nakabukas para komportable',
        'Nakakabit nang mahigpit sa ilalim ng baba para hindi matanggal sa aksidente',
        'Nakasabit sa manibela',
        'Nakakabit nang maluwag sa leeg',
      ],
      explanation: 'Ang helmet na hindi nakakabit ay maaaring tumilapon sa aksidente at hindi makapagprotekta. Laging ikabit nang mahigpit ang strap.',
    ),
    'mc_026': LocalizedQuestionContent(
      question: 'Paano ang tamang pagtawid sa riles ng tren gamit ang motorsiklo?',
      options: [
        'Nang pahilis habang pumepreno',
        'Halos patayo (90 digri) hangga\'t ligtas, tuwid ang motor at pantay ang bilis',
        'Kahanay ng riles',
        'Nakatayo sa pegs at mabilis na humaharurot',
      ],
      explanation: 'Kapag pahilis ang pagtawid sa riles, maaaring maipit ang gulong sa harap. Tumawid nang halos tuwid hangga\'t ligtas at panatilihing tuwid ang motor.',
    ),
    'mc_027': LocalizedQuestionContent(
      question: 'Saklaw ba ng Anti-Distracted Driving Act (RA 10913) ang mga rider ng motorsiklo?',
      options: [
        'Hindi, para lamang sa mga drayber ng kotse',
        'Oo, bawal gumamit ng hawak na cellphone o gadget habang nagmamaneho',
        'Sa expressway lamang',
        'Kapag may angkas lamang',
      ],
      explanation: 'Saklaw ng RA 10913 ang lahat ng sasakyang de-motor, kasama ang motorsiklo. Bawal gumamit ng hawak na cellphone habang nagmamaneho.',
    ),
    'mc_028': LocalizedQuestionContent(
      question: 'Kapag nakahinto sa likod ng kotse sa red light, saan dapat pumwesto ang motorsiklo?',
      options: [
        'Nakasingit sa pagitan ng mga kotse sa harap',
        'Bahagyang nakagilid sa linya, naka-first gear, handang umiwas kung may mabilis na paparating sa likod',
        'Sa tawiran ng tao',
        'Naka-neutral habang nakatingin sa cellphone',
      ],
      explanation: 'Ang pagiging naka-gear at bahagyang nakagilid ay nagbibigay ng daan para makaiwas kung hindi makahinto ang sasakyan sa likod.',
    ),
    'mc_029': LocalizedQuestionContent(
      question: 'Sa ilalim ng mga patakaran ng RA 10586, gaano karaming alkohol sa dugo (BAC) ang pinapayagan sa rider ng motorsiklo?',
      options: [
        '0.05%',
        '0.08%',
        '0.10%',
        'Zero (0.00%), anumang alkohol ay paglabag',
      ],
      explanation: 'Itinakda ng IRR ng RA 10586 ang zero BAC para sa mga drayber ng motorsiklo, truck, bus at pampublikong sasakyan. Ang ibang drayber ay hanggang 0.05% lamang.',
    ),
    'mc_030': LocalizedQuestionContent(
      question: 'Saan dapat tumingin habang lumiliko sa kurbada gamit ang motorsiklo?',
      options: [
        'Sa gulong sa harap',
        'Sa dulo ng liko, sa direksyong gusto mong puntahan',
        'Sa gilid ng kalsada o kanal',
        'Sa speedometer',
      ],
      explanation: 'Kadalasang pumupunta ang motorsiklo kung saan ka nakatingin. Ang pagtingin sa dulo ng kurbada ay tumutulong para maging maayos ang iyong pagliko.',
    ),
    'lic_001': LocalizedQuestionContent(
      question: 'Ano ang pinakamababang edad para mag-apply ng Student Permit?',
      options: [
        '15 taong gulang',
        '16 taong gulang, may pahintulot ng magulang kung menor de edad',
        '18 taong gulang',
        '21 taong gulang',
      ],
      explanation: 'Dapat hindi bababa sa 16 taong gulang ang nag-a-apply ng Student Permit. Kailangan ng pahintulot ng magulang o guardian kung menor de edad.',
    ),
    'lic_002': LocalizedQuestionContent(
      question: 'Ano ang pinakamababang edad para sa Non-Professional Driver\'s License?',
      options: [
        '16 taong gulang',
        '17 taong gulang',
        '18 taong gulang',
        '20 taong gulang',
      ],
      explanation: 'Dapat hindi bababa sa 17 taong gulang ang nag-a-apply ng Non-Professional Driver\'s License.',
    ),
    'lic_003': LocalizedQuestionContent(
      question: 'Ano ang pinakamababang edad para sa Professional Driver\'s License?',
      options: [
        '17 taong gulang',
        '18 taong gulang',
        '21 taong gulang',
        '25 taong gulang',
      ],
      explanation: 'Dapat hindi bababa sa 18 taong gulang ang nag-a-apply ng Professional Driver\'s License.',
    ),
    'lic_004': LocalizedQuestionContent(
      question: 'Ilang oras ng Theoretical Driving Course (TDC) ang kailangang tapusin bago makakuha ng Student Permit?',
      options: [
        '4 na oras',
        '8 oras',
        '15 oras',
        '40 oras',
      ],
      explanation: 'Kailangan ang 15-oras na Theoretical Driving Course mula sa LTO-accredited driving school o sa LTO bago mabigyan ng Student Permit.',
    ),
    'lic_005': LocalizedQuestionContent(
      question: 'Anong kurso ang kailangang tapusin bago mag-apply ng Non-Professional o Professional na lisensya?',
      options: [
        'First aid seminar lamang',
        'Practical Driving Course (PDC) na hindi bababa sa 8 oras para sa uri ng sasakyan',
        'Isang 2-oras na online video',
        'Walang kailangang kurso',
      ],
      explanation: 'Kailangan ang Practical Driving Course na hindi bababa sa 8 oras para sa uri ng sasakyang imamaneho bago mag-apply ng lisensya.',
    ),
    'lic_006': LocalizedQuestionContent(
      question: 'Kapag nagmamaneho gamit ang Student Permit, sino ang dapat mong kasama?',
      options: [
        'Wala, basta maingat ka',
        'Isang lisensyadong drayber na pinapayagang magmaneho ng parehong uri ng sasakyan',
        'Kahit sinong adultong pasahero',
        'Isang traffic enforcer',
      ],
      explanation: 'Maaari lamang magmaneho ang may Student Permit kung may kasamang lisensyadong drayber na pinapayagang magmaneho ng ganoong uri ng sasakyan.',
    ),
    'lic_007': LocalizedQuestionContent(
      question: 'Aling sasakyan ang HINDI maaaring imaneho ng may Student Permit?',
      options: [
        'Pribadong kotse na may lisensyadong kasama',
        'Pampublikong sasakyan na may pasaherong nagbabayad',
        'Motorsiklo na may lisensyadong kasama sa tamang uri ng sasakyan',
        'Sasakyan sa kurso ng driving school',
      ],
      explanation: 'Hindi maaaring magmaneho ang may Student Permit ng pampublikong sasakyan o sasakyang may pasaherong nagbabayad.',
    ),
    'lic_008': LocalizedQuestionContent(
      question: 'Sa mga DL code ng LTO, ano ang saklaw ng DL Code A?',
      options: [
        'Bus',
        'Motorsiklo at iba pang sasakyang dalawa o tatlo ang gulong',
        'Truck na higit 3,500 kg',
        'Articulated trailer',
      ],
      explanation: 'Saklaw ng DL Code A ang motorsiklo at iba pang magagaan na sasakyang dalawa o tatlo ang gulong (L-category).',
    ),
    'lic_009': LocalizedQuestionContent(
      question: 'Aling DL Code ang saklaw ang karaniwang kotse at magagaan na sasakyan hanggang 5,000 kg na may 8 o mas kaunting upuan ng pasahero?',
      options: [
        'A',
        'B',
        'C',
        'D',
      ],
      explanation: 'Saklaw ng DL Code B ang magagaan na sasakyang pampasahero hanggang 5,000 kg na may hanggang 8 upuan, tulad ng kotse, SUV at pickup.',
    ),
    'lic_010': LocalizedQuestionContent(
      question: 'Aling mga DL Code ang maaaring makuha ng may Non-Professional na lisensya?',
      options: [
        'A, A1, B, B1, at B2 lamang',
        'C at D lamang',
        'Lahat ng code kasama ang CE',
        'Code D lamang',
      ],
      explanation: 'Ang Non-Professional na lisensya ay maaari lamang magkaroon ng code A, A1, B, B1 at B2. Ang mas mabibigat na sasakyan tulad ng C, D, BE at CE ay nangangailangan ng Professional na lisensya.',
    ),
    'lic_011': LocalizedQuestionContent(
      question: 'Aling DL Code ang kailangan para magmaneho ng bus (higit 5,000 kg at higit 8 upuan ng pasahero)?',
      options: [
        'A',
        'B',
        'C',
        'D',
      ],
      explanation: 'Saklaw ng DL Code D ang malalaking sasakyang pampasahero na higit 5,000 kg at higit 8 upuan, tulad ng bus. Kailangan nito ng Professional na lisensya.',
    ),
    'lic_012': LocalizedQuestionContent(
      question: 'Ano ang kailangang tapusin bago ka makapag-renew ng lisensya?',
      options: [
        'Bagong practical driving test tuwing renewal',
        'Ang Comprehensive Driver\'s Education (CDE) at ang online validation exam nito',
        'Seminar sa pag-aayos ng kotse',
        'Wala, awtomatiko ang renewal',
      ],
      explanation: 'Para mag-renew ng lisensya, kailangang tapusin ang Comprehensive Driver\'s Education (CDE) ng LTO at pumasa sa validation exam nito, kadalasang sa LTMS online portal.',
    ),
    'lic_013': LocalizedQuestionContent(
      question: 'Sa CDE online validation exam para sa renewal ng lisensya, ilang tamang sagot sa 25 ang kailangan para pumasa?',
      options: [
        '13',
        '15',
        '20',
        '25',
      ],
      explanation: 'May 25 tanong ang CDE validation exam at ang passing score ay 80%, o hindi bababa sa 20 tamang sagot.',
    ),
    'lic_014': LocalizedQuestionContent(
      question: 'Ilang tanong ang nasa written exam ng LTO para sa Non-Professional na lisensya, at ano ang passing score?',
      options: [
        '20 tanong, pasado 15',
        '40 tanong, pasado 30',
        '60 tanong, pasado 45',
        '100 tanong, pasado 75',
      ],
      explanation: 'May 40 tanong ang written exam para sa Non-Professional. Kailangan ng hindi bababa sa 30 tamang sagot (75%) para pumasa.',
    ),
    'lic_015': LocalizedQuestionContent(
      question: 'Ilang tanong ang nasa written exam ng LTO para sa Professional na lisensya, at ano ang passing score?',
      options: [
        '40 tanong, pasado 30',
        '50 tanong, pasado 40',
        '60 tanong, pasado 45',
        '80 tanong, pasado 60',
      ],
      explanation: 'May 60 tanong ang written exam para sa Professional. Kailangan ng hindi bababa sa 45 tamang sagot (75%) para pumasa.',
    ),
    'lic_016': LocalizedQuestionContent(
      question: 'Magkano ang multa sa pagmamaneho nang walang valid na lisensya?',
      options: [
        'P500',
        'P1,000',
        'P3,000',
        'P20,000',
      ],
      explanation: 'P3,000 ang multa sa pagmamaneho nang walang valid na lisensya ayon sa talaan ng multa ng LTO.',
    ),
    'lic_017': LocalizedQuestionContent(
      question: 'Magkano ang multa kapag hindi mo dala ang lisensya o ang OR/CR ng sasakyan habang nagmamaneho?',
      options: [
        'Walang multa, babala lamang',
        'P1,000',
        'P5,000',
        'P10,000',
      ],
      explanation: 'P1,000 ang multa sa hindi pagdadala ng lisensya, Certificate of Registration o Official Receipt habang nagmamaneho.',
    ),
    'lic_018': LocalizedQuestionContent(
      question: 'Magkano ang multa sa UNANG paglabag sa Anti-Distracted Driving Act (RA 10913)?',
      options: [
        'P1,000',
        'P5,000',
        'P10,000',
        'P20,000',
      ],
      explanation: 'Ayon sa RA 10913, P5,000 sa unang paglabag, P10,000 sa ikalawa, P15,000 at 3 buwang suspensyon ng lisensya sa ikatlo, at P20,000 at pagbawi ng lisensya sa ikaapat.',
    ),
    'lic_019': LocalizedQuestionContent(
      question: 'Magkano ang multa sa unang paglabag sa hindi pagsusuot ng seat belt ayon sa RA 8750?',
      options: [
        'P500',
        'P1,000',
        'P3,000',
        'P5,000',
      ],
      explanation: 'Ayon sa RA 8750, P1,000 sa unang paglabag, P2,000 sa ikalawa, at P5,000 at isang linggong suspensyon ng lisensya sa ikatlo at mga susunod.',
    ),
    'lic_020': LocalizedQuestionContent(
      question: 'Sa ilalim ng RA 10586, ano ang parusa sa pagmamaneho nang lasing na HINDI nagdulot ng pinsala o pagkamatay?',
      options: [
        'Babala lamang',
        'Tatlong buwang pagkakakulong at multang P20,000 hanggang P80,000',
        'Multang P1,000',
        'Community service lamang',
      ],
      explanation: 'Ang pagmamaneho nang lasing na walang nasaktan ay may parusang tatlong buwang pagkakakulong at multang P20,000 hanggang P80,000. Mas mabigat ang parusa kung may nasaktan o namatay.',
    ),
    'lic_021': LocalizedQuestionContent(
      question: 'Sa ilalim ng RA 10586, ano ang mangyayari sa PROFESSIONAL na lisensya kapag nahatulan ang drayber sa pagmamaneho nang lasing?',
      options: [
        'Walang mangyayari sa lisensya',
        'Masususpinde ng isang linggo',
        'Kukumpiskahin at habambuhay na babawiin',
        'Gagawing Student Permit',
      ],
      explanation: 'Ang lisensya ng nahatulang professional na drayber ay kukumpiskahin at habambuhay na babawiin. Ang non-professional na lisensya ay kukumpiskahin at masususpinde ng 12 buwan sa unang paglabag.',
    ),
    'lic_022': LocalizedQuestionContent(
      question: 'Para sa drayber ng pribadong kotse (hindi PUV, truck, bus o motorsiklo), ano ang limitasyon ng BAC ayon sa RA 10586?',
      options: [
        '0.00%',
        '0.05%',
        '0.08%',
        '0.10%',
      ],
      explanation: 'Ang limitasyon ng BAC ay 0.05% para sa drayber ng pribadong sasakyang apat ang gulong. Zero ang limitasyon para sa drayber ng truck, bus, motorsiklo at pampublikong sasakyan.',
    ),
    'lic_023': LocalizedQuestionContent(
      question: 'Magkano ang multa sa unang paglabag sa Child Safety in Motor Vehicles Act (RA 11229)?',
      options: [
        'P500',
        'P1,000',
        'P5,000',
        'P10,000',
      ],
      explanation: 'Ayon sa RA 11229, P1,000 sa unang paglabag, P2,000 sa ikalawa, at P5,000 at isang taong suspensyon ng lisensya sa ikatlo.',
    ),
    'lic_024': LocalizedQuestionContent(
      question: 'Sa taunang renewal ng rehistro, aling digit ng plaka ang nagtatakda ng buwan ng renewal?',
      options: [
        'Ang unang digit',
        'Ang huling digit',
        'Ang gitnang digit',
        'Wala, laging Enero ang renewal',
      ],
      explanation: 'Ang huling digit ng plaka ang nagtatakda ng buwan: 1 ay Enero, 2 ay Pebrero, at hanggang 0 para sa Oktubre. Ang ikalawa sa huling digit ang nagtatakda ng linggo.',
    ),
    'lic_025': LocalizedQuestionContent(
      question: 'Gaano katagal valid ang unang rehistro ng bagong biling pribadong sasakyan?',
      options: [
        '1 taon',
        '2 taon',
        '3 taon',
        '5 taon',
      ],
      explanation: 'Tatlong taon ang bisa ng unang rehistro ng bagong pribadong sasakyan. Pagkatapos nito, taun-taon na ang renewal.',
    ),
    'lic_026': LocalizedQuestionContent(
      question: 'Anong pagsusuri ang dapat maipasa ng sasakyan bago ma-renew ang rehistro nito?',
      options: [
        'Speed test',
        'Emission test',
        'Pagsusuri sa kalidad ng pintura',
        'Pagsusuri sa lakas ng busina',
      ],
      explanation: 'Sa ilalim ng Clean Air Act, dapat pumasa sa emission test ang sasakyan bago i-renew ng LTO ang rehistro nito.',
    ),
    'lic_027': LocalizedQuestionContent(
      question: 'Maaari mo bang ipahiram ang iyong lisensya sa ibang tao?',
      options: [
        'Oo, sa kapamilya',
        'Oo, kung marunong siyang magmaneho',
        'Hindi, ang lisensya ay magagamit lamang ng taong pinagbigyan nito',
        'Oo, sa emergency',
      ],
      explanation: 'Personal at hindi maililipat ang lisensya. Paglabag ang pagpapahiram nito o paggamit ng lisensya ng iba.',
    ),
    'lic_028': LocalizedQuestionContent(
      question: 'Ano ang dapat gawin kung nawala ang iyong lisensya?',
      options: [
        'Magpatuloy magmaneho at hintaying lumitaw ito',
        'Gumawa ng affidavit of loss at mag-apply ng duplicate na lisensya sa LTO',
        'Manghiram ng lisensya ng kaibigan',
        'Gumamit ng photocopy habambuhay',
      ],
      explanation: 'Iulat ang pagkawala sa pamamagitan ng affidavit of loss at mag-apply ng duplicate na lisensya. Paglabag ang pagmamaneho nang walang valid na lisensya.',
    ),
    'lic_029': LocalizedQuestionContent(
      question: 'Magkano ang multa sa ilegal na pagparada ayon sa talaan ng multa ng LTO?',
      options: [
        'P200',
        'P1,000',
        'P5,000',
        'Walang multa, tow lamang',
      ],
      explanation: 'P1,000 ang multa sa ilegal na pagparada ayon sa LTO. Maaari ring mag-tow o magpataw ng sariling multa ang lokal na pamahalaan.',
    ),
    'lic_030': LocalizedQuestionContent(
      question: 'Sa ilalim ng RA 10930, ano ang karaniwang bisa ng lisensya para sa mga hindi kwalipikado sa 10-taong lisensya?',
      options: [
        '1 taon',
        '3 taon',
        '5 taon',
        '7 taon',
      ],
      explanation: 'Karaniwang 5 taon ang bisa ng lisensya. Ang mga drayber na walang paglabag sa nakaraang panahon ng lisensya ay maaaring makakuha ng lisensyang may bisang 10 taon.',
    ),
    'pro_001': LocalizedQuestionContent(
      question: 'Sa ilalim ng RA 10916, aling mga sasakyan ang dapat may speed limiter?',
      options: [
        'Lahat ng pribadong kotse',
        'Mga pampublikong sasakyan at ilang komersyal na sasakyan tulad ng bus at truck',
        'Motorsiklo lamang',
        'Sasakyan ng gobyerno lamang',
      ],
      explanation: 'Inaatas ng RA 10916 ang speed limiter sa mga pampublikong sasakyan at saklaw na komersyal na sasakyan tulad ng bus, truck at tanker.',
    ),
    'pro_002': LocalizedQuestionContent(
      question: 'Saan dapat magsakay at magbaba ng pasahero ang pampublikong sasakyan (PUV)?',
      options: [
        'Kahit saan may pumara',
        'Sa itinalagang loading at unloading zone lamang',
        'Sa gitna ng interseksyon',
        'Sa fast lane',
      ],
      explanation: 'Dapat magsakay at magbaba ng pasahero ang PUV sa itinalagang loading at unloading zone lamang para hindi makaabala sa trapiko at hindi malagay sa panganib ang pasahero.',
    ),
    'pro_003': LocalizedQuestionContent(
      question: 'Ano ang "arbitrary refusal to convey passengers" ng drayber ng PUV?',
      options: [
        'Pagtanggi sa lasing at marahas na pasahero',
        'Pagtanggi sa pasahero nang walang makatwirang dahilan, halimbawa dahil malayo o matrapik',
        'Pagtanggi kapag puno na ang sasakyan',
        'Pagtanggi sa pasaherong labas sa ruta',
      ],
      explanation: 'Paglabag na may multa at suspensyon ang pagtanggi sa pasahero nang walang makatwirang dahilan. Pinapayagan ang pagtanggi sa makatwirang kaso, tulad ng kapag puno na o labas sa ruta ng prangkisa.',
    ),
    'pro_004': LocalizedQuestionContent(
      question: 'Ano ang "colorum" na sasakyan?',
      options: [
        'Sasakyang matingkad ang kulay',
        'Sasakyang nagsasakay ng pasahero o kargamento nang may bayad nang walang valid na prangkisa',
        'Sasakyang may tinted na bintana',
        'Sasakyan ng gobyerno',
      ],
      explanation: 'Ang colorum ay sasakyang nag-o-operate bilang pampublikong transportasyon nang walang prangkisa mula sa LTFRB. Mabigat ang multa at maaaring i-impound ang sasakyan.',
    ),
    'pro_005': LocalizedQuestionContent(
      question: 'Pinapayagan bang manigarilyo ang drayber habang nagmamaneho ng pampublikong sasakyang may pasahero?',
      options: [
        'Oo, kung bukas ang bintana',
        'Hindi, bawal manigarilyo sa loob ng pampublikong sasakyan',
        'Oo, kung pumayag ang mga pasahero',
        'Oo, sa gabi lamang',
      ],
      explanation: 'Bawal manigarilyo sa loob ng pampublikong sasakyan. Nakakaabala rin ito sa drayber at nalalanghap ng pasahero ang usok.',
    ),
    'pro_006': LocalizedQuestionContent(
      question: 'Napakaantok ng isang professional na drayber sa gitna ng mahabang biyahe. Ano ang tamang gawin?',
      options: [
        'Uminom ng kape at magmaneho pa ng ilang oras',
        'Huminto sa ligtas na lugar at magpahinga o matulog bago magpatuloy',
        'Buksan ang bintana at bumilis para mas maagang makarating',
        'Pakiusapan ang pasahero na magsalita nang malakas',
      ],
      explanation: 'Pahinga lamang ang lunas sa pagod. Ang kape o sariwang hangin ay pansamantala lamang. Tumabi nang ligtas at magpahinga.',
    ),
    'pro_007': LocalizedQuestionContent(
      question: 'Ano ang "truck ban"?',
      options: [
        'Permanenteng pagbabawal sa lahat ng truck sa buong bansa',
        'Mga oras at kalsada kung saan bawal dumaan ang malalaking truck, itinakda ng MMDA o lokal na pamahalaan',
        'Pagbabawal sa pagbili ng bagong truck',
        'Patakarang para lamang sa motorsiklo',
      ],
      explanation: 'Nililimitahan ng truck ban kung kailan at saan maaaring dumaan ang malalaking truck, kadalasang sa rush hour sa mataong kalsada. Dapat alam ng professional na drayber ang iskedyul sa kanilang ruta.',
    ),
    'pro_008': LocalizedQuestionContent(
      question: 'Bakit mapanganib at bawal ang pagsasakay ng sobrang pasahero sa PUV?',
      options: [
        'Pinapabagal lamang nito ang biyahe',
        'Binabawasan nito ang kakayahang pumreno at kontrolin ang sasakyan at nalalagay sa panganib ang pasahero',
        'Pinapayagan ito sa rush hour',
        'Sa gasolina lamang ito may epekto',
      ],
      explanation: 'Mas matagal huminto at mas mahirap kontrolin ang sobrang kargang sasakyan. Hindi dapat lumampas ang PUV sa awtorisadong bilang ng upuan.',
    ),
    'pro_009': LocalizedQuestionContent(
      question: 'Bakit kailangan ng malalaking truck at bus ng dagdag na espasyo kapag kumakanan sa interseksyon?',
      options: [
        'Hindi nila kailangan ng dagdag na espasyo',
        'Ang gulong sa likod ay dumaraan sa loob ng daan ng gulong sa harap, kaya lumalapad ang kanilang liko',
        'Para ipakita ang kanilang laki',
        'Dahil hindi sila makagamit ng signal light',
      ],
      explanation: 'Ang mahahabang sasakyan ay "nag-o-off-track": pumapasok sa loob ng kurba ang gulong sa likod. Lumalapad ang liko ng drayber para hindi tamaan ang gilid, poste o tao. Huwag sumingit sa tabi ng lumilikong truck.',
    ),
    'pro_010': LocalizedQuestionContent(
      question: 'Kapag bumababa sa mahaba at matarik na burol gamit ang mabigat na sasakyan, paano kontrolin ang bilis?',
      options: [
        'Mag-neutral para makatipid sa gasolina',
        'Gumamit ng mababang gear at engine braking, at marahang paggamit ng preno',
        'Idiin nang malakas ang preno hanggang sa ibaba',
        'Patayin ang makina',
      ],
      explanation: 'Ang mababang gear ay nagpapahintulot sa makina na pigilan ang sasakyan. Ang tuloy-tuloy na pagpreno ay nagpapainit sa preno at nagdudulot ng brake fade.',
    ),
    'ex_101': LocalizedQuestionContent(
      question: 'Ikaw ang unang dumating sa isang aksidente sa kalsada. Ano ang UNANG dapat gawin?',
      options: [
        'Ilipat agad ang lahat ng sugatan',
        'Gawing ligtas ang lugar: pumarada nang ligtas, buksan ang hazard lights, at bigyang-babala ang ibang sasakyan',
        'Kumuha ng litrato para sa social media',
        'Umalis dahil hindi mo ito problema',
      ],
      explanation: 'Pigilan muna ang karagdagang aksidente: pumarada nang ligtas, buksan ang hazard lights at maglagay ng early warning device. Saka tumawag sa 911 at tulungan ang sugatan.',
    ),
    'ex_102': LocalizedQuestionContent(
      question: 'Dapat mo bang ilipat ang sugatang biktima ng aksidente na nagrereklamo ng sakit sa leeg o likod?',
      options: [
        'Oo, laging ilipat sa gilid ng kalsada',
        'Hindi, maliban kung may agarang panganib tulad ng sunog; panatilihin siyang hindi gumagalaw at hintayin ang rescuer',
        'Oo, at painumin ng tubig',
        'Oo, paupuin para makahinga',
      ],
      explanation: 'Ang paglipat sa taong maaaring may pinsala sa gulugod ay maaaring magdulot ng paralisis. Ilipat lamang kung may agarang panganib kung mananatili siya roon.',
    ),
    'ex_103': LocalizedQuestionContent(
      question: 'Ano ang dapat gawin kapag sinenyasan kang huminto ng traffic enforcer kahit berde ang ilaw?',
      options: [
        'Sundin ang ilaw, hindi ang enforcer',
        'Sundin ang senyas ng traffic enforcer',
        'Bumusina at dahan-dahang tumuloy',
        'Lumipat ng linya at lampasan ang enforcer',
      ],
      explanation: 'Mas nangingibabaw ang senyas ng awtorisadong traffic enforcer kaysa sa traffic light at mga road sign.',
    ),
    'ex_104': LocalizedQuestionContent(
      question: 'Sa mga kalsada sa Pilipinas, sa aling panig ng kalsada nagmamaneho ang mga sasakyan?',
      options: [
        'Kaliwa',
        'Kanan',
        'Kahit saan',
        'Sa gitna',
      ],
      explanation: 'Sa Pilipinas, sa kanang bahagi ng kalsada tumatakbo ang mga sasakyan. Karaniwang sa kaliwa nag-o-overtake.',
    ),
    'ex_105': LocalizedQuestionContent(
      question: 'Pinapayagan ba ang "counterflow" (pagpasok sa kabilang linya laban sa daloy ng trapiko para makaiwas sa traffic)?',
      options: [
        'Oo, kung walang sasakyan sa kabilang linya',
        'Hindi, ito ay mapanganib na paglabag sa trapiko',
        'Oo, para sa motorsiklo lamang',
        'Oo, sa rush hour',
      ],
      explanation: 'Ang counterflow ay naglalagay sa iyo nang harapan sa paparating na sasakyan. Mabigat na paglabag ito na may multa at maaaring suspensyon ng lisensya.',
    ),
    'ex_106': LocalizedQuestionContent(
      question: 'Biglang tumakbo ang isang bata para habulin ang bola malapit sa kalsada sa harap. Ano ang dapat mong asahan?',
      options: [
        'Na hihinto ang bata sa gilid',
        'Na maaaring tumakbo ang bata sa kalsada, kaya bumagal at maging handang huminto',
        'Na titingin muna ang bata sa magkabilang panig',
        'Wala, panatilihin ang bilis',
      ],
      explanation: 'Madalas sundan ng bata ang bola sa kalsada nang hindi tumitingin. Bumagal at ihanda ang paa sa preno.',
    ),
    'ex_107': LocalizedQuestionContent(
      question: 'Paano dapat iayos ang layo sa sinusundang sasakyan sa gabi o sa malakas na ulan?',
      options: [
        'Pareho lamang sa maaraw na araw',
        'Dagdagan ito, dahil mas mahina ang paningin at kapit ng gulong',
        'Bawasan para masundan ang tail light',
        'Walang epekto ang layo sa gabi',
      ],
      explanation: 'Sa gabi at sa ulan, mas huli mong nakikita ang panganib at mas mahaba ang kailangan para huminto. Doblehin ang karaniwang layo.',
    ),
    'ex_108': LocalizedQuestionContent(
      question: 'Kapag lumiliko sa interseksyon, ano ang dapat gawin kung may mga taong tumatawid sa kalsadang papasukin mo?',
      options: [
        'Bumusina para magmadali sila',
        'Magbigay-daan at hayaang matapos silang tumawid',
        'Iwasan sila sa paligid',
        'Lumiko agad bago sila makarating sa linya mo',
      ],
      explanation: 'May karapatan sa daan ang mga taong tumatawid sa interseksyon laban sa lumilikong sasakyan. Hintayin silang makatawid.',
    ),
    'ex_109': LocalizedQuestionContent(
      question: 'Alin ang pinakaligtas na paraan para harapin ang road rage ng ibang drayber?',
      options: [
        'Huminto at komprontahin ang drayber',
        'Manatiling kalmado, iwasang tumingin sa mata, huwag pumatol, at hayaan siyang lumampas',
        'Biglang pumreno para turuan siya ng leksyon',
        'Sundan siya para makuha ang plaka',
      ],
      explanation: 'Ang pagpatol sa galit na drayber ay maaaring magpalala ng sitwasyon. Manatiling kalmado, bigyan siya ng espasyo, at iulat sa awtoridad kung kailangan.',
    ),
    'ex_110': LocalizedQuestionContent(
      question: 'Kailan tama ang paggamit ng busina?',
      options: [
        'Para batiin ang kaibigan',
        'Para bigyang-babala ang iba sa panganib kapag kailangan para sa kaligtasan',
        'Para madaliin ang nasa harap kapag nag-green',
        'Sa hospital at school zone para bigyang-babala ang naglalakad',
      ],
      explanation: 'Ang busina ay gamit pangbabala para sa kaligtasan. Hindi tama at kadalasang bawal ang hindi kinakailangang pagbusina, lalo na malapit sa ospital at paaralan.',
    ),
    'ex_111': LocalizedQuestionContent(
      question: 'Alin ang pinakaangkop na paglalarawan sa "reckless driving"?',
      options: [
        'Mabagal na pagmamaneho sa kanang linya',
        'Pagmamaneho nang walang makatwirang pag-iingat na naglalagay sa panganib sa tao o ari-arian, tulad ng pag-overspeed, pag-ekis-ekis o karera',
        'Pagmamaneho habang bukas ang radyo',
        'Pagmamaneho ng sasakyang may tinted na bintana',
      ],
      explanation: 'Ang reckless driving ay pabaya o walang pakundangang pagmamaneho sa kaligtasan ng iba. May multa at maaaring masuspinde o mabawi ang lisensya sa paulit-ulit na paglabag.',
    ),
    'ex_112': LocalizedQuestionContent(
      question: 'Bago buksan ang pinto ng kotse sa panig ng trapiko, ano ang dapat mong tingnan?',
      options: [
        'Wala, hihinto naman ang mga sasakyan',
        'Ang salamin at lumingon para sa motorsiklo, bisikleta at kotse',
        'Ang kotse sa harap lamang',
        'Ang lakas ng radyo lamang',
      ],
      explanation: 'Ang pagbukas ng pinto sa daraanan ng rider ay maaaring magdulot ng malubhang aksidente. Laging tumingin sa salamin at lumingon bago magbukas.',
    ),
    'ex_113': LocalizedQuestionContent(
      question: 'Ang pulang warning light sa dashboard ay karaniwang nangangahulugang:',
      options: [
        'Impormasyon lamang, walang kailangang gawin',
        'Malubhang problema: huminto nang ligtas sa lalong madaling panahon at suriin',
        'Bukas ang radyo',
        'Malinis ang sasakyan',
      ],
      explanation: 'Ang pulang warning light ay senyales ng malubhang problema tulad ng mababang oil pressure, overheating o problema sa preno. Huminto nang ligtas at suriin bago magpatuloy.',
    ),
    'ex_114': LocalizedQuestionContent(
      question: 'Mula anong oras dapat nakabukas ang headlight at tail light ng sasakyan?',
      options: [
        'Kapag umuulan lamang',
        'Mula paglubog hanggang pagsikat ng araw, at tuwing mahina ang paningin',
        'Sa expressway lamang',
        'Pagkalipas ng hatinggabi lamang',
      ],
      explanation: 'Dapat nakabukas ang headlight at tail light mula paglubog hanggang pagsikat ng araw at tuwing nababawasan ang paningin dahil sa ulan, hamog o dilim.',
    ),
    'ex_115': LocalizedQuestionContent(
      question: 'Aling babala sa gamot ang nangangahulugang HINDI ka dapat magmaneho pagkatapos uminom nito?',
      options: [
        '"Inumin kasabay ng pagkain"',
        '"Maaaring magdulot ng antok"',
        '"Itago sa malamig na lugar"',
        '"Para sa panlabas na gamit"',
      ],
      explanation: 'Ang mga gamot na nakakaantok ay maaaring magpabagal ng reaksyon na katulad ng alkohol. Huwag magmaneho pagkatapos inumin ang mga ito.',
    ),
    'tr_007': LocalizedQuestionContent(
      question: 'Sa ilalim ng RA 4136, ano ang pinakamataas na bilis para sa kotse at motorsiklo sa mga kalye ng lungsod at munisipyo na magaan ang trapiko?',
      options: [
        '45 km/h',
        '30 km/h',
        '50 km/h',
        '20 km/h',
      ],
      explanation: 'Ayon sa Seksyon 35 ng RA 4136, ang pinakamataas na bilis sa mga kalye ng lungsod at munisipyo na magaan ang trapiko at hindi through street ay 30 km/h.',
    ),
    'tr_008': LocalizedQuestionContent(
      question: 'Sa ilalim ng RA 4136, ano ang pinakamataas na bilis kapag dumaraan sa school zone, mataong kalye, o blind intersection?',
      options: [
        '30 km/h',
        '20 km/h',
        '15 km/h',
        '40 km/h',
      ],
      explanation: 'Itinakda ng Seksyon 35 ng RA 4136 ang pinakamataas na bilis na 20 km/h sa mataong kalye na papalapit sa blind corner, school zone, at katulad na mapanganib na lugar.',
    ),
    'tr_009': LocalizedQuestionContent(
      question: 'Anong mga dokumento ang dapat laging dala ng drayber kapag nagmamaneho sa pampublikong kalsada sa Pilipinas?',
      options: [
        'Valid na lisensya at OR/CR (Official Receipt/Certificate of Registration) ng sasakyan',
        'Birth certificate at barangay clearance',
        'Insurance ng sasakyan at pasaporte lamang',
        'Lisensya at voter\'s ID lamang',
      ],
      explanation: 'Sa ilalim ng RA 4136, dapat dala ng drayber ang valid na lisensya at ang OR/CR ng sasakyan at ipakita ito kapag hiningi ng awtoridad sa trapiko.',
    ),
    'tr_011': LocalizedQuestionContent(
      question: 'Ano ang kahihinatnan sa ilalim ng RA 10586 kung tumanggi ang drayber sa field sobriety o breathalyzer test matapos siyang patigilin dahil sa makatwirang hinala?',
      options: [
        'Bibigyan lamang ng maliit na parking ticket',
        'Agarang pagkumpiska at awtomatikong pagbawi ng lisensya, bukod pa sa kasong kriminal',
        'Dapat siyang pakawalan ng pulis nang walang parusa',
        'Pasalitang babala na hindi itinatala',
      ],
      explanation: 'Sa ilalim ng Seksyon 8 ng RA 10586, ang drayber na tumangging magpasuri ay kukumpiskahan at babawian ng lisensya, at maaari pang kasuhan.',
    ),
    'tr_012': LocalizedQuestionContent(
      question: 'Kapag may kasalubong na sasakyan sa gabi, sa loob ng anong layo dapat mong ibaba ang headlight mula high beam patungong low beam?',
      options: [
        '50 metro',
        '200 metro',
        '500 metro',
        '100 metro',
      ],
      explanation: 'Sa ilalim ng Seksyon 34(c) ng RA 4136, dapat ibaba sa low beam ang ilaw kapag ang kasalubong na sasakyan ay nasa loob ng 200 metro para hindi masilaw ang ibang drayber.',
    ),
    'tr_013': LocalizedQuestionContent(
      question: 'Sa ilalim ng RA 10913 (Anti-Distracted Driving Act), kailan pinapayagan ang paggamit ng hawak na cellphone habang nagmamaneho?',
      options: [
        'Habang nakahinto sa red light',
        'Kapag mas mabagal sa 20 km/h sa mabagal na trapiko',
        'Kapag tatawag lamang para sa emergency sa pulis, ospital, o bumbero',
        'Tuwing naka-speaker mode habang hawak ang cellphone',
      ],
      explanation: 'May tahasang eksepsiyon ang Seksyon 5 ng RA 10913 para sa pagtawag sa emergency medical service, pulis, bumbero, at katulad na awtoridad sa sitwasyong buhay-at-kamatayan.',
    ),
    'tr_014': LocalizedQuestionContent(
      question: 'Sa ilalim ng Number Coding Scheme (UVVRP) sa Metro Manila, anong araw bawal ang mga plakang nagtatapos sa 1 at 2?',
      options: [
        'Lunes',
        'Martes',
        'Miyerkules',
        'Biyernes',
      ],
      explanation: 'Sa karaniwang UVVRP: Lunes ang 1 at 2; Martes ang 3 at 4; Miyerkules ang 5 at 6; Huwebes ang 7 at 8; Biyernes ang 9 at 0.',
    ),
    'tr_015': LocalizedQuestionContent(
      question: 'Sa ilalim ng Number Coding Scheme (UVVRP), ang mga sasakyang may plakang nagtatapos sa 7 at 8 ay bawal tuwing:',
      options: [
        'Lunes',
        'Miyerkules',
        'Huwebes',
        'Biyernes',
      ],
      explanation: 'Sa iskedyul ng UVVRP, tuwing Huwebes bawal ang mga plakang nagtatapos sa 7 at 8.',
    ),
    'tr_016': LocalizedQuestionContent(
      question: 'Sa ilalim ng Number Coding Scheme (UVVRP), ang mga sasakyang may plakang nagtatapos sa 9 at 0 ay bawal tuwing:',
      options: [
        'Lunes',
        'Martes',
        'Huwebes',
        'Biyernes',
      ],
      explanation: 'Sa iskedyul ng UVVRP, tuwing Biyernes bawal ang mga plakang nagtatapos sa 9 at 0.',
    ),
    'tr_017': LocalizedQuestionContent(
      question: 'Ano ang ibig sabihin ng tuloy-tuloy na dilaw na ilaw kapag papalapit ka sa interseksyon?',
      options: [
        'Bumilis para maunahan ang pulang ilaw',
        'Malapit nang mag-pula ang ilaw; maghandang huminto kung ligtas',
        'Biglang huminto kahit nasa gitna ng interseksyon',
        'Ikaw ang may karapatan sa daan laban sa lumilikong sasakyan',
      ],
      explanation: 'Babala ang tuloy-tuloy na dilaw na ilaw na magpapula na ang signal. Dapat huminto nang ligtas bago pumasok sa interseksyon maliban kung masyado ka nang malapit para ligtas na huminto.',
    ),
    'tr_018': LocalizedQuestionContent(
      question: 'Sa ilalim ng Seksyon 55 ng RA 4136, ano ang tungkulin ng drayber agad pagkatapos ng aksidenteng may namatay o nasugatan?',
      options: [
        'Umuwi agad at mag-report kinabukasan',
        'Huminto agad, ipakita ang lisensya, magpakilala, at magbigay ng makatwirang tulong sa nasugatan',
        'Maghintay sa loob ng sasakyang naka-lock hanggang dumating ang taga-insurance',
        'Yugyugin nang malakas ang nasugatan para tingnan kung may malay',
      ],
      explanation: 'Inaatas ng Seksyon 55 ng RA 4136 na ang drayber na sangkot sa aksidenteng may nasugatan o namatay ay huminto agad, ipakita ang lisensya, magpakilala, at magbigay ng makatwirang tulong.',
    ),
    'tr_019': LocalizedQuestionContent(
      question: 'Sa ilalim ng RA 4136, ano ang eksepsiyon kung saan maaaring umalis ang drayber sa lugar ng aksidente nang hindi nananagot sa hit-and-run?',
      options: [
        'Kung huli na siya sa trabaho o mahalagang lakad',
        'Kung nasa agarang panganib siyang masaktan nang malubha o pagkaguluhan ng mga tao sa lugar',
        'Kung gasgas lamang ang tinamo ng ibang sasakyan',
        'Kung hatinggabi nangyari ang aksidente at walang saksi',
      ],
      explanation: 'Sa ilalim ng Seksyon 55 ng RA 4136, maaari lamang umalis ang drayber kung nasa agarang panganib siyang masaktan nang malubha ng sinumang tao dahil sa aksidente.',
    ),
    'tr_020': LocalizedQuestionContent(
      question: 'Sa ilalim ng batas trapiko sa Pilipinas, kailan pinapayagan ang pribadong motorista na magkabit at gumamit ng sirena, blinker, o emergency flasher (wang-wang)?',
      options: [
        'Tuwing rush hour na matrapik',
        'Kapag may sakay na mahalagang executive o bisita',
        'Hindi kailanman; mahigpit na ipinagbabawal ng batas ang hindi awtorisadong sirena at blinker sa pribadong sasakyan',
        'Sa national expressway lamang',
      ],
      explanation: 'Sa ilalim ng PD 96 at mga patakaran ng LTO/PNP, ang sirena, blinker, at emergency horn ay para lamang sa opisyal na emergency at law enforcement na sasakyan.',
    ),
    'tr_021': LocalizedQuestionContent(
      question: 'Ano ang patakaran sa bilang ng sakay ng motorsiklo ayon sa regulasyon sa Pilipinas?',
      options: [
        'Hanggang dalawang adultong pasahero bukod sa drayber',
        'Isang angkas lamang na nakaupo sa likod ng drayber, may sariling tapakan at helmet',
        'Tatlong pasahero basta ang isa ay batang nakaupo sa harap ng manibela',
        'Kahit ilan basta balanse sa upuan',
      ],
      explanation: 'Ang motorsiklo ay rehistrado para sa hanggang dalawang tao lamang: ang drayber at isang angkas na may tamang tapakan at proteksyon.',
    ),
    'tr_022': LocalizedQuestionContent(
      question: 'Ano ang kinakailangan tungkol sa plaka ng sasakyan ayon sa LTO?',
      options: [
        'Maaaring ilagay ang plaka sa loob ng likurang bintana kung mas maganda ang bumper nang wala ito',
        'Dapat mahigpit na nakakabit sa harap at likod, malinis, walang harang, at malinaw na nakikita sa lahat ng oras',
        'Maaaring lagyan ng tinted na plastic cover at sticker',
        'Sa harap lamang kailangan ng plaka ang pribadong kotse',
      ],
      explanation: 'Inaatas ng Seksyon 18 ng RA 4136 at mga kautusan ng LTO na ang plaka ay mahigpit na nakakabit, malinis, at walang harang tulad ng tinted cover o palamuti.',
    ),
    'tr_023': LocalizedQuestionContent(
      question: 'Ano ang ibig sabihin ng berdeng arrow na nakaturo pakaliwa kasabay ng pulang bilog na ilaw sa interseksyon?',
      options: [
        'Hindi ka puwedeng kumaliwa hanggang mag-berde ang pulang ilaw',
        'Maaari kang kumaliwa ayon sa arrow; ang mga diretsong sasakyan na nakaharap sa pulang ilaw ay dapat huminto',
        'Lahat ng sasakyan sa lahat ng linya ay maaaring tumuloy kahit saan',
        'Sira ang traffic light at dapat huminto ang lahat',
      ],
      explanation: 'Ang berdeng arrow ay nagbibigay ng protektadong pagkakataon para sa partikular na galaw. Maaaring tumuloy ang nasa turning lane ayon sa arrow habang nakahinto ang iba dahil sa pulang ilaw.',
    ),
    'tr_024': LocalizedQuestionContent(
      question: 'Kapag may kargang dala ang sasakyang pampasahero, ano ang patakaran sa paglalagay ng karga?',
      options: [
        'Maaaring takpan ng karga ang likurang salamin basta buo ang side mirror',
        'Dapat nakatali nang maayos, balanse, hindi humaharang sa paningin ng drayber, at hindi lumalampas sa pinapayagang sukat',
        'Maaaring lumampas ng 2 metro sa gilid ng kotse nang walang permit',
        'Dapat laging ilagay sa upuan ng drayber',
      ],
      explanation: 'Ipinagbabawal ng Seksyon 32 ng RA 4136 ang pagmamaneho ng sasakyang may kargang humaharang sa paningin ng drayber sa harap o gilid, o nakakasagabal sa kontrol ng sasakyan.',
    ),
    'tr_025': LocalizedQuestionContent(
      question: 'Ano ang parusa sa pagmamaneho gamit ang expired na lisensya sa Pilipinas?',
      options: [
        'Walang parusa kung wala pang 12 buwang expired',
        'Multa, demerit points sa rekord, at bawal magmaneho hanggang ma-renew nang tama',
        'Habambuhay na diskwalipikasyon sa pagmamaneho',
        'Community service lamang',
      ],
      explanation: 'Ayon sa talaan ng multa ng LTO (JAO 2014-01), ang pagmamaneho gamit ang expired na lisensya ay itinuturing na pagmamaneho nang walang lisensya na may multa, demerit points, at maaaring i-impound ang sasakyan.',
    ),
    'rs_004': LocalizedQuestionContent(
      question: 'Ano ang ibig sabihin ng dilaw na hugis-diyamanteng babala na may larawan ng kotse at paikot-ikot na bakas ng gulong?',
      options: [
        'Paliku-likong daan sa unahan',
        'Madulas ang daan kapag basa; bagalan ang takbo',
        'May drift track sa unahan',
        'Magaspang na daang graba sa unahan',
      ],
      explanation: 'Ang babalang ito ay nagsasabing maaaring madulas ang daan sa unahan, lalo na habang o pagkatapos ng ulan.',
    ),
    'rs_005': LocalizedQuestionContent(
      question: 'Ano ang ibig sabihin ng asul na bilog o parihabang karatula na may puting arrow na nakaturo pataas?',
      options: [
        'One-way lamang ayon sa direksyon ng arrow',
        'Matarik na paakyat sa unahan',
        'Dead end sa unahan',
        'Bawal pumasok ang lahat ng sasakyan',
      ],
      explanation: 'Ang mandatory sign na may puting arrow na nakaturo pasulong ay nagsasabing sa direksyong iyon lamang maaaring tumakbo ang trapiko (one-way).',
    ),
    'rs_006': LocalizedQuestionContent(
      question: 'Ano ang ibig sabihin ng pulang bilog na karatula na may puting pahalang na guhit sa gitna?',
      options: [
        'Dead end',
        'Bawal pumasok ang lahat ng sasakyan (No Entry)',
        'Sumisikip ang daan sa unahan',
        'Huminto para sa inspeksyon',
      ],
      explanation: 'Ang pulang bilog na may puting pahalang na guhit ay internasyonal na karatulang "NO ENTRY", ibig sabihin bawal pumasok ang lahat ng sasakyan sa daang iyon.',
    ),
    'rs_007': LocalizedQuestionContent(
      question: 'Ano ang ibig sabihin ng puting bilog na karatula na may pulang gilid at numerong "60"?',
      options: [
        'Pinakamababang inirerekomendang bilis ay 60 km/h',
        'Pinakamataas na legal na bilis ay 60 km/h',
        'Ruta ng highway bilang 60',
        '60 kilometro papunta sa susunod na bayan',
      ],
      explanation: 'Ang puting bilog na may pulang gilid at numero ay regulatory speed limit sign na nagtatakda ng pinakamataas na legal na bilis sa bahaging iyon ng daan.',
    ),
    'rs_008': LocalizedQuestionContent(
      question: 'Ano ang ibig sabihin ng dilaw na tatsulok o diyamanteng karatula na may tatlong arrow na paikot?',
      options: [
        'Paliku-likong daan sa unahan',
        'May rotonda sa unahan; maghandang magbigay-daan',
        'May recycling station sa malapit',
        'May detour sa unahan',
      ],
      explanation: 'Ang tatlong paikot na arrow ay nagsasabing may rotonda sa unahan kung saan dapat magbigay-daan sa mga sasakyang umiikot na sa loob.',
    ),
    'rs_009': LocalizedQuestionContent(
      question: 'Ano ang ibig sabihin ng dilaw na hugis-diyamanteng karatula na may taong naglalakad sa pagitan ng dalawang pahalang na guhit?',
      options: [
        'May tawiran ng tao sa unahan; bumagal at maghandang magbigay-daan',
        'Bawal ang naglalakad sa daang ito',
        'May jogging lane sa unahan',
        'Nagtatapos ang bangketa',
      ],
      explanation: 'Binabalaan ng karatulang ito ang mga motorista na may tawiran ng tao sa unahan, kaya dapat bumagal at magbigay-daan.',
    ),
    'rs_010': LocalizedQuestionContent(
      question: 'Ano ang ibig sabihin ng dilaw na hugis-diyamanteng karatula na may dalawang batang estudyanteng may dalang libro?',
      options: [
        'Palaruan na walang speed limit',
        'May paaralan sa unahan; magmaneho nang mabagal at mag-ingat sa mga batang tumatawid',
        'May bus stop sa unahan',
        'May aklatan sa malapit',
      ],
      explanation: 'Ang babala ng school zone ay nagsasabing may paaralan at mga batang tumatawid, kaya dapat bumagal sa 20 km/h o ayon sa nakapaskil.',
    ),
    'rs_011': LocalizedQuestionContent(
      question: 'Ano ang ibig sabihin ng bilog na karatulang asul ang background, pula ang gilid, at may isang pahilis na pulang guhit?',
      options: [
        'Bawal huminto',
        'Bawal pumarada (No Parking)',
        'Pinapayagan ang pagparada',
        'May pahingahan sa unahan',
      ],
      explanation: 'Ang asul na bilog na may pulang gilid at isang pahilis na guhit ay "No Parking". Maaaring pansamantalang huminto para magsakay o magbaba ng pasahero pero bawal pumarada.',
    ),
    'rs_012': LocalizedQuestionContent(
      question: 'Ano ang ibig sabihin ng bilog na karatulang asul ang background, pula ang gilid, at may pulang ekis (X)?',
      options: [
        'First aid station',
        'Bawal huminto at tumigil anumang oras (No Stopping)',
        'Tawiran ng tren sa unahan',
        'Interseksyon sa unahan',
      ],
      explanation: 'Ang asul na bilog na may pulang gilid at ekis ay "No Stopping", ibig sabihin bawal huminto kahit sandali sa anumang dahilan.',
    ),
    'rs_013': LocalizedQuestionContent(
      question: 'Ano ang ibig sabihin ng dilaw na babala na may truck na pababa sa dalisdis na may nakasulat na "10%"?',
      options: [
        '10 km/h ang speed limit ng truck',
        'Matarik na pababa sa unahan; gumamit ng mababang gear',
        'Hanggang 10 tonelada lamang ang bigat',
        '10% bawas sa toll',
      ],
      explanation: 'Binabalaan ng karatulang ito ang mga drayber na may matarik na pababa sa unahan kung saan inirerekomenda ang paglipat sa mababang gear para sa engine braking.',
    ),
    'rs_014': LocalizedQuestionContent(
      question: 'Ano ang ibig sabihin ng kulay-orange na hugis-diyamanteng karatula na may taong may hawak na pala?',
      options: [
        'Lugar ng archaeological dig',
        'May ginagawang kalsada o construction crew sa unahan; bumagal at sundin ang mga flagman',
        'Mining zone sa unahan',
        'Lugar na delikado sa landslide',
      ],
      explanation: 'Ang mga karatulang kulay-orange ay para sa pansamantalang traffic control at road work, na nagsasabing may ginagawa, kagamitan, o manggagawa sa unahan.',
    ),
    'rs_015': LocalizedQuestionContent(
      question: 'Ano ang dapat gawin ng motorista kapag nakakita ng puting karatulang hugis-X na may nakasulat na "RAILROAD CROSSING" (crossbuck)?',
      options: [
        'Bumilis nang husto sa pagtawid sa riles',
        'Tumingin, makinig, bumagal, at magbigay-daan sa paparating na tren',
        'Huminto lamang kung bumusina ang tren sa loob ng 10 metro',
        'Laging maghintay ng flagman',
      ],
      explanation: 'Ang crossbuck ay nagmamarka ng tawiran ng riles. Dapat magbigay-daan ang drayber sa lahat ng tren at maging handang huminto kung may paparating.',
    ),
    'rs_016': LocalizedQuestionContent(
      question: 'Ano ang ibig sabihin ng puting bilog na karatula na may pulang gilid, arrow na hugis-hairpin na pabalik, at pulang pahilis na guhit?',
      options: [
        'Matalas na kurbada sa unahan',
        'Bawal mag-U-turn',
        'Detour sa unahan',
        'Nagsisimula ang one-way',
      ],
      explanation: 'Ang hugis-U na arrow na may pahilis na pulang guhit ay regulatory sign na nangangahulugang "Bawal mag-U-turn".',
    ),
    'rs_017': LocalizedQuestionContent(
      question: 'Ano ang dapat gawin ng drayber kapag kumikislap ang dilaw na ilaw sa interseksyon?',
      options: [
        'Ganap na huminto at hintayin ang berde',
        'Bumagal at tumuloy nang may pag-iingat',
        'Bumilis para maunahan ang tumatawid na sasakyan',
        'Kumanan lamang',
      ],
      explanation: 'Ang kumikislap na dilaw na ilaw ay babala ng interseksyon o panganib. Dapat bumagal, tumuloy nang maingat, at magbigay-daan sa tumatawid na trapiko.',
    ),
    'rs_018': LocalizedQuestionContent(
      question: 'Ano ang ibig sabihin ng overhead lane signal na may pulang "X" sa itaas ng linya?',
      options: [
        'Para sa mabibilis na sasakyan ang linya',
        'Sarado ang linya; hindi ka dapat dumaan dito',
        'Para lamang sa may toll tag ang linya',
        'May pansamantalang speed limit ang linya',
      ],
      explanation: 'Ginagamit ng overhead lane signal ang pulang "X" para ipakitang sarado ang linya sa ilalim nito, kadalasang dahil sa maintenance, toll barrier, o aksidente.',
    ),
    'rs_019': LocalizedQuestionContent(
      question: 'Ano ang ibig sabihin ng dilaw na hugis-diyamanteng karatula na may arrow na matalas na kumukurba pakanan?',
      options: [
        'Sapilitang kumanan sa susunod na interseksyon',
        'Matalas na kurbada pakanan sa unahan; bumagal bago pumasok sa kurbada',
        'One-way pakanan',
        'Nagtatapos ang daan sa kanan',
      ],
      explanation: 'Ang babala ng matalas na kurbada ay nagpapayong bumagal bago ang malaking pagbabago ng direksyon ng daan para hindi madulas ang gulong.',
    ),
    'rs_020': LocalizedQuestionContent(
      question: 'Ano ang layunin ng berdeng parihabang guide sign sa expressway at highway?',
      options: [
        'Magbigay ng utos na may kasamang multa',
        'Magbigay ng direksyon, susunod na destinasyon, at layo ng exit',
        'Magbabala sa agarang panganib sa kalsada',
        'Ipakita lamang ang mga emergency hospital',
      ],
      explanation: 'Ang berdeng guide sign ay nagbibigay ng impormasyon sa direksyon, tulad ng numero ng ruta, pangalan ng lungsod, direksyon ng exit, at layo.',
    ),
    'rm_003': LocalizedQuestionContent(
      question: 'Ano ang ibig sabihin ng dilaw na crisscross na marka (yellow box) na pininturahan sa interseksyon?',
      options: [
        'Paradahan ng delivery vehicle',
        'Huwag harangan ang interseksyon; huwag pumasok maliban kung malinis ang daraanan mo palabas',
        'Bumilis bago mag-dilaw ang ilaw',
        'Ang bus at jeep ang may eksklusibong karapatan sa loob',
      ],
      explanation: 'Ang yellow box ay nagsasabing huwag pumasok sa interseksyon kung barado ang labasan mo, para hindi maharangan ang tumatawid na trapiko.',
    ),
    'rm_004': LocalizedQuestionContent(
      question: 'Ano ang ibig sabihin ng marka sa kalsada na tuloy-tuloy na dilaw na guhit na katabi ng putul-putol na dilaw na guhit?',
      options: [
        'Pinapayagan ang overtaking sa magkabilang direksyon',
        'Bawal mag-overtake sa magkabilang direksyon',
        'Pinapayagan lamang mag-overtake ang nasa panig ng putul-putol na guhit',
        'Magiging isang linya na lamang ang daan sa unahan',
      ],
      explanation: 'Kapag may tuloy-tuloy na dilaw na guhit na katabi ng putul-putol, ang nasa panig ng putul-putol ay maaaring mag-overtake kung ligtas, habang bawal ito sa nasa panig ng tuloy-tuloy.',
    ),
    'rm_005': LocalizedQuestionContent(
      question: 'Ano ang ibig sabihin ng isang tuloy-tuloy na puting guhit na naghihiwalay sa mga linyang iisa ang direksyon?',
      options: [
        'Bawal o hindi hinihikayat ang paglipat ng linya; manatili sa iyong linya',
        'Malayang lumipat ng linya kahit mabilis',
        'Para sa motorsiklo lamang ang linya',
        'Sarado ang daan sa unahan',
      ],
      explanation: 'Ang isang tuloy-tuloy na puting guhit ay nagsasabing mapanganib at hindi hinihikayat ang paglipat ng linya. Manatili sa iyong linya.',
    ),
    'rm_006': LocalizedQuestionContent(
      question: 'Ano ang malalapad na puting guhit na nakapinta nang pahalang sa interseksyon (zebra crossing)?',
      options: [
        'Mga speed bump para bumagal ang trapiko',
        'Itinalagang tawiran ng tao kung saan dapat magbigay-daan ang drayber sa tumatawid',
        'Paradahan ng motorsiklo',
        'Palamuti sa kalsada',
      ],
      explanation: 'Ang zebra crossing ay tawiran ng tao kung saan ang mga naglalakad ang may legal na karapatan sa daan.',
    ),
    'rm_007': LocalizedQuestionContent(
      question: 'Ano ang ibig sabihin ng puting chevron (hugis-V na pahilis na guhit) sa gore area ng highway?',
      options: [
        'Mabilis na acceleration lane para sa pagsanib',
        'Neutral zone na naghihiwalay sa daloy ng trapiko kung saan bawal dumaan o pumarada',
        'Emergency parking',
        'Overtaking zone ng motorsiklo',
      ],
      explanation: 'Ang puting chevron ay buffer zone sa pagitan ng naghihiwalay o nagsasanib na mga linya. Mahigpit na bawal dumaan, huminto, o tumawid dito.',
    ),
    'rm_008': LocalizedQuestionContent(
      question: 'Ano ang ibig sabihin ng tuloy-tuloy na puting pahalang na guhit sa linya bago ang interseksyon?',
      options: [
        'Finish line ng naglalakad',
        'Stop line kung saan dapat huminto ang sasakyan bago ang tawiran o interseksyon kapag may stop signal',
        'Speed sensor strip',
        'Hangganan ng linya',
      ],
      explanation: 'Ang tuloy-tuloy na puting pahalang na guhit ay Stop Line. Dapat huminto ang sasakyan nang nasa likod nito ang harapang bumper.',
    ),
    'rm_009': LocalizedQuestionContent(
      question: 'Ano ang ibig sabihin ng hanay ng maliliit na puting tatsulok (shark\'s teeth) na nakaturo sa paparating na drayber?',
      options: [
        'May speed trap sa unahan',
        'Yield line kung saan dapat magbigay-daan ang sasakyan',
        'Mag-ingat sa spike sa kalsada',
        'Istasyon ng pag-check ng hangin ng gulong',
      ],
      explanation: 'Ang hanay ng puting tatsulok na nakaturo sa paparating na trapiko ay Yield Line, ang lugar kung saan dapat magbigay-daan sa tumatawid na trapiko.',
    ),
    'rm_010': LocalizedQuestionContent(
      question: 'Ano ang ibig sabihin ng tuloy-tuloy na dilaw na guhit sa gilid ng bangketa (curb)?',
      options: [
        'Bawal pumarada sa gilid na iyon',
        'Nakalaan para sa taxi',
        'Libreng 2-oras na paradahan',
        'Maaaring magsakay at magbaba anumang oras',
      ],
      explanation: 'Ang tuloy-tuloy na dilaw na marka sa curb ay nagsasabing bawal pumarada sa bahaging iyon ng daan.',
    ),
    'rm_011': LocalizedQuestionContent(
      question: 'Ano ang ibig sabihin ng pulang pinturang curb?',
      options: [
        'Bawal huminto, tumigil, o pumarada anumang oras',
        'Paradahan ng emergency vehicle para sa pribadong mamamayan',
        'May diskwentong metered parking',
        'Lugar ng pagsakay sa bus',
      ],
      explanation: 'Ang pulang curb ay mahigpit na No Stopping zone sa lahat ng oras, kadalasang malapit sa fire hydrant, bus stop, o kanto ng interseksyon.',
    ),
    'rm_012': LocalizedQuestionContent(
      question: 'Ano ang legal na katayuan ng berdeng pinturang daan na may puting simbolo ng bisikleta?',
      options: [
        'Express lane ng motorsiklo tuwing rush hour',
        'Itinalagang bike lane para lamang sa hindi de-motor na sasakyan at micro-mobility',
        'Gilid na paradahan ng sirang kotse',
        'Turning lane para sa lahat ng sasakyang de-motor',
      ],
      explanation: 'Ang berdeng bike lane ay eksklusibong daan para sa active transport. Bawal dumaan, pumarada, o tumigil dito ang sasakyang de-motor.',
    ),
    'rm_013': LocalizedQuestionContent(
      question: 'Ano ang ibig sabihin ng marka sa linya na may pinagsamang arrow na diretso at pakurba?',
      options: [
        'Dapat lumiko agad at hindi puwedeng dumiretso',
        'Ang mga sasakyan sa linyang ito ay maaaring dumiretso o lumiko ayon sa arrow',
        'Magsasara ang linya sa loob ng 50 metro',
        'Sapilitang mag-U-turn',
      ],
      explanation: 'Ang pinagsamang arrow na diretso at pakurba ay nagsasabing maaari kang pumili: dumiretso o lumiko sa itinakdang direksyon.',
    ),
    'rm_014': LocalizedQuestionContent(
      question: 'Ano ang layunin ng tuloy-tuloy na puting guhit sa kanang gilid ng highway (fog line)?',
      options: [
        'Hinihiwalay ang daanan ng sasakyan sa shoulder ng kalsada',
        'Dagdag na linya para mag-overtake sa kanan',
        'Hangganan ng magkasalungat na direksyon',
        'Bawal magmaneho sa gabi',
      ],
      explanation: 'Ang puting edge line ay malinaw na nagmamarka ng pinakakanang gilid ng daanan, na tumutulong sa drayber lalo na sa hamog o dilim.',
    ),
    'rm_015': LocalizedQuestionContent(
      question: 'Ano ang ibig sabihin ng isang putul-putol na dilaw na guhit sa gitna ng dalawang-linyang daan na dalawa ang direksyon?',
      options: [
        'Mahigpit na bawal mag-overtake sa magkabilang direksyon',
        'Pinapayagang mag-overtake sa alinmang direksyon kapag ganap na malinis ang kasalubong',
        'One-way lamang',
        'Bawal ang motorsiklo',
      ],
      explanation: 'Ang putul-putol na dilaw na guhit sa gitna ay naghihiwalay sa magkasalungat na trapiko at pinapayagan ang overtaking sa alinmang direksyon kapag malinis ang daan.',
    ),
    'row_002': LocalizedQuestionContent(
      question: 'Kapag papasok sa rotonda sa Pilipinas, aling sasakyan ang may karapatan sa daan?',
      options: [
        'Ang sasakyang papasok sa rotonda',
        'Ang sasakyang umiikot na sa loob ng rotonda',
        'Ang pinakamabilis na sasakyan',
        'Ang sasakyang nakabukas ang hazard lights',
      ],
      explanation: 'Ang mga sasakyang nasa loob na ng rotonda ang may karapatan sa daan laban sa mga papasok, maliban kung iba ang sinasabi ng karatula.',
    ),
    'row_003': LocalizedQuestionContent(
      question: 'Sa makitid na daan sa bundok kung saan hindi makakadaan nang ligtas ang dalawang sasakyan, aling sasakyan ang dapat magbigay-daan ayon sa batas?',
      options: [
        'Ang paakyat na sasakyan ang dapat magbigay-daan at umatras pababa',
        'Ang pababang sasakyan ang dapat magbigay-daan at umatras hanggang makadaan ang paakyat',
        'Ang mas magaang sasakyan anuman ang direksyon',
        'Dapat huminto ang dalawa at maghintay ng traffic enforcer',
      ],
      explanation: 'Sa ilalim ng Seksyon 42 ng RA 4136 at karaniwang patakaran sa bundok, ang paakyat na sasakyan ang may karapatan sa daan dahil mas ligtas umatras pababa kaysa paakyat.',
    ),
    'row_004': LocalizedQuestionContent(
      question: 'Kapag ang sasakyan ay kakaliwa at tatawid sa kasalubong na trapiko sa interseksyon, sino ang may karapatan sa daan?',
      options: [
        'Ang kumakaliwang sasakyan dahil mas matagal ang pagliko',
        'Ang mga kasalubong na sasakyang dumidiretso o kumakanan',
        'Kung sino ang unang bumusina',
        'Ang sasakyan sa mas malapad na kalye lamang',
      ],
      explanation: 'Sa ilalim ng Seksyon 42(b) ng RA 4136, ang drayber na kakaliwa sa interseksyon ay dapat magbigay-daan sa anumang sasakyang paparating mula sa kabilang direksyon.',
    ),
    'row_005': LocalizedQuestionContent(
      question: 'Kapag lalabas mula sa pribadong driveway, gusali, o eskinita papunta sa pampublikong highway, ano ang iyong tungkulin?',
      options: [
        'Bumusina at sumanib agad sa pinakamalapit na linya',
        'Magbigay-daan sa lahat ng paparating na naglalakad, bisikleta, at sasakyan sa highway',
        'Ang mga sasakyan sa kalsada ang dapat magbigay-daan sa lumalabas',
        'Buksan ang hazard lights at lumabas nang hindi humihinto',
      ],
      explanation: 'Inaatas ng Seksyon 43(a) ng RA 4136 na ang drayber na papasok sa highway mula sa pribadong daan o driveway ay magbigay-daan sa lahat ng paparating na sasakyan sa highway.',
    ),
    'row_006': LocalizedQuestionContent(
      question: 'Sa interseksyong walang traffic light pero may markadong tawiran, ano ang tungkulin ng drayber sa taong tumatawid?',
      options: [
        'Bumusina at tumuloy kung hindi pa nakakarating sa linya mo ang tao',
        'Magbigay-daan, bumagal, o ganap na huminto para ligtas na makatawid ang tao',
        'Dapat laging maghintay ang naglalakad hanggang walang sasakyan',
        'Mag-flash ng headlight para patakbuhin ang tao',
      ],
      explanation: 'Sa ilalim ng Seksyon 42(c) ng RA 4136, dapat magbigay-daan ang drayber sa mga taong tumatawid sa anumang markado o hindi markadong tawiran sa interseksyon.',
    ),
    'row_007': LocalizedQuestionContent(
      question: 'Sa T-intersection na walang karatula o traffic light, sinong drayber ang dapat magbigay-daan?',
      options: [
        'Ang drayber sa tuloy-tuloy na daan',
        'Ang drayber sa daang nagtatapos',
        'Ang mas mabagal na sasakyan',
        'Ang mas mabigat na sasakyan',
      ],
      explanation: 'Sa T-intersection, ang trapiko sa tuloy-tuloy na daan ang may karapatan. Ang nasa daang nagtatapos ay dapat magbigay-daan bago lumiko.',
    ),
    'row_008': LocalizedQuestionContent(
      question: 'Kapag ganap na sira at patay ang traffic light sa mataong interseksyon, paano dapat tumuloy ang mga motorista?',
      options: [
        'Ang nasa mas malapad na daan ay tumuloy sa normal na bilis',
        'Ituring itong all-way stop; ganap na huminto, saka tumuloy ayon sa pagkakasunod ng pagdating o magbigay-daan sa nasa kanan',
        'Sundan nang malapit ang sasakyan sa harap',
        'Ang pinakamabilis na sasakyan ang may karapatan',
      ],
      explanation: 'Kapag sira ang traffic light, nagiging walang kontrol ang interseksyon at dapat ituring na all-way stop kung saan nagsasalitan ang mga sasakyan ayon sa pagdating.',
    ),
    'row_009': LocalizedQuestionContent(
      question: 'Kapag papasok sa expressway mula sa acceleration ramp, sino ang may karapatan sa daan?',
      options: [
        'Ang nasa ramp dahil kailangan niyang sumanib',
        'Ang trapikong tumatakbo na sa expressway',
        'Ang may mas maliwanag na headlight',
        'Dapat parehong ganap na huminto',
      ],
      explanation: 'Ang mga sasakyang nasa expressway na ang may karapatan sa daan. Ang papasok ay dapat mag-adjust ng bilis, maghanap ng ligtas na puwang, at magbigay-daan.',
    ),
    'row_010': LocalizedQuestionContent(
      question: 'Kahit berde ang ilaw mo, ano ang dapat gawin kung barado ang trapiko sa kabila ng interseksyon?',
      options: [
        'Pumasok sa interseksyon at huminto sa likod ng sasakyan kahit maharangan ang tumatawid',
        'Maghintay sa likod ng stop line hanggang may sapat na espasyo sa kabila para ganap na makatawid',
        'Bumusina nang malakas hanggang umusad ang nasa harap',
        'Umakyat sa bangketa para makaiwas',
      ],
      explanation: 'Hindi pinapayagan ng berdeng ilaw ang pagpasok sa interseksyon kung mahihinto ka sa gitna at maharangan ang tumatawid na trapiko (anti-gridlock rule).',
    ),
    'row_011': LocalizedQuestionContent(
      question: 'Sino ang may karapatan sa daan kapag nag-U-turn ang isang drayber sa pampublikong kalye?',
      options: [
        'Ang nag-U-turn dahil kailangan niya ng buong konsentrasyon',
        'Lahat ng kasalubong at tumatawid na trapiko, kasama ang bisikleta at naglalakad',
        'Ang may mas malakas na tambutso',
        'Ang trapiko lamang sa likod ng nag-U-turn',
      ],
      explanation: 'Ang nag-U-turn ay dapat magbigay-daan sa lahat ng ibang trapikong dumidiretso o legal na lumiliko mula sa anumang direksyon.',
    ),
    'row_012': LocalizedQuestionContent(
      question: 'Sa ilalim ng RA 4136, ano ang patakaran sa karapatan sa daan kapag may sasakyang nasa loob na ng interseksyon bago dumating ang isa pa?',
      options: [
        'Ang nasa loob na ng interseksyon ang may karapatang tapusin ang pagdaan',
        'Maaaring bumusina ang paparating para paatrasin ang nasa loob',
        'Nagre-reset ang karapatan kapag may pumasok',
        'Ang mas malaking komersyal na sasakyan ang mauuna',
      ],
      explanation: 'Sa ilalim ng Seksyon 42(a) ng RA 4136, ang drayber na papalapit sa interseksyon ay dapat magbigay-daan sa sasakyang nakapasok na rito.',
    ),
    'row_013': LocalizedQuestionContent(
      question: 'Ano ang tamang asal at patakaran kapag nakasalubong ng organisadong prusisyon ng libing o may police escort?',
      options: [
        'Sumingit sa prusisyon kung may puwang',
        'Magbigay-daan at hayaang makadaan nang buo ang prusisyon nang hindi sumisingit',
        'Bumusina para madaliin ang prusisyon',
        'Sumunod nang malapit para malampasan ang traffic light',
      ],
      explanation: 'Dapat magbigay-daan ang mga drayber sa organisadong prusisyon ng libing na may police escort at huwag sumingit o putulin ang hanay.',
    ),
    'row_014': LocalizedQuestionContent(
      question: 'Kapag ang jeep o bus ay nakatabi sa loading bay at nagsesenyas na babalik sa trapiko, ano ang dapat mong gawin?',
      options: [
        'Bumilis para hindi siya makapasok sa linya mo',
        'Ligtas na i-adjust ang bilis o puwesto para maayos siyang makasanib kung pinapayagan ng trapiko',
        'Biglang pumreno sa gitna ng kalye',
        'Sumingit sa harap ng bus para pumarada',
      ],
      explanation: 'Ang defensive at maayos na pagmamaneho ay nangangailangang hayaang ligtas na makabalik sa trapiko ang pampublikong sasakyan para hindi magkabuhol-buhol.',
    ),
    'row_015': LocalizedQuestionContent(
      question: 'Sa daang nagiging isang linya mula sa dalawa, ano ang pinakaligtas na paraan ng pagbibigay-daan?',
      options: [
        'Bumilis para harangan ang sumasanib',
        'Gawin ang "zipper merge" kung saan nagsasalitan ang isang sasakyan mula sa bawat linya',
        'Pahintuin ang lahat ng sumasanib sa shoulder',
        'Ang nasa kanang linya lamang ang may legal na karapatan',
      ],
      explanation: 'Ang "zipper merge" (salitan mula sa bawat linya) ay nagpapanatili ng tuloy-tuloy na daloy, binabawasan ang siksikan, at iniiwasan ang away sa daan.',
    ),
    'ov_002': LocalizedQuestionContent(
      question: 'Sa ilalim ng Seksyon 41 ng RA 4136, sa anong kondisyon mahigpit na BAWAL ang pag-overtake?',
      options: [
        'Sa tuwid at malinis na highway na may divider',
        'Kapag papalapit sa tuktok ng paakyat o sa kurbada kung saan hindi kita ang daan sa loob ng 500 talampakan',
        'Kapag ang nasa harap ay mas mabagal sa 30 km/h sa malapad na daan',
        'Sa maliwanag na araw sa putul-putol na guhit',
      ],
      explanation: 'Ipinagbabawal ng Seksyon 41 ng RA 4136 ang pag-overtake kapag papalapit sa tuktok ng burol, blind curve, tawiran ng riles, o interseksyon kung saan limitado ang paningin.',
    ),
    'ov_003': LocalizedQuestionContent(
      question: 'Sa ilalim ng Seksyon 39 ng RA 4136, kailan legal ang pag-overtake sa kanan ng ibang sasakyan?',
      options: [
        'Tuwing nagmamadali ka at abala ang kaliwang linya',
        'Kapag ang ino-overtake ay kumakaliwa o malapit nang legal na kumaliwa, at may sapat na espasyo sa daan',
        'Sa mga daang graba sa subdibisyon lamang',
        'Hindi kailanman pinapayagan ang pag-overtake sa kanan',
      ],
      explanation: 'Pinapayagan lamang ang pag-overtake sa kanan kapag kumakaliwa ang sasakyan sa harap, o sa one-way na kalyeng maraming linya na malinaw ang marka.',
    ),
    'ov_004': LocalizedQuestionContent(
      question: 'Ano ang legal na obligasyon ng drayber kapag siya ay ino-overtake sa dalawang-linyang highway?',
      options: [
        'Bumilis para hindi maunahan',
        'Magbigay-daan sa nag-o-overtake at huwag bumilis hanggang matapos ito',
        'Biglang pumreno para makalampas agad',
        'Lumihis sa hindi sementadong shoulder nang mabilis',
      ],
      explanation: 'Itinakda ng Seksyon 40 ng RA 4136 na ang drayber na ino-overtake ay dapat magbigay-daan at hindi dapat bumilis hanggang ganap na makalampas ang nag-o-overtake.',
    ),
    'ov_005': LocalizedQuestionContent(
      question: 'Sa ilalim ng Seksyon 41(c) ng RA 4136, sa loob ng anong layo mula sa tawiran ng riles o interseksyon mahigpit na bawal mag-overtake?',
      options: [
        '10 metro',
        '30 metro',
        '100 metro',
        '50 metro',
      ],
      explanation: 'Ayon sa Seksyon 41(c) ng RA 4136, bawal mag-overtake sa tawiran ng riles o sa interseksyon ng mga highway sa loob ng 30 metro.',
    ),
    'ov_006': LocalizedQuestionContent(
      question: 'Kapag nag-o-overtake sa dalawang-linyang daan na dalawa ang direksyon, paano mo malalaman na ligtas nang bumalik sa iyong linya?',
      options: [
        'Kapag lumampas na ang harapang bumper mo sa pinto ng ibang sasakyan',
        'Kapag nakikita mo na ang buong harapan ng in-overtake na sasakyan sa iyong rear-view mirror',
        'Kapag bumusina ang nasa likod mo',
        'Agad pagkatapos patayin ang left signal',
      ],
      explanation: 'Kapag nakikita mo na ang buong harapan ng in-overtake na sasakyan sa iyong rear-view mirror, may sapat nang espasyo para ligtas na bumalik sa linya.',
    ),
    'ov_007': LocalizedQuestionContent(
      question: 'Bakit bawal mag-overtake sa makitid na tulay, sa loob ng tunnel, at sa underpass?',
      options: [
        'Hindi ito marerekord ng toll camera',
        'Limitado ang espasyo sa gilid, walang shoulder na matatakbuhan, at limitado ang paningin kaya malaki ang panganib ng banggaan',
        'Masisira ng alingawngaw ng busina ang semento',
        'Laging masyadong makinis ang daan sa loob ng tunnel',
      ],
      explanation: 'Walang shoulder at limitado ang espasyo sa gilid sa tulay at tunnel, kaya lubhang mapanganib ang pag-overtake.',
    ),
    'ov_008': LocalizedQuestionContent(
      question: 'Ano ang dapat gawin ng defensive driver kung biglang may lumitaw na kasalubong habang nag-o-overtake?',
      options: [
        'Bumilis nang husto at pilitin ang kasalubong na lumihis',
        'Itigil agad ang pag-overtake, pumreno nang maayos, mag-signal pakanan, at bumalik sa likod ng sasakyan sa harap',
        'Biglang huminto sa linya ng kasalubong',
        'Mag-high beam at lumihis sa kaliwang shoulder',
      ],
      explanation: 'Kung hindi ligtas na matatapos ang pag-overtake, ang tanging tamang gawin ay itigil agad, bumagal, at bumalik sa dating linya sa likod ng sasakyan.',
    ),
    'ov_009': LocalizedQuestionContent(
      question: 'Bago mag-overtake sa mahabang trailer truck sa probinsyang highway, bakit dapat lakihan ang layo mo rito?',
      options: [
        'Para makakuha ng mas malakas na arangkada',
        'Para mas makita mo ang daan sa unahan ng truck at makita ka ng drayber nito sa salamin',
        'Para makatipid sa gasolina sa likod ng truck',
        'Para hindi tamaan ng insekto ang windshield',
      ],
      explanation: 'Ang paglayo ay nagpapalapad sa iyong paningin sa paligid ng malaking sasakyan para makita mong malinis ang kabilang linya bago mag-overtake.',
    ),
    'ov_010': LocalizedQuestionContent(
      question: 'Pinapayagan bang lumampas sa speed limit habang nag-o-overtake?',
      options: [
        'Oo, hanggang 20 km/h na lampas habang nag-o-overtake',
        'Hindi, ang speed limit ay umiiral sa lahat ng oras kahit nag-o-overtake',
        'Oo, basta wala pang 5 segundo',
        'Oo, kung nasa national highway',
      ],
      explanation: 'Ang speed limit ay pinakamataas na bilis sa lahat ng oras. Walang eksepsiyon sa batas para lumampas dito habang nag-o-overtake.',
    ),
    'pk_002': LocalizedQuestionContent(
      question: 'Kapag pumaparada nang pababa sa matarik na kalye na may curb, saan dapat nakaharap ang gulong sa harap?',
      options: [
        'Diretso, kahanay ng curb',
        'Paharap sa curb (pakanan) para sa curb tumama ang gulong kung bumigay ang preno',
        'Palayo sa curb (pakaliwa)',
        'Nakapihit nang 45 digri paharap sa trapiko',
      ],
      explanation: 'Kapag pababa at may curb, ipihit ang gulong paharap sa curb para kung bumigay ang preno, sa curb tatama ang gulong.',
    ),
    'pk_003': LocalizedQuestionContent(
      question: 'Kapag pumaparada nang paakyat sa daang may curb, saan dapat ipihit ang gulong sa harap?',
      options: [
        'Paharap sa curb pakanan',
        'Palayo sa curb (pakaliwa) para sa curb sumandal ang likod ng gulong kung umatras ang kotse',
        'Diretso',
        'Hindi mahalaga basta naka-handbrake',
      ],
      explanation: 'Kapag paakyat at may curb, ipihit ang gulong palayo sa curb (pakaliwa). Kung umatras ang kotse, sasandal ang likod ng gulong sa harap sa curb.',
    ),
    'pk_004': LocalizedQuestionContent(
      question: 'Kapag pumaparada nang paakyat sa daang WALANG curb, saan dapat nakaharap ang gulong sa harap?',
      options: [
        'Ipihit nang husto pakanan, papunta sa gilid ng daan',
        'Ipihit nang husto pakaliwa, papunta sa gitna ng daan',
        'Diretso',
        'Nakaturo palabas sa daanan ng trapiko',
      ],
      explanation: 'Kapag walang curb, ipihit ang gulong papunta sa gilid ng daan (pakanan) para kung bumigay ang preno, lalabas ang sasakyan sa daan at hindi papunta sa kasalubong na trapiko.',
    ),
    'pk_005': LocalizedQuestionContent(
      question: 'Sa ilalim ng RA 4136, ano ang pinakamababang layo kapag pumaparada malapit sa interseksyon o tawiran?',
      options: [
        'Hindi bababa sa 4 na metro',
        'Hindi bababa sa 6 na metro mula sa interseksyon ng curb line',
        'Hindi bababa sa 15 metro',
        'Hindi bababa sa 1 metro',
      ],
      explanation: 'Ipinagbabawal ng Seksyon 46(e) ng RA 4136 ang pagparada sa loob ng 6 na metro mula sa interseksyon ng curb line para malinaw ang paningin ng paparating na trapiko.',
    ),
    'pk_006': LocalizedQuestionContent(
      question: 'Ano ang pinakamababang legal na layo ng pagparada mula sa driveway ng fire station sa ilalim ng RA 4136?',
      options: [
        '4 na metro sa parehong panig ng kalye, at 20 metro sa kabilang panig',
        '1 metro sa magkabilang panig',
        '10 metro sa magkabilang panig',
        '2 metro mula sa gitna ng driveway',
      ],
      explanation: 'Ipinagbabawal ng Seksyon 46(g) ng RA 4136 ang pagparada sa loob ng 4 na metro mula sa pasukan ng fire station sa parehong panig, at sa loob ng 20 metro sa kabilang panig.',
    ),
    'pk_007': LocalizedQuestionContent(
      question: 'Ano ang mga dapat gawin ng drayber ayon sa RA 4136 bago iwanan ang sasakyan sa highway?',
      options: [
        'Iwanang umaandar ang makina na nakabukas ang hazard lights',
        'Patayin ang makina, i-handbrake nang maayos, ilagay sa gear o park, at tanggalin ang susi',
        'Iwanang bukas ang pinto ng drayber para sa emergency',
        'Buksan ang headlight sa high beam',
      ],
      explanation: 'Inaatas ng Seksyon 52 ng RA 4136 na bago iwanan ang sasakyan, dapat patayin ang makina, i-handbrake, at i-lock ang ignition.',
    ),
    'pk_008': LocalizedQuestionContent(
      question: 'Ano ang "double parking" at ano ang legal na katayuan nito sa Pilipinas?',
      options: [
        'Pagparada ng dalawang motorsiklo sa isang puwesto ng kotse; hinihikayat ito',
        'Pagparada katabi ng sasakyang nakaparada na sa gilid; bawal ito dahil hinaharangan ang daanan ng trapiko',
        'Pagparada nang doble sa oras ng parking meter',
        'Pagparada sa magkabilang panig ng pribadong driveway',
      ],
      explanation: 'Ang double parking ay pagparada katabi ng sasakyang nakaparada na sa gilid, na humaharang sa daanan ng trapiko, at mahigpit itong ipinagbabawal.',
    ),
    'pk_009': LocalizedQuestionContent(
      question: 'Pinapayagan bang pumarada o huminto ang sasakyan sa bangketa o rampa ng naglalakad?',
      options: [
        'Oo, kung magsasakay o magbababa ng pasahero nang wala pang 2 minuto',
        'Hindi, ang bangketa at wheelchair ramp ay para lamang sa naglalakad at bawal pumarada rito',
        'Oo, kung nakabukas ang hazard at walang tao',
        'Oo, para sa motorsiklo lamang',
      ],
      explanation: 'Mahigpit na ipinagbabawal ng Seksyon 46(a) ng RA 4136 at mga lokal na ordinansa ang pagparada sa bangketa, wheelchair ramp, at daanan ng tao.',
    ),
    'pk_010': LocalizedQuestionContent(
      question: 'Ano ang dapat gawin kung masiraan ang kotse sa mabilis na expressway?',
      options: [
        'Huminto sa kasalukuyang linya at kumaway',
        'Itabi nang buo sa emergency shoulder, buksan ang hazard lights, at maglagay ng Early Warning Device (EWD) sa likod ng kotse',
        'Iwanan ang sasakyan sa gitnang linya at maglakad papunta sa toll plaza',
        'Itulak ang kotse sa damuhan ng median',
      ],
      explanation: 'Inaatas ng patakaran sa expressway na itabi nang buo ang sirang sasakyan sa emergency shoulder, buksan ang hazard lights, at maglagay ng Early Warning Device.',
    ),
    'tu_001': LocalizedQuestionContent(
      question: 'Sa ilalim ng Seksyon 44 ng RA 4136, gaano kalayo bago lumiko o lumipat ng linya dapat buksan ang signal light?',
      options: [
        'Hindi bababa sa 10 metro bago lumiko',
        'Hindi bababa sa 30 metro (100 talampakan) bago lumiko',
        'Sa mismong sandaling pinipihit ang manibela',
        'Hindi bababa sa 100 metro sa lahat ng kalye',
      ],
      explanation: 'Itinakda ng Seksyon 44 ng RA 4136 na dapat tuloy-tuloy ang signal sa huling 100 talampakan (30 metro) bago lumiko.',
    ),
    'tu_002': LocalizedQuestionContent(
      question: 'Ano ang tamang paraan sa paghahanda sa pagkanan sa interseksyong maraming linya?',
      options: [
        'Kumanan mula sa kahit anong linya basta naka-signal',
        'Lumipat sa pinakakanang linya nang maaga, mag-signal 30 metro bago lumiko, tingnan ang blind spot, at kumanan papunta sa pinakamalapit na linya sa gilid',
        'Mag-overtake sa kanan bago lumiko',
        'Lumapad papunta sa kasalubong na linya bago kumanan',
      ],
      explanation: 'Inaatas ng Seksyon 40 ng RA 4136 na ang pagkanan ay simulan mula sa pinakakanang bahagi ng daan at tapusin nang malapit hangga\'t maaari sa kanang gilid.',
    ),
    'tu_003': LocalizedQuestionContent(
      question: 'Kapag kakaliwa mula sa kalyeng maraming linya at dalawa ang direksyon papunta sa isa pang kalyeng dalawa ang direksyon, saan dapat pumwesto bago lumiko?',
      options: [
        'Sa pinakakanang linya malapit sa bangketa',
        'Sa linyang katabi ng gitnang guhit (pinakaloob na linya)',
        'Sa kahit anong gitnang linya anuman ang arrow',
        'Nakapagitna sa dalawang linya para walang makalampas',
      ],
      explanation: 'Inaatas ng Seksyon 40 ng RA 4136 na ang pagkaliwa mula sa kalyeng dalawa ang direksyon ay gawin mula sa linyang pinakamalapit sa gitnang guhit.',
    ),
    'tu_004': LocalizedQuestionContent(
      question: 'Kailan pinapayagang kumanan sa pulang ilaw sa Pilipinas?',
      options: [
        'Sa kahit anong interseksyon tuwing may puwang sa trapiko',
        'Kapag may karatulang "Turn Right on Red with Care" lamang, matapos ganap na huminto at magbigay-daan sa lahat',
        'Hindi kailanman; ganap na bawal ito',
        'Mula 10:00 PM hanggang 5:00 AM lamang',
      ],
      explanation: 'Bawal kumanan sa pula maliban kung may opisyal na karatulang "Turn Right on Red with Care". Kahit may karatula, kailangang ganap na huminto at magbigay-daan.',
    ),
    'tu_005': LocalizedQuestionContent(
      question: 'Saan mahigpit na bawal mag-U-turn sa Pilipinas?',
      options: [
        'Sa malapad na apat-na-linyang boulevard na may bukana sa median',
        'Sa tulay, tunnel, expressway, at kung saan limitado ang paningin sa loob ng 200 talampakan',
        'Sa traffic light na may U-turn arrow',
        'Sa pribadong daan sa subdibisyon',
      ],
      explanation: 'Bawal ang U-turn sa tulay, viaduct, tunnel, blind curve, at anumang lugar na wala pang 200 talampakan ang malinaw na paningin o may karatulang No U-Turn.',
    ),
    'tu_006': LocalizedQuestionContent(
      question: 'Bakit dapat nakadiretso ang gulong sa harap habang naghihintay sa loob ng interseksyon para kumaliwa?',
      options: [
        'Para hindi masira ang power steering',
        'Kung mabangga ka sa likod, maitutulak ka nang diretso at hindi papunta sa kasalubong na trapiko',
        'Para mas mabilis lumiko kapag may puwang',
        'Para malaman ng nasa likod na liliko ka',
      ],
      explanation: 'Ang nakadiretsong gulong habang naghihintay ay pumipigil na maitulak ka papunta sa mabilis na kasalubong kung mabangga ka sa likod.',
    ),
    'tu_007': LocalizedQuestionContent(
      question: 'Kung napunta ka sa linyang may arrow na "Turn Left Only" pero gusto mong dumiretso, ano ang dapat gawin?',
      options: [
        'Pilitin dumiretso pag nag-green',
        'Sundin ang sapilitang pagkaliwa, saka maghanap ng ligtas at legal na paraan para bumalik sa ruta',
        'Huminto sa interseksyon at maghintay bago lumipat ng linya',
        'Umatras ng 20 metro para pumasok sa diretsong linya',
      ],
      explanation: 'Ang arrow sa kalsada ay sapilitang direksyon. Sundin ang itinakdang galaw ng linya at maghanap ng legal na detour pagkatapos.',
    ),
    'tu_008': LocalizedQuestionContent(
      question: 'Kapag kumakaliwa o kumakanan papunta sa kalyeng maraming linya, saang linya dapat tapusin ang pagliko?',
      options: [
        'Laging sa pinakalabas na linya',
        'Sa pinakamalapit na legal na linya na papunta sa iyong direksyon',
        'Sa gitnang linya anuman ang trapiko',
        'Sa linya ng kasalubong',
      ],
      explanation: 'Sa tamang disiplina sa linya, dapat tapusin ang pagliko sa pinakamalapit na linya ng iyong direksyon bago lumipat sa ibang linya.',
    ),
    'tu_009': LocalizedQuestionContent(
      question: 'Ano ang tamang hand signal para sa pagkanan kung sira ang signal light ng sasakyan?',
      options: [
        'Iunat ang kaliwang braso nang pahalang sa labas ng bintana',
        'Ilabas ang kaliwang braso sa bintana at ibaluktot ang siko pataas nang 90 digri, nakaharap sa harap ang palad',
        'Ilabas ang kaliwang braso at ituro pababa sa lupa',
        'Ikaway ang kanang kamay sa dashboard',
      ],
      explanation: 'Itinakda ng Seksyon 44 ng RA 4136 ang hand signal: pakaliwa ay nakaunat nang pahalang ang braso; pakanan ay nakabaluktot pataas ang braso sa siko.',
    ),
    'tu_010': LocalizedQuestionContent(
      question: 'Bakit dapat laging tingnan ang side mirror at blind spot bago kumanan sa gilid ng kalsada?',
      options: [
        'Para tingnan kung kulang sa hangin ang gulong',
        'Para matiyak na walang motorsiklo, bisikleta, o naglalakad na dumaraan sa kanang gilid ng sasakyan',
        'Para tingnan ang tanawin sa likod',
        'Opsyonal ito kung 5 segundo nang naka-signal',
      ],
      explanation: 'Madalas dumaan sa gilid ang mga motorsiklo, bisikleta at naglalakad. Kung hindi titingin sa blind spot, maaari mo silang mabangga habang kumakanan.',
    ),
    'dd_002': LocalizedQuestionContent(
      question: 'Bakit pinakamadulas ang kalsada sa unang 10 hanggang 15 minuto ng ulan matapos ang mahabang tag-init?',
      options: [
        'Agad nagyeyelo ang ulan sa mainit na aspalto',
        'Humahalo ang tubig-ulan sa naipong langis, gasolina, at alikabok ng goma sa kalsada bago ito mahugasan',
        'Tumitigas ang goma ng gulong kapag basa',
        'Sumisipsip ng tubig ang brake pad at agad itong hindi gumagana',
      ],
      explanation: 'Sa unang buhos ng ulan, humahalo ang tubig sa langis at dumi sa kalsada kaya nagiging madulas ito. Bumagal at doblehin ang layo sa sinusundan.',
    ),
    'dd_003': LocalizedQuestionContent(
      question: 'Ano ang tawag sa mapanganib na pangyayari kung saan naiipon ang tubig sa pagitan ng gulong at kalsada kaya ganap na nawawala ang kapit at kontrol sa manibela?',
      options: [
        'Vapor lock',
        'Hydroplaning (aquaplaning)',
        'Centrifugal skid',
        'Brake fade',
      ],
      explanation: 'Nangyayari ang hydroplaning kapag tumatakbo ang gulong sa manipis na tubig sa halip na sa kalsada, kaya nawawala ang kontrol sa manibela at preno.',
    ),
    'dd_004': LocalizedQuestionContent(
      question: 'Ano ang tamang agarang gawin kapag nag-hydroplane ang sasakyan sa tubig?',
      options: [
        'Diinan nang husto ang preno',
        'Dahan-dahang bitawan ang silinyador, hawakan nang mahigpit ang manibela nang diretso, at HUWAG biglang pumreno',
        'Ipihit-pihit ang manibela para makahanap ng kapit',
        'Agad hilahin ang handbrake',
      ],
      explanation: 'Kapag nag-hydroplane, ang biglang pagpreno o pagpihit ay magpapaikot sa sasakyan. Ang marahang pagbitaw sa silinyador ay tumutulong sa gulong na muling kumapit sa kalsada.',
    ),
    'dd_005': LocalizedQuestionContent(
      question: 'Ano ang ibig sabihin ng "visual lead time" sa defensive driving?',
      options: [
        'Pagtingin sa rear-view mirror kada 2 segundo',
        'Pagmamasid sa daan 12 hanggang 15 segundo sa unahan para maagang makita ang panganib',
        'Pagtitig sa likurang bumper ng sasakyan sa harap',
        'Pagtingin sa mga billboard habang nagmamaneho',
      ],
      explanation: 'Ang visual lead time ay pagmamasid 12 hanggang 15 segundo sa unahan (mga isang bloke sa lungsod) para maagang makita ang problema at makapaghanda.',
    ),
    'dd_006': LocalizedQuestionContent(
      question: 'Kung may agresibong drayber sa likod mo na mapanganib na nakadikit (tailgating), ano ang pinakaligtas na gawin?',
      options: [
        'Biglang pumreno para turuan siya ng leksyon (brake-check)',
        'Panatilihin ang pantay na bilis, lakihan ang layo sa sasakyan sa harap, at hayaan siyang lumampas kapag ligtas',
        'Bumilis lampas sa speed limit para makalayo',
        'Bumusina nang tuloy-tuloy at buksan ang hazard lights',
      ],
      explanation: 'Mapanganib ang brake-check. Ang defensive na tugon ay lakihan ang espasyo sa harap para hindi mo kailangang biglang pumreno, at hayaang lumampas ang nakadikit.',
    ),
    'dd_007': LocalizedQuestionContent(
      question: 'Kapag nagmamaneho sa gabi sa madilim na daan at hindi ibinababa ng kasalubong ang kanyang high beam, saan ka dapat tumingin?',
      options: [
        'Diretso sa ilaw ng kasalubong para makita kung nasaan ang kotse',
        'Sa puting guhit o kanang gilid ng daan hanggang makalampas ang sasakyan',
        'Ipikit sandali ang mata hanggang makalampas',
        'Tumingin pababa sa speedometer',
      ],
      explanation: 'Ang pagtingin sa kanang gilid ng linya ay umiiwas sa direktang silaw na nakakabulag habang nananatili kang nasa ligtas na direksyon.',
    ),
    'dd_008': LocalizedQuestionContent(
      question: 'Ano ang pinakaligtas at pinakaepektibong solusyon kapag sobrang pagod at inaantok habang nagmamaneho nang malayo?',
      options: [
        'Lakasan ang aircon at magpatugtog nang malakas',
        'Huminto nang ligtas sa rest stop o gasolinahan at umidlip ng 15 hanggang 20 minuto',
        'Uminom ng maraming energy drink at bumilis para makauwi agad',
        'Sampalin ang sariling mukha paminsan-minsan',
      ],
      explanation: 'Hindi napipigilan ng malakas na musika o pagbukas ng bintana ang biglang pagkaidlip. Tulog lamang ang tunay na lunas sa pagod.',
    ),
    'dd_009': LocalizedQuestionContent(
      question: 'Ano ang "No-Zone" kaugnay ng malalaking truck at bus?',
      options: [
        'Mga lugar kung saan bawal pumarada ang truck',
        'Malalaking blind spot sa harap, likod, at magkabilang gilid ng truck kung saan hindi ka nakikita ng drayber',
        'Ang lalagyan ng karga ng truck',
        'Mga linya sa expressway para sa kotse lamang',
      ],
      explanation: 'May malalaking blind spot ang truck na tinatawag na "No-Zone". Kung hindi mo makita ang mukha ng drayber sa kanyang side mirror, hindi ka rin niya nakikita.',
    ),
    'dd_010': LocalizedQuestionContent(
      question: 'Sa defensive driving na "SIPDE", ano ang ibig sabihin ng limang titik?',
      options: [
        'Speed, Inspect, Pass, Drive, Escape',
        'Scan, Identify, Predict, Decide, Execute',
        'Stop, Intersect, Park, Decelerate, Exit',
        'Signal, Indicate, Position, Drive, Engage',
      ],
      explanation: 'Ang SIPDE ay paraan ng pag-iisip sa defensive driving: Scan (magmasid), Identify (tukuyin ang panganib), Predict (hulaan ang posibleng mangyari), Decide (magpasya), at Execute (isagawa).',
    ),
    'dd_011': LocalizedQuestionContent(
      question: 'Anong mga hakbang ang dapat gawin ng defensive driver bago lumipat ng linya sa highway?',
      options: [
        'Bumusina, bumilis, lumipat ng linya',
        'Tingnan ang rear at side mirror, buksan ang signal, lumingon sa blind spot, saka maayos na lumipat ng linya',
        'Buksan ang hazard, ipihit ang manibela, tingnan ang salamin',
        'Mag-flash ng headlight nang dalawang beses, bumilis, sumingit',
      ],
      explanation: 'Ang ligtas na paglipat ng linya ay sumusunod sa SMOG: Signal, tingnan ang Mirrors, lumingon Over-the-shoulder sa blind spot, at Go nang maayos kapag malinis.',
    ),
    'dd_012': LocalizedQuestionContent(
      question: 'Kapag dumaraan sa baha sa lungsod, ano ang dapat gawin ng drayber para hindi masira ang sasakyan?',
      options: [
        'Bumilis para matalsik ang tubig palayo sa makina',
        'Gumamit ng mababang gear, magmaneho nang mabagal at tuloy-tuloy para hindi gumawa ng alon, at subukan ang preno pagkalabas sa tubig',
        'Patayin ang makina at magpadausdos',
        'Umatras habang dumaraan',
      ],
      explanation: 'Ang mabagal na pagmamaneho sa mababang gear ay pumipigil na pumasok ang tubig sa tambutso at air intake. Patuyuin ang preno pagkatapos.',
    ),
    'dd_013': LocalizedQuestionContent(
      question: 'Bakit mapanganib at hindi tama ang paggamit ng hazard lights habang nagmamaneho sa malakas na ulan o hamog?',
      options: [
        'Mabilis nitong inuubos ang baterya',
        'Hindi gumagana ang iyong signal light kaya hindi malalaman ng iba kung liliko ka, at mukhang nakahinto ang sasakyan mo',
        'Para lamang ito sa delivery van',
        'Pinapadilim nito ang headlight',
      ],
      explanation: 'Ang hazard lights ay para sa nakahinto o sirang sasakyan. Ang paggamit nito habang umaandar ay nakalilito sa ibang drayber at hindi nila makikita ang iyong signal.',
    ),
    'dd_014': LocalizedQuestionContent(
      question: 'Kapag nagmamaneho ng motorsiklo sa basang kalsada, anong bahagi ng kalsada ang lubhang madulas at mapanganib?',
      options: [
        'Bagong aspalto lamang',
        'Pinturang marka sa kalsada, takip ng manhole, at riles ng tren',
        'Semento sa gilid ng highway',
        'Daang graba',
      ],
      explanation: 'Halos nawawalan ng kapit ang pinturang linya, steel plate, at basang riles. Iwasan ang biglang pagpreno o paghilig sa mga ito.',
    ),
    'dd_015': LocalizedQuestionContent(
      question: 'Ano ang pangunahing sanhi ng banggaan mula sa likod (rear-end collision) sa highway?',
      options: [
        'Sirang busina',
        'Pagdikit sa sinusundan (tailgating) at hindi pagtuon sa pagmamaneho',
        'Maduming headlight',
        'Sobrang hangin sa gulong sa likod',
      ],
      explanation: 'Nangyayari ang rear-end collision dahil hindi pinapanatili ng drayber ang sapat na layo para huminto at hindi siya nakatutok sa preno ng nasa harap.',
    ),
    'vb_001': LocalizedQuestionContent(
      question: 'Sa pagsusuri bago bumiyahe, ano ang ibig sabihin ng BLOWBAGETS ng LTO?',
      options: [
        'Brakes, Lights, Oil, Water, Battery, Air, Gas, Engine, Tire, Self',
        'Battery, Lights, Oil, Water, Brakes, Air, Gas, Engine, Tire, Self',
        'Bumper, Lights, Oil, Wipers, Battery, Axle, Gear, Exhaust, Trunk, Seat',
        'Brakes, Lever, Oil, Windshield, Belts, Alternator, Gas, Emission, Transmission, Speed',
      ],
      explanation: 'Ang BLOWBAGETS ay: Battery, Lights, Oil, Water, Brakes, Air, Gas, Engine, Tire, Self. Ito ang checklist na itinataguyod ng LTO at PNP-HPG.',
    ),
    'vb_002': LocalizedQuestionContent(
      question: 'Kung biglang pumutok ang gulong habang mabilis sa highway, ano ang dapat gawin?',
      options: [
        'Diinan agad ang preno at patayin ang makina',
        'Hawakan nang mahigpit ang manibela, bitawan ang silinyador, panatilihing diretso ang sasakyan, at marahang pumreno kapag bumagal na',
        'Hilahin ang handbrake para agad huminto',
        'Ipihit agad papunta sa kanal',
      ],
      explanation: 'Ang biglang pagpreno pagkapisa ng gulong ay nagdudulot ng pagkawala ng kontrol at pagtaob. Panatilihin ang kontrol, hayaang bumagal ang sasakyan, saka tumabi nang ligtas.',
    ),
    'vb_003': LocalizedQuestionContent(
      question: 'Saan makikita ang tamang hangin ng gulong (cold tire pressure) na itinakda ng gumawa ng sasakyan?',
      options: [
        'Sa gilid ng gulong katabi ng maximum pressure',
        'Sa tire information sticker sa hamba ng pinto ng drayber at sa owner\'s manual',
        'Sa frame ng plaka',
        'Sa ilalim ng hood ng makina',
      ],
      explanation: 'Ang tamang hangin ay nakasulat sa sticker sa loob ng hamba ng pinto ng drayber. Ang numero sa gilid ng gulong ay pinakamataas na hangin lamang.',
    ),
    'vb_004': LocalizedQuestionContent(
      question: 'Ano ang dapat gawin agad kapag umilaw ang pulang oil pressure warning light habang nagmamaneho?',
      options: [
        'Ituloy ang biyahe at tingnan sa susunod na linggo',
        'Tumabi nang ligtas sa lalong madaling panahon, patayin agad ang makina, at tingnan ang langis',
        'Bumilis para mas umikot ang natitirang langis',
        'Buksan ang aircon',
      ],
      explanation: 'Ang pulang oil light ay nangangahulugang nawala ang oil pressure. Ang pagpapatakbo ng makina nang walang oil pressure ay maaaring makasira nito sa loob ng ilang segundo.',
    ),
    'vb_005': LocalizedQuestionContent(
      question: 'Ano ang pangunahing panganib ng pagbukas ng takip ng radiator habang mainit ang makina?',
      options: [
        'Mawawalan ng karga ang baterya',
        'Sisirit ang kumukulong coolant at mainit na singaw na maaaring magdulot ng malubhang paso',
        'Tatagas ang refrigerant ng aircon',
        'Agad mababasag ang radiator',
      ],
      explanation: 'May mataas na presyon ang mainit na cooling system. Ang pagbukas ng takip ay nagpapasirit ng kumukulong likido at singaw na maaaring makapaso sa mukha at kamay.',
    ),
    'vb_006': LocalizedQuestionContent(
      question: 'Ano ang "brake fade" at anong kondisyon ang kadalasang sanhi nito?',
      options: [
        'Paghina ng preno dahil sa sobrang init ng brake pad at fluid mula sa tuloy-tuloy na malakas na pagpreno pababa sa matarik na daan',
        'Tagas sa lalagyan ng wiper fluid',
        'Malamig na preno na hindi kumakapit sa umaga',
        'Pudpod na gulong sa likod',
      ],
      explanation: 'Ang brake fade ay paghina ng preno kapag sobrang uminit ang brake pad at rotor dahil sa tuloy-tuloy na pagpreno, tulad ng pababa sa mahabang daan sa bundok.',
    ),
    'vb_007': LocalizedQuestionContent(
      question: 'Ano ang pangunahing pakinabang ng Anti-lock Braking System (ABS) sa biglaang emergency na pagpreno?',
      options: [
        'Nahahati sa dalawa ang layo ng paghinto sa lahat ng kalsada',
        'Pinipigilan nitong ma-lock ang gulong kaya nakakaliko pa rin ang drayber habang malakas na pumepreno',
        'Hindi na kailangang diinan ang preno',
        'Pinipigilan ang pagkurap ng headlight',
      ],
      explanation: 'Mabilis na pinupump ng ABS ang preno para hindi ma-lock ang gulong, kaya nakakaiwas ang drayber sa sagabal habang buong lakas na pumepreno.',
    ),
    'vb_008': LocalizedQuestionContent(
      question: 'Ano ang pinakamababang legal na lalim ng tread ng gulong para sa ligtas na pagmamaneho?',
      options: [
        'Hindi bababa sa 1.6 milimetro sa pangunahing uka ng gulong',
        'Hindi bababa sa 5.0 milimetro',
        '0.5 milimetro',
        'Basta hindi lumalabas ang bakal',
      ],
      explanation: 'Pudpod at hindi na ligtas ang gulong kapag 1.6 mm na lamang ang tread, na kapantay ng wear indicator sa mga uka ng gulong.',
    ),
    'vb_009': LocalizedQuestionContent(
      question: 'Paano dapat tingnan ang langis ng makina gamit ang dipstick?',
      options: [
        'Habang umaandar ang makina sa mataas na RPM',
        'Pumarada sa patag, siguraduhing patay at medyo lumamig na ang makina, hugutin ang dipstick, punasan, ibalik nang buo, at tingnan kung nasa pagitan ng Min at Max',
        'Buhusan ng langis hanggang umapaw',
        'Tingnan lamang kapag umilaw ang oil light',
      ],
      explanation: 'Para tumpak ang sukat, dapat nakaparada sa patag at patay ang makina para bumaba muna ang langis bago punasan at tingnan ang dipstick.',
    ),
    'vb_010': LocalizedQuestionContent(
      question: 'Kung umilaw ang battery/alternator warning light habang nagmamaneho, ano ang ibig sabihin nito?',
      options: [
        'Puno ang karga ng baterya',
        'Sira ang charging system at baterya na lamang ang nagpapaandar sa sasakyan',
        'Pundido ang isang headlight',
        'Tuloy-tuloy na umiikot ang starter',
      ],
      explanation: 'Ang battery light ay nangangahulugang hindi na kinakargahan ng alternator ang baterya. Aandar lamang ang sasakyan hanggang maubos ang karga ng baterya.',
    ),
    'sf_002': LocalizedQuestionContent(
      question: 'Ayon sa batas, ano ang Early Warning Device (EWD) at gaano kalayo ito dapat ilagay kapag tumirik ang sasakyan?',
      options: [
        'Isang pulang bandila sa bubong ng sasakyan',
        'Hindi bababa sa isang pares ng reflectorized na tatsulok na inilalagay hindi bababa sa 4 na metro sa likod ng sasakyan',
        'Flashlight na hawak sa labas ng bintana',
        'Sanga ng puno 1 metro sa likod ng trunk',
      ],
      explanation: 'Dapat may dalang Early Warning Device ang sasakyan, na reflectorized na tatsulok, at ilalagay ito hindi bababa sa 4 na metro sa likod ng sirang sasakyan.',
    ),
    'sf_004': LocalizedQuestionContent(
      question: 'Sa ilalim ng RA 8750, ilang taon ang mga batang mahigpit na bawal umupo sa harapang upuan ng anumang sasakyan?',
      options: [
        'Anim (6) na taon pababa',
        'Sampung (10) taon pababa',
        'Labindalawang (12) taon pababa',
        'Dalawang (2) taon pababa',
      ],
      explanation: 'Ipinagbabawal ng Seksyon 5 ng RA 8750 ang mga sanggol at batang 6 na taon pababa na umupo sa harapang upuan ng sasakyang umaandar.',
    ),
    'sf_005': LocalizedQuestionContent(
      question: 'Sa ilalim ng RA 11229 (Child Safety in Motor Vehicles Act), ano ang sapilitan kapag may sakay na batang 12 taon pababa sa pribadong sasakyan?',
      options: [
        'Dapat nakakandong ang bata sa adulto sa harap',
        'Dapat nakakabit ang bata sa sertipikadong Child Restraint System (CRS) na angkop sa edad, taas, at timbang',
        'Maaaring nakatayo ang bata sa likod',
        'Helmet ng bisikleta lamang ang kailangan',
      ],
      explanation: 'Inaatas ng RA 11229 ang paggamit ng sertipikadong Child Restraint System (car seat) na angkop sa edad para sa batang 12 taon pababa sa pribadong sasakyan.',
    ),
    'sf_006': LocalizedQuestionContent(
      question: 'Sa ilalim ng RA 11229, sa anong taas maaaring hindi na gumamit ng child restraint system ang batang 12 taon pababa at gumamit na ng karaniwang seat belt?',
      options: [
        'Hindi bababa sa 120 cm (3\'11")',
        'Hindi bababa sa 150 cm (4\'11") basta kasya nang maayos ang seat belt',
        'Hindi bababa sa 175 cm (5\'9")',
        'Walang eksepsiyon sa taas',
      ],
      explanation: 'Sa ilalim ng RA 11229, ang batang hindi bababa sa 150 cm ang taas ay maaaring gumamit ng karaniwang seat belt kung maayos itong nakalapat sa dibdib at kandungan.',
    ),
    'sf_007': LocalizedQuestionContent(
      question: 'Sa ilalim ng RA 10054 (Motorcycle Helmet Act), anong marka ng sertipikasyon ang dapat nakalagay sa aprubadong helmet?',
      options: [
        'ISO 9001 sticker lamang',
        'Philippine Standard (PS) mark o Import Commodity Clearance (ICC) sticker',
        'DTI Fair Trade stamp lamang',
        'Serial number ng gumawa lamang',
      ],
      explanation: 'Inaatas ng RA 10054 na ang lahat ng rider at angkas ay magsuot ng standard na helmet na may PS mark o ICC sticker mula sa DTI.',
    ),
    'sf_008': LocalizedQuestionContent(
      question: 'Sa ilalim ng RA 10666 (Children\'s Safety on Motorcycles Act), anong tatlong kondisyon ang dapat matugunan LAHAT para makaangkas ang bata sa motorsiklo?',
      options: [
        'May helmet ng bisikleta, may hawak na cellphone, at nakaupo sa harap ng drayber',
        'Abot ng paa ng bata ang foot pegs, kaya ng braso niyang yakapin ang baywang ng drayber, at may suot na aprubadong helmet',
        'Hindi bababa sa 5 taon at nakaupo sa pagitan ng dalawang adulto',
        'Hindi bababa sa 20 kg kahit hindi abot ang tapakan',
      ],
      explanation: 'Pinapayagan ng RA 10666 ang batang angkas lamang kung abot ng paa niya ang foot pegs, kaya niyang yakapin ang baywang ng drayber, at may suot na sertipikadong helmet.',
    ),
    'sf_009': LocalizedQuestionContent(
      question: 'Bakit lubhang mapanganib ilagay ang rear-facing na car seat ng sanggol sa harapang upuan na may aktibong airbag?',
      options: [
        'Hinaharangan nito ang tanaw ng drayber sa kanang salamin',
        'Tatamaan ng sumabog na airbag ang likod ng car seat nang napakalakas, na maaaring magdulot ng nakamamatay na pinsala sa ulo o leeg',
        'Uubusin nito ang baterya',
        'Magagasgas nito ang dashboard',
      ],
      explanation: 'Bumubukas ang airbag sa bilis na higit 200 km/h. Kapag tinamaan nito ang likod ng rear-facing na car seat, maaaring magtamo ang sanggol ng nakamamatay na pinsala sa ulo.',
    ),
    'sf_010': LocalizedQuestionContent(
      question: 'Ano ang pambansang emergency hotline sa Pilipinas para mag-report ng aksidente sa kalsada, sunog, at medical emergency?',
      options: [
        '117',
        '911',
        '8888',
        '143',
      ],
      explanation: 'Itinalaga ng Executive Order No. 56 ang "911" bilang opisyal na pambansang emergency hotline para sa pulis, medikal, bumbero, at rescue.',
    ),
    'sf_011': LocalizedQuestionContent(
      question: 'Ayon sa LTO, anong sapin sa paa ang mahigpit na bawal sa rider ng motorsiklo sa pampublikong kalsada?',
      options: [
        'Makapal na leather riding boots',
        'Tsinelas, sandalyas, flip-flops, o nakapaa',
        'Rubber sneakers na may sintas',
        'Steel-toed na bota',
      ],
      explanation: 'Mahigpit na ipinagbabawal ng LTO ang pagmamaneho ng motorsiklo nang naka-tsinelas, sandalyas, o nakapaa. Dapat saradong sapatos na pumoprotekta sa paa at bukung-bukong.',
    ),
    'sf_012': LocalizedQuestionContent(
      question: 'Ano ang tamang puwesto ng 3-point seat belt sa katawan ng adulto?',
      options: [
        'Shoulder belt sa likod, lap belt sa itaas ng tiyan',
        'Shoulder belt sa balikat at gitna ng dibdib; lap belt mababa at mahigpit sa balakang',
        'Shoulder belt sa ilalim ng kilikili; lap belt maluwag sa hita',
        'Mahigpit ang belt sa lalamunan',
      ],
      explanation: 'Dapat nakalapat ang seat belt sa matitibay na buto: sa balikat at dibdib ang shoulder strap, at sa balakang ang lap strap para hindi mapinsala ang laman-loob.',
    ),
    'sf_013': LocalizedQuestionContent(
      question: 'Kung may nakita kang usok o apoy mula sa ilalim ng hood habang nagmamaneho, ano ang tamang gawin?',
      options: [
        'Bumilis para mapatay ng hangin ang apoy',
        'Tumabi agad, patayin ang makina, ilayo ang lahat ng sakay sa sasakyan, at tumawag sa 911',
        'Buksan agad ang hood gamit ang kamay at buhusan ng tubig',
        'Manatili sa loob na nakasara ang bintana',
      ],
      explanation: 'Tumabi nang ligtas, patayin ang makina para tumigil ang daloy ng gasolina, ilayo ang mga pasahero, at tumawag sa emergency. Ang pagbukas ng hood ay nagbibigay ng hangin sa apoy.',
    ),
    'sf_014': LocalizedQuestionContent(
      question: 'Bakit dapat nakatali nang maayos ang mabibigat na karga at bagahe sa loob ng kotse?',
      options: [
        'Para hindi mag-ingay ang karga',
        'Sa biglang banggaan o pagtaob, nagiging mapanganib na lumilipad na bagay ang hindi nakataling gamit na maaaring tumama sa sakay',
        'Para nakahanay ang sasakyan sa GPS',
        'Para hindi gumalaw ang timbang sa mabagal na pagparada',
      ],
      explanation: 'Sa banggaan sa 50 km/h, ang hindi nakataling bagay ay tumatama nang 30 hanggang 50 beses ng bigat nito, na maaaring makapinsala nang malubha sa pasahero.',
    ),
    'sf_015': LocalizedQuestionContent(
      question: 'Sa ilalim ng RA 10054, kailangan bang magsuot ng aprubadong helmet ang rider kahit malapit lamang sa loob ng subdibisyon o barangay?',
      options: [
        'Hindi, sa expressway at highway lamang kailangan ang helmet',
        'Oo, sapilitan ang helmet sa lahat ng rider sa lahat ng pampublikong kalsada sa buong bansa nang walang eksepsiyon',
        'Hindi, opsyonal ang helmet kapag mabagal sa 20 km/h',
        'Ang drayber lamang ang kailangan ng helmet sa residential na lugar',
      ],
      explanation: 'Malinaw na saklaw ng Seksyon 3 ng RA 10054 ang lahat ng rider at angkas sa lahat ng kalsada, kalye, highway, at residential na daan sa buong Pilipinas.',
    ),
    'ex_001': LocalizedQuestionContent(
      question: 'Ayon sa patakaran sa toll expressway, ano ang pinakamababang bilis sa expressway sa normal na kondisyon?',
      options: [
        '40 km/h',
        '60 km/h',
        '80 km/h',
        '50 km/h',
      ],
      explanation: 'Ang pinakamababang bilis sa mga expressway sa Pilipinas (tulad ng NLEX, SLEX, SCTEX, TPLEX, at CALAX) ay 60 km/h para hindi maging panganib ang mababagal na sasakyan.',
    ),
    'ex_002': LocalizedQuestionContent(
      question: 'Ano ang pinakamataas na legal na bilis para sa kotse at motorsiklo sa karamihan ng toll expressway sa Pilipinas?',
      options: [
        '80 km/h',
        '100 km/h',
        '120 km/h',
        '140 km/h',
      ],
      explanation: 'Ang pinakamataas na bilis para sa kotse at malalaking motorsiklo sa karaniwang toll expressway ay 100 km/h (80 km/h sa elevated na Skyway).',
    ),
    'ex_003': LocalizedQuestionContent(
      question: 'Ayon sa disiplina sa linya ng expressway ("Keep Right Except to Pass"), ano ang layunin ng pinakakaliwang linya (Lane 1)?',
      options: [
        'Tuloy-tuloy na mabilis na linya para sa sports car',
        'Para lamang sa pag-overtake; dapat bumalik sa gitna o kanang linya pagkatapos mag-overtake',
        'Linya para sa malalaking truck at bus',
        'Emergency parking',
      ],
      explanation: 'Ang pinakakaliwang linya ng expressway ay para lamang sa pag-overtake. Paglabag ang pananatili rito nang hindi nag-o-overtake.',
    ),
    'ex_004': LocalizedQuestionContent(
      question: 'Ayon sa DOTr at Toll Regulatory Board, ano ang pinakamababang laki ng makina ng motorsiklo na pinapayagan sa toll expressway?',
      options: [
        'Hindi bababa sa 150cc',
        'Hindi bababa sa 250cc',
        'Hindi bababa sa 400cc',
        'Hindi bababa sa 600cc',
      ],
      explanation: 'Ang mga motorsiklong hindi bababa sa 400cc lamang ang legal na pinapayagang pumasok at tumakbo sa toll expressway sa Pilipinas.',
    ),
    'ex_005': LocalizedQuestionContent(
      question: 'Ano ang tama at legal na gawin kung nalampasan mo ang iyong exit sa toll expressway?',
      options: [
        'Huminto, umatras sa shoulder hanggang sa exit na nalampasan',
        'Ituloy hanggang sa susunod na exit, lumabas nang ligtas, at bumalik gamit ang legal na daan',
        'Mag-U-turn sa damuhan ng median',
        'Pumarada sa kaliwang shoulder at tumawag sa tollway para paatrasin ka',
      ],
      explanation: 'Mahigpit na bawal ang paghinto, pag-atras, o pagtawid sa median sa expressway dahil nagdudulot ito ng malubhang aksidente. Tumuloy sa susunod na exit.',
    ),
  };
}

/// Helper extension on QuestionModel providing seamless access to localized content.
/// If languageCode is 'fil' and a reviewed translation exists, returns the Filipino version.
/// Otherwise, gracefully falls back to canonical English content.
extension LocalizedQuestionModel on QuestionModel {
  String getLocalizedQuestion(String languageCode) {
    if (languageCode == 'fil') {
      final fil = QuestionsFilipinoData.translations[id];
      if (fil != null && fil.question.trim().isNotEmpty) {
        return fil.question;
      }
    }
    return question;
  }

  List<String> getLocalizedOptions(String languageCode) {
    if (languageCode == 'fil') {
      final fil = QuestionsFilipinoData.translations[id];
      if (fil != null && fil.options.length == 4) {
        return fil.options;
      }
    }
    return options;
  }

  String getLocalizedExplanation(String languageCode) {
    if (languageCode == 'fil') {
      final fil = QuestionsFilipinoData.translations[id];
      if (fil != null && fil.explanation.trim().isNotEmpty) {
        return fil.explanation;
      }
    }
    return explanation;
  }
}
