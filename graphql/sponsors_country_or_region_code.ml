(** The enum [SponsorsCountryOrRegionCode].

Represents countries or regions for billing and residence for a GitHub Sponsors profile.

{ul
 {- [`AF]: Afghanistan}
 {- [`AX]: Åland}
 {- [`AL]: Albania}
 {- [`DZ]: Algeria}
 {- [`AS]: American Samoa}
 {- [`AD]: Andorra}
 {- [`AO]: Angola}
 {- [`AI]: Anguilla}
 {- [`AQ]: Antarctica}
 {- [`AG]: Antigua and Barbuda}
 {- [`AR]: Argentina}
 {- [`AM]: Armenia}
 {- [`AW]: Aruba}
 {- [`AU]: Australia}
 {- [`AT]: Austria}
 {- [`AZ]: Azerbaijan}
 {- [`BS]: Bahamas}
 {- [`BH]: Bahrain}
 {- [`BD]: Bangladesh}
 {- [`BB]: Barbados}
 {- [`BY]: Belarus}
 {- [`BE]: Belgium}
 {- [`BZ]: Belize}
 {- [`BJ]: Benin}
 {- [`BM]: Bermuda}
 {- [`BT]: Bhutan}
 {- [`BO]: Bolivia}
 {- [`BQ]: Bonaire, Sint Eustatius and Saba}
 {- [`BA]: Bosnia and Herzegovina}
 {- [`BW]: Botswana}
 {- [`BV]: Bouvet Island}
 {- [`BR]: Brazil}
 {- [`IO]: British Indian Ocean Territory}
 {- [`BN]: Brunei Darussalam}
 {- [`BG]: Bulgaria}
 {- [`BF]: Burkina Faso}
 {- [`BI]: Burundi}
 {- [`KH]: Cambodia}
 {- [`CM]: Cameroon}
 {- [`CA]: Canada}
 {- [`CV]: Cape Verde}
 {- [`KY]: Cayman Islands}
 {- [`CF]: Central African Republic}
 {- [`TD]: Chad}
 {- [`CL]: Chile}
 {- [`CN]: China}
 {- [`CX]: Christmas Island}
 {- [`CC]: Cocos (Keeling) Islands}
 {- [`CO]: Colombia}
 {- [`KM]: Comoros}
 {- [`CG]: Congo (Brazzaville)}
 {- [`CD]: Congo (Kinshasa)}
 {- [`CK]: Cook Islands}
 {- [`CR]: Costa Rica}
 {- [`CI]: Côte d'Ivoire}
 {- [`HR]: Croatia}
 {- [`CW]: Curaçao}
 {- [`CY]: Cyprus}
 {- [`CZ]: Czech Republic}
 {- [`DK]: Denmark}
 {- [`DJ]: Djibouti}
 {- [`DM]: Dominica}
 {- [`DO]: Dominican Republic}
 {- [`EC]: Ecuador}
 {- [`EG]: Egypt}
 {- [`SV]: El Salvador}
 {- [`GQ]: Equatorial Guinea}
 {- [`ER]: Eritrea}
 {- [`EE]: Estonia}
 {- [`ET]: Ethiopia}
 {- [`FK]: Falkland Islands}
 {- [`FO]: Faroe Islands}
 {- [`FJ]: Fiji}
 {- [`FI]: Finland}
 {- [`FR]: France}
 {- [`GF]: French Guiana}
 {- [`PF]: French Polynesia}
 {- [`TF]: French Southern Lands}
 {- [`GA]: Gabon}
 {- [`GM]: Gambia}
 {- [`GE]: Georgia}
 {- [`DE]: Germany}
 {- [`GH]: Ghana}
 {- [`GI]: Gibraltar}
 {- [`GR]: Greece}
 {- [`GL]: Greenland}
 {- [`GD]: Grenada}
 {- [`GP]: Guadeloupe}
 {- [`GU]: Guam}
 {- [`GT]: Guatemala}
 {- [`GG]: Guernsey}
 {- [`GN]: Guinea}
 {- [`GW]: Guinea-Bissau}
 {- [`GY]: Guyana}
 {- [`HT]: Haiti}
 {- [`HM]: Heard and McDonald Islands}
 {- [`HN]: Honduras}
 {- [`HK]: Hong Kong}
 {- [`HU]: Hungary}
 {- [`IS]: Iceland}
 {- [`IN]: India}
 {- [`ID]: Indonesia}
 {- [`IR]: Iran}
 {- [`IQ]: Iraq}
 {- [`IE]: Ireland}
 {- [`IM]: Isle of Man}
 {- [`IL]: Israel}
 {- [`IT]: Italy}
 {- [`JM]: Jamaica}
 {- [`JP]: Japan}
 {- [`JE]: Jersey}
 {- [`JO]: Jordan}
 {- [`KZ]: Kazakhstan}
 {- [`KE]: Kenya}
 {- [`KI]: Kiribati}
 {- [`KR]: Korea, South}
 {- [`KW]: Kuwait}
 {- [`KG]: Kyrgyzstan}
 {- [`LA]: Laos}
 {- [`LV]: Latvia}
 {- [`LB]: Lebanon}
 {- [`LS]: Lesotho}
 {- [`LR]: Liberia}
 {- [`LY]: Libya}
 {- [`LI]: Liechtenstein}
 {- [`LT]: Lithuania}
 {- [`LU]: Luxembourg}
 {- [`MO]: Macau}
 {- [`MK]: Macedonia}
 {- [`MG]: Madagascar}
 {- [`MW]: Malawi}
 {- [`MY]: Malaysia}
 {- [`MV]: Maldives}
 {- [`ML]: Mali}
 {- [`MT]: Malta}
 {- [`MH]: Marshall Islands}
 {- [`MQ]: Martinique}
 {- [`MR]: Mauritania}
 {- [`MU]: Mauritius}
 {- [`YT]: Mayotte}
 {- [`MX]: Mexico}
 {- [`FM]: Micronesia}
 {- [`MD]: Moldova}
 {- [`MC]: Monaco}
 {- [`MN]: Mongolia}
 {- [`ME]: Montenegro}
 {- [`MS]: Montserrat}
 {- [`MA]: Morocco}
 {- [`MZ]: Mozambique}
 {- [`MM]: Myanmar}
 {- [`NA]: Namibia}
 {- [`NR]: Nauru}
 {- [`NP]: Nepal}
 {- [`NL]: Netherlands}
 {- [`NC]: New Caledonia}
 {- [`NZ]: New Zealand}
 {- [`NI]: Nicaragua}
 {- [`NE]: Niger}
 {- [`NG]: Nigeria}
 {- [`NU]: Niue}
 {- [`NF]: Norfolk Island}
 {- [`MP]: Northern Mariana Islands}
 {- [`NO]: Norway}
 {- [`OM]: Oman}
 {- [`PK]: Pakistan}
 {- [`PW]: Palau}
 {- [`PS]: Palestine}
 {- [`PA]: Panama}
 {- [`PG]: Papua New Guinea}
 {- [`PY]: Paraguay}
 {- [`PE]: Peru}
 {- [`PH]: Philippines}
 {- [`PN]: Pitcairn}
 {- [`PL]: Poland}
 {- [`PT]: Portugal}
 {- [`PR]: Puerto Rico}
 {- [`QA]: Qatar}
 {- [`RE]: Reunion}
 {- [`RO]: Romania}
 {- [`RU]: Russian Federation}
 {- [`RW]: Rwanda}
 {- [`BL]: Saint Barthélemy}
 {- [`SH]: Saint Helena}
 {- [`KN]: Saint Kitts and Nevis}
 {- [`LC]: Saint Lucia}
 {- [`MF]: Saint Martin (French part)}
 {- [`PM]: Saint Pierre and Miquelon}
 {- [`VC]: Saint Vincent and the Grenadines}
 {- [`WS]: Samoa}
 {- [`SM]: San Marino}
 {- [`ST]: Sao Tome and Principe}
 {- [`SA]: Saudi Arabia}
 {- [`SN]: Senegal}
 {- [`RS]: Serbia}
 {- [`SC]: Seychelles}
 {- [`SL]: Sierra Leone}
 {- [`SG]: Singapore}
 {- [`SX]: Sint Maarten (Dutch part)}
 {- [`SK]: Slovakia}
 {- [`SI]: Slovenia}
 {- [`SB]: Solomon Islands}
 {- [`SO]: Somalia}
 {- [`ZA]: South Africa}
 {- [`GS]: South Georgia and South Sandwich Islands}
 {- [`SS]: South Sudan}
 {- [`ES]: Spain}
 {- [`LK]: Sri Lanka}
 {- [`SD]: Sudan}
 {- [`SR]: Suriname}
 {- [`SJ]: Svalbard and Jan Mayen Islands}
 {- [`SZ]: Swaziland}
 {- [`SE]: Sweden}
 {- [`CH]: Switzerland}
 {- [`SY]: Syria}
 {- [`TW]: Taiwan}
 {- [`TJ]: Tajikistan}
 {- [`TZ]: Tanzania}
 {- [`TH]: Thailand}
 {- [`TL]: Timor-Leste}
 {- [`TG]: Togo}
 {- [`TK]: Tokelau}
 {- [`TO]: Tonga}
 {- [`TT]: Trinidad and Tobago}
 {- [`TN]: Tunisia}
 {- [`TR]: Türkiye}
 {- [`TM]: Turkmenistan}
 {- [`TC]: Turks and Caicos Islands}
 {- [`TV]: Tuvalu}
 {- [`UG]: Uganda}
 {- [`UA]: Ukraine}
 {- [`AE]: United Arab Emirates}
 {- [`GB]: United Kingdom}
 {- [`UM]: United States Minor Outlying Islands}
 {- [`US]: United States of America}
 {- [`UY]: Uruguay}
 {- [`UZ]: Uzbekistan}
 {- [`VU]: Vanuatu}
 {- [`VA]: Vatican City}
 {- [`VE]: Venezuela}
 {- [`VN]: Vietnam}
 {- [`VG]: Virgin Islands, British}
 {- [`VI]: Virgin Islands, U.S.}
 {- [`WF]: Wallis and Futuna Islands}
 {- [`EH]: Western Sahara}
 {- [`YE]: Yemen}
 {- [`ZM]: Zambia}
 {- [`ZW]: Zimbabwe}} *)

type t = Types.sponsors_country_or_region_code

let to_string : t -> string = function
  | `AF -> "AF"
  | `AX -> "AX"
  | `AL -> "AL"
  | `DZ -> "DZ"
  | `AS -> "AS"
  | `AD -> "AD"
  | `AO -> "AO"
  | `AI -> "AI"
  | `AQ -> "AQ"
  | `AG -> "AG"
  | `AR -> "AR"
  | `AM -> "AM"
  | `AW -> "AW"
  | `AU -> "AU"
  | `AT -> "AT"
  | `AZ -> "AZ"
  | `BS -> "BS"
  | `BH -> "BH"
  | `BD -> "BD"
  | `BB -> "BB"
  | `BY -> "BY"
  | `BE -> "BE"
  | `BZ -> "BZ"
  | `BJ -> "BJ"
  | `BM -> "BM"
  | `BT -> "BT"
  | `BO -> "BO"
  | `BQ -> "BQ"
  | `BA -> "BA"
  | `BW -> "BW"
  | `BV -> "BV"
  | `BR -> "BR"
  | `IO -> "IO"
  | `BN -> "BN"
  | `BG -> "BG"
  | `BF -> "BF"
  | `BI -> "BI"
  | `KH -> "KH"
  | `CM -> "CM"
  | `CA -> "CA"
  | `CV -> "CV"
  | `KY -> "KY"
  | `CF -> "CF"
  | `TD -> "TD"
  | `CL -> "CL"
  | `CN -> "CN"
  | `CX -> "CX"
  | `CC -> "CC"
  | `CO -> "CO"
  | `KM -> "KM"
  | `CG -> "CG"
  | `CD -> "CD"
  | `CK -> "CK"
  | `CR -> "CR"
  | `CI -> "CI"
  | `HR -> "HR"
  | `CW -> "CW"
  | `CY -> "CY"
  | `CZ -> "CZ"
  | `DK -> "DK"
  | `DJ -> "DJ"
  | `DM -> "DM"
  | `DO -> "DO"
  | `EC -> "EC"
  | `EG -> "EG"
  | `SV -> "SV"
  | `GQ -> "GQ"
  | `ER -> "ER"
  | `EE -> "EE"
  | `ET -> "ET"
  | `FK -> "FK"
  | `FO -> "FO"
  | `FJ -> "FJ"
  | `FI -> "FI"
  | `FR -> "FR"
  | `GF -> "GF"
  | `PF -> "PF"
  | `TF -> "TF"
  | `GA -> "GA"
  | `GM -> "GM"
  | `GE -> "GE"
  | `DE -> "DE"
  | `GH -> "GH"
  | `GI -> "GI"
  | `GR -> "GR"
  | `GL -> "GL"
  | `GD -> "GD"
  | `GP -> "GP"
  | `GU -> "GU"
  | `GT -> "GT"
  | `GG -> "GG"
  | `GN -> "GN"
  | `GW -> "GW"
  | `GY -> "GY"
  | `HT -> "HT"
  | `HM -> "HM"
  | `HN -> "HN"
  | `HK -> "HK"
  | `HU -> "HU"
  | `IS -> "IS"
  | `IN -> "IN"
  | `ID -> "ID"
  | `IR -> "IR"
  | `IQ -> "IQ"
  | `IE -> "IE"
  | `IM -> "IM"
  | `IL -> "IL"
  | `IT -> "IT"
  | `JM -> "JM"
  | `JP -> "JP"
  | `JE -> "JE"
  | `JO -> "JO"
  | `KZ -> "KZ"
  | `KE -> "KE"
  | `KI -> "KI"
  | `KR -> "KR"
  | `KW -> "KW"
  | `KG -> "KG"
  | `LA -> "LA"
  | `LV -> "LV"
  | `LB -> "LB"
  | `LS -> "LS"
  | `LR -> "LR"
  | `LY -> "LY"
  | `LI -> "LI"
  | `LT -> "LT"
  | `LU -> "LU"
  | `MO -> "MO"
  | `MK -> "MK"
  | `MG -> "MG"
  | `MW -> "MW"
  | `MY -> "MY"
  | `MV -> "MV"
  | `ML -> "ML"
  | `MT -> "MT"
  | `MH -> "MH"
  | `MQ -> "MQ"
  | `MR -> "MR"
  | `MU -> "MU"
  | `YT -> "YT"
  | `MX -> "MX"
  | `FM -> "FM"
  | `MD -> "MD"
  | `MC -> "MC"
  | `MN -> "MN"
  | `ME -> "ME"
  | `MS -> "MS"
  | `MA -> "MA"
  | `MZ -> "MZ"
  | `MM -> "MM"
  | `NA -> "NA"
  | `NR -> "NR"
  | `NP -> "NP"
  | `NL -> "NL"
  | `NC -> "NC"
  | `NZ -> "NZ"
  | `NI -> "NI"
  | `NE -> "NE"
  | `NG -> "NG"
  | `NU -> "NU"
  | `NF -> "NF"
  | `MP -> "MP"
  | `NO -> "NO"
  | `OM -> "OM"
  | `PK -> "PK"
  | `PW -> "PW"
  | `PS -> "PS"
  | `PA -> "PA"
  | `PG -> "PG"
  | `PY -> "PY"
  | `PE -> "PE"
  | `PH -> "PH"
  | `PN -> "PN"
  | `PL -> "PL"
  | `PT -> "PT"
  | `PR -> "PR"
  | `QA -> "QA"
  | `RE -> "RE"
  | `RO -> "RO"
  | `RU -> "RU"
  | `RW -> "RW"
  | `BL -> "BL"
  | `SH -> "SH"
  | `KN -> "KN"
  | `LC -> "LC"
  | `MF -> "MF"
  | `PM -> "PM"
  | `VC -> "VC"
  | `WS -> "WS"
  | `SM -> "SM"
  | `ST -> "ST"
  | `SA -> "SA"
  | `SN -> "SN"
  | `RS -> "RS"
  | `SC -> "SC"
  | `SL -> "SL"
  | `SG -> "SG"
  | `SX -> "SX"
  | `SK -> "SK"
  | `SI -> "SI"
  | `SB -> "SB"
  | `SO -> "SO"
  | `ZA -> "ZA"
  | `GS -> "GS"
  | `SS -> "SS"
  | `ES -> "ES"
  | `LK -> "LK"
  | `SD -> "SD"
  | `SR -> "SR"
  | `SJ -> "SJ"
  | `SZ -> "SZ"
  | `SE -> "SE"
  | `CH -> "CH"
  | `SY -> "SY"
  | `TW -> "TW"
  | `TJ -> "TJ"
  | `TZ -> "TZ"
  | `TH -> "TH"
  | `TL -> "TL"
  | `TG -> "TG"
  | `TK -> "TK"
  | `TO -> "TO"
  | `TT -> "TT"
  | `TN -> "TN"
  | `TR -> "TR"
  | `TM -> "TM"
  | `TC -> "TC"
  | `TV -> "TV"
  | `UG -> "UG"
  | `UA -> "UA"
  | `AE -> "AE"
  | `GB -> "GB"
  | `UM -> "UM"
  | `US -> "US"
  | `UY -> "UY"
  | `UZ -> "UZ"
  | `VU -> "VU"
  | `VA -> "VA"
  | `VE -> "VE"
  | `VN -> "VN"
  | `VG -> "VG"
  | `VI -> "VI"
  | `WF -> "WF"
  | `EH -> "EH"
  | `YE -> "YE"
  | `ZM -> "ZM"
  | `ZW -> "ZW"
  | `Unknown s -> s

let of_string : string -> t = function
  | "AF" -> `AF
  | "AX" -> `AX
  | "AL" -> `AL
  | "DZ" -> `DZ
  | "AS" -> `AS
  | "AD" -> `AD
  | "AO" -> `AO
  | "AI" -> `AI
  | "AQ" -> `AQ
  | "AG" -> `AG
  | "AR" -> `AR
  | "AM" -> `AM
  | "AW" -> `AW
  | "AU" -> `AU
  | "AT" -> `AT
  | "AZ" -> `AZ
  | "BS" -> `BS
  | "BH" -> `BH
  | "BD" -> `BD
  | "BB" -> `BB
  | "BY" -> `BY
  | "BE" -> `BE
  | "BZ" -> `BZ
  | "BJ" -> `BJ
  | "BM" -> `BM
  | "BT" -> `BT
  | "BO" -> `BO
  | "BQ" -> `BQ
  | "BA" -> `BA
  | "BW" -> `BW
  | "BV" -> `BV
  | "BR" -> `BR
  | "IO" -> `IO
  | "BN" -> `BN
  | "BG" -> `BG
  | "BF" -> `BF
  | "BI" -> `BI
  | "KH" -> `KH
  | "CM" -> `CM
  | "CA" -> `CA
  | "CV" -> `CV
  | "KY" -> `KY
  | "CF" -> `CF
  | "TD" -> `TD
  | "CL" -> `CL
  | "CN" -> `CN
  | "CX" -> `CX
  | "CC" -> `CC
  | "CO" -> `CO
  | "KM" -> `KM
  | "CG" -> `CG
  | "CD" -> `CD
  | "CK" -> `CK
  | "CR" -> `CR
  | "CI" -> `CI
  | "HR" -> `HR
  | "CW" -> `CW
  | "CY" -> `CY
  | "CZ" -> `CZ
  | "DK" -> `DK
  | "DJ" -> `DJ
  | "DM" -> `DM
  | "DO" -> `DO
  | "EC" -> `EC
  | "EG" -> `EG
  | "SV" -> `SV
  | "GQ" -> `GQ
  | "ER" -> `ER
  | "EE" -> `EE
  | "ET" -> `ET
  | "FK" -> `FK
  | "FO" -> `FO
  | "FJ" -> `FJ
  | "FI" -> `FI
  | "FR" -> `FR
  | "GF" -> `GF
  | "PF" -> `PF
  | "TF" -> `TF
  | "GA" -> `GA
  | "GM" -> `GM
  | "GE" -> `GE
  | "DE" -> `DE
  | "GH" -> `GH
  | "GI" -> `GI
  | "GR" -> `GR
  | "GL" -> `GL
  | "GD" -> `GD
  | "GP" -> `GP
  | "GU" -> `GU
  | "GT" -> `GT
  | "GG" -> `GG
  | "GN" -> `GN
  | "GW" -> `GW
  | "GY" -> `GY
  | "HT" -> `HT
  | "HM" -> `HM
  | "HN" -> `HN
  | "HK" -> `HK
  | "HU" -> `HU
  | "IS" -> `IS
  | "IN" -> `IN
  | "ID" -> `ID
  | "IR" -> `IR
  | "IQ" -> `IQ
  | "IE" -> `IE
  | "IM" -> `IM
  | "IL" -> `IL
  | "IT" -> `IT
  | "JM" -> `JM
  | "JP" -> `JP
  | "JE" -> `JE
  | "JO" -> `JO
  | "KZ" -> `KZ
  | "KE" -> `KE
  | "KI" -> `KI
  | "KR" -> `KR
  | "KW" -> `KW
  | "KG" -> `KG
  | "LA" -> `LA
  | "LV" -> `LV
  | "LB" -> `LB
  | "LS" -> `LS
  | "LR" -> `LR
  | "LY" -> `LY
  | "LI" -> `LI
  | "LT" -> `LT
  | "LU" -> `LU
  | "MO" -> `MO
  | "MK" -> `MK
  | "MG" -> `MG
  | "MW" -> `MW
  | "MY" -> `MY
  | "MV" -> `MV
  | "ML" -> `ML
  | "MT" -> `MT
  | "MH" -> `MH
  | "MQ" -> `MQ
  | "MR" -> `MR
  | "MU" -> `MU
  | "YT" -> `YT
  | "MX" -> `MX
  | "FM" -> `FM
  | "MD" -> `MD
  | "MC" -> `MC
  | "MN" -> `MN
  | "ME" -> `ME
  | "MS" -> `MS
  | "MA" -> `MA
  | "MZ" -> `MZ
  | "MM" -> `MM
  | "NA" -> `NA
  | "NR" -> `NR
  | "NP" -> `NP
  | "NL" -> `NL
  | "NC" -> `NC
  | "NZ" -> `NZ
  | "NI" -> `NI
  | "NE" -> `NE
  | "NG" -> `NG
  | "NU" -> `NU
  | "NF" -> `NF
  | "MP" -> `MP
  | "NO" -> `NO
  | "OM" -> `OM
  | "PK" -> `PK
  | "PW" -> `PW
  | "PS" -> `PS
  | "PA" -> `PA
  | "PG" -> `PG
  | "PY" -> `PY
  | "PE" -> `PE
  | "PH" -> `PH
  | "PN" -> `PN
  | "PL" -> `PL
  | "PT" -> `PT
  | "PR" -> `PR
  | "QA" -> `QA
  | "RE" -> `RE
  | "RO" -> `RO
  | "RU" -> `RU
  | "RW" -> `RW
  | "BL" -> `BL
  | "SH" -> `SH
  | "KN" -> `KN
  | "LC" -> `LC
  | "MF" -> `MF
  | "PM" -> `PM
  | "VC" -> `VC
  | "WS" -> `WS
  | "SM" -> `SM
  | "ST" -> `ST
  | "SA" -> `SA
  | "SN" -> `SN
  | "RS" -> `RS
  | "SC" -> `SC
  | "SL" -> `SL
  | "SG" -> `SG
  | "SX" -> `SX
  | "SK" -> `SK
  | "SI" -> `SI
  | "SB" -> `SB
  | "SO" -> `SO
  | "ZA" -> `ZA
  | "GS" -> `GS
  | "SS" -> `SS
  | "ES" -> `ES
  | "LK" -> `LK
  | "SD" -> `SD
  | "SR" -> `SR
  | "SJ" -> `SJ
  | "SZ" -> `SZ
  | "SE" -> `SE
  | "CH" -> `CH
  | "SY" -> `SY
  | "TW" -> `TW
  | "TJ" -> `TJ
  | "TZ" -> `TZ
  | "TH" -> `TH
  | "TL" -> `TL
  | "TG" -> `TG
  | "TK" -> `TK
  | "TO" -> `TO
  | "TT" -> `TT
  | "TN" -> `TN
  | "TR" -> `TR
  | "TM" -> `TM
  | "TC" -> `TC
  | "TV" -> `TV
  | "UG" -> `UG
  | "UA" -> `UA
  | "AE" -> `AE
  | "GB" -> `GB
  | "UM" -> `UM
  | "US" -> `US
  | "UY" -> `UY
  | "UZ" -> `UZ
  | "VU" -> `VU
  | "VA" -> `VA
  | "VE" -> `VE
  | "VN" -> `VN
  | "VG" -> `VG
  | "VI" -> `VI
  | "WF" -> `WF
  | "EH" -> `EH
  | "YE" -> `YE
  | "ZM" -> `ZM
  | "ZW" -> `ZW
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"SponsorsCountryOrRegionCode" ~dec:of_string
         ~enc:to_string Jsont.string))
