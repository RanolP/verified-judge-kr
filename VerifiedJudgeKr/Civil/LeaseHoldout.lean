import VerifiedJudgeKr.Civil.Lease

/-!
# 주택임대차 대항력·우선변제 hold-out 판례 (2000년 전 선고, 규칙 고정 후)

`scripts/lease3/holdout.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.Civil.Lease.Holdout

open Verdict

/-- 83다카116-1 (선고 19830426). 피고(임차인)는 1981.4.16 임차, 5.2 전입신고·입주했으나 그 전인 1981.2.21 가압류등기가 마쳐졌다. 원심은 가압류는 물권취득이 아니라며 대항력을 인정했으나, 대법원은 가압류의 처분금지효에 따라 본안판결 집행으로 경락받은 원고에게 대항할 수 없다고 보아 원심을 파기하고 피고의 항소를 기각(자판)했다. -/
def «83다카116-1» : Facts := { date := 19810502, kind := .opposability, deposit := some 5000000, genuine := some true, delivered := some true, registration := some true, beforeSenior := some false }

/-- 83다카2131-1 (선고 19840214). 피고들은 1980.8.19 가등기 전에 채권적 전세계약을 맺고 입주·전입신고했다. 원심은 대항력을 인정해 보증금 반환시까지 명도거부를 허용했으나, 대법원은 법 시행(1981.3.5) 전 가등기권자는 부칙 제2항 단서의 시행 전 물권취득자와 동일하게 보아야 하므로 취득시기 선후에 관계없이 임차인이 대항할 수 없다고 하여 파기환송했다. -/
def «83다카2131-1» : Facts := { date := 19840214, kind := .opposability, genuine := some true, delivered := some true, registration := some true, beforeSenior := some true }

/-- 86다카466-1 (선고 19860722). 피고들은 원고의 1983.9.9 근저당권 취득 전에 임차하여 주민등록을 마쳤고 원고가 경락으로 소유권을 취득했다. 대법원은 대항력과 소액보증금 우선변제권을 겸유하여 선택 행사할 수 있으므로 배당요구를 하지 않아도 대항력 행사에 장애가 없다고 보아 원심을 유지했다. -/
def «86다카466-1» : Facts := { date := 19860722, kind := .opposability, genuine := some true, delivered := some true, registration := some true, beforeSenior := some true, claimFiled := some false }

/-- 86다카466-2 (선고 19860722). 원고는 개정법 시행 전인 1983.9.9 근저당권을 취득했으므로 부칙 제4항에 따라 제8조 소액보증금 우선변제가 적용되지 않아 피고들에게 우선변제권이 없다고 판단했다(상고논지 배척의 전제). -/
def «86다카466-2» : Facts := { date := 19830909, kind := .small, genuine := some true, delivered := some true, registration := some true, claimFiled := some false }

/-- 86다카1852-1 (선고 19870120). 원심은 피고가 원고 은행 직원의 임대차조사에서 임대차 사실을 숨긴 서류에 날인했으므로 보증금 반환 주장이 신의칙 위반이라 했다. 대법원은 경매절차의 임대차조사보고서에 피고의 임대차(보증금 2,000만원)가 기재되어 원고가 근저당권에 대항할 수 있는 임차권을 알았으므로 신의칙 위반이 아니라며 파기환송했다. -/
def «86다카1852-1» : Facts := { date := 19870120, kind := .opposability, deposit := some 20000000, genuine := some true, delivered := some true, beforeSenior := some true }

/-- 86다카164-1 (선고 19870324). 원고(임차인)는 전소유자 백석인으로부터 미등기 건물 일부를 보증금 300만원에 임차하고 주민등록을 전입했다. 원심은 피고가 건물 소유권이전등기를 받지 못해 양수인이 아니라고 보았으나, 대법원은 피고가 사실상 소유자로서 권리를 배타적으로 행사하는 이상 양수인으로서 임대인 지위를 승계했다고 보아 파기환송했다. -/
def «86다카164-1» : Facts := { date := 19870324, kind := .opposability, deposit := some 3000000, genuine := some true, delivered := some true, registration := some true }

/-- 87다카2509-1 (선고 19880425). 임차인 정현도가 임대인 동의를 얻어 피고에게 전대하고 피고가 정현도 퇴거 전에 전입신고·인도를 마쳐 점유를 계속했다. 대법원은 원래 임차권의 대항력이 동일성을 유지하며 존속하고, 그 후 설정된 근저당권 실행으로 소유권을 취득한 원고에게 전차인이 임차인의 보증금반환 동시이행항변을 원용할 수 있다는 원심을 지지했다. -/
def «87다카2509-1» : Facts := { date := 19880425, kind := .opposability, genuine := some true, delivered := some true, registration := some true, maintained := some true, beforeSenior := some true }

/-- 87다카3093-1 (선고 19880614). 피고(임차인)는 1981.12.5 보증금 600만원에 임차해 가족과 입주했고, 본인 주민등록은 다른 곳에 둔 채 1981.12.17 처·자녀 등이 전입신고했다. 대법원은 주민등록 요건은 가족의 주민등록을 포함한다고 보아 대항력을 인정한 원심을 지지했다. -/
def «87다카3093-1» : Facts := { date := 19811217, kind := .opposability, deposit := some 6000000, genuine := some true, delivered := some true, registration := some true }

/-- 88다카143-1 (선고 19890117). 피고(임차인)는 1984.4.18 자녀들과 주민등록 후 점유했고, 그 후 근저당권이 설정되었다. 피고 본인만 1985.2.27 주민등록을 옮겼다가 3.18 재전입했으나 자녀들은 계속 주민등록·거주했다. 대법원은 주민등록이 계속 존속한 것과 동일하게 보아 경락인 원고에 대한 대항력을 인정한 원심 결론을 지지했다(이유는 달리함). -/
def «88다카143-1» : Facts := { date := 19840418, kind := .opposability, genuine := some true, delivered := some true, registration := some true, maintained := some true, beforeSenior := some true }

/-- 90다카315-1 (선고 19900327). 1985.6.7 원고 근저당권 설정 후 피고1(1986.8.19 임차·입주, 9.5 전입)과 피고2(9.29 임차·인도, 10.15 전입)가 각 보증금 250만원에 임차했으나 배당요구를 하지 않아 원고가 잔여 경락대금 전부를 배당받았다. 원심은 소액임차인의 우선변제권을 인정해 부당이득반환 반소를 인용했고, 대법원은 이를 정당하다며 상고허가신청을 기각했다. -/
def «90다카315-1» : Facts := { date := 19850607, kind := .small, deposit := some 2500000, genuine := some true, delivered := some true, registration := some true, claimFiled := some false, smallByCourt := some true }

/-- 89다카18648-1 (선고 19900522). 피고(임차인)는 1984.10.25 입주, 11.1 아파트 ○호로 전입신고했으나 1984.12.14 보존등기는 △호로 되고 동시에 원고들 근저당권이 설정되었다. 경매개시 후인 1987.10.5에야 주민등록이 △호로 정정되었다. 대법원은 ○호 주민등록은 유효한 공시방법이 아니고 원고들이 임차사실을 알았다는 사정만으로 신의칙 위반도 아니라며 대항력을 부정한 원 -/
def «89다카18648-1» : Facts := { date := 19900522, kind := .opposability, genuine := some true, delivered := some true, registration := some false, beforeSenior := some false }

/-- 91다18118-1 (선고 19910813). 피고(임차인)는 건물 일부를 임차 입주하여 정확한 지번으로 전입신고했으나 담당공무원이 주민등록표에 지번을 잘못 기입했다(후에 정정). 대법원은 전입신고가 적법하므로 대항력이 생긴다는 원심을 지지했다. -/
def «91다18118-1» : Facts := { date := 19910813, kind := .opposability, genuine := some true, delivered := some true, registration := some true }

/-- 92다12827-1 (선고 19920714). 원고가 강제경매로 건물을 경락받아 소유권을 취득했고, 피고들(임차인)은 경매절차에서 권리신고를 하여 소액보증금 우선변제를 받는 절차를 취하지 않았다. 대법원은 강제경매에 의한 경락도 임차주택 양도에 포함되므로 그런 사정만으로 경락인에게 대항할 수 없다거나 보증금반환채권을 포기했다고 볼 수 없다며 원심을 지지하고 보증금액 인정(피고1 300만원, 피고2 60 -/
def «92다12827-1» : Facts := { date := 19920714, kind := .opposability, deposit := some 3000000, genuine := some true, delivered := some true, registration := some true, claimFiled := some false }

/-- 92다12827-2 (선고 19920714). 원고가 강제경매로 건물을 경락받아 소유권을 취득했고, 피고들(임차인)은 경매절차에서 권리신고를 하여 소액보증금 우선변제를 받는 절차를 취하지 않았다. 대법원은 강제경매에 의한 경락도 임차주택 양도에 포함되므로 그런 사정만으로 경락인에게 대항할 수 없다거나 보증금반환채권을 포기했다고 볼 수 없다며 원심을 지지하고 보증금액 인정(피고1 300만원, 피고2 60 -/
def «92다12827-2» : Facts := { date := 19920714, kind := .opposability, deposit := some 6000000, genuine := some true, delivered := some true, registration := some true, claimFiled := some false }

/-- 92다30597-1 (선고 19921013). 피고(임차인)는 1989.3.7 보증금 1,800만원에 임차, 3.19 인도·주민등록을 마쳤으나 확정일자는 1990.7.10 받았고, 원고의 가압류등기는 1989.5.15 마쳐졌다. 원심은 임차인을 가압류채권자보다 우선 배당한 배당표를 정당하다 했으나, 대법원은 순위는 확정일자 부여일 기준이므로 가압류채권자가 선순위이고 양자는 채권액에 비례한 평등배당 관계 -/
def «92다30597-1» : Facts := { date := 19890319, kind := .priority, deposit := some 18000000, genuine := some true, delivered := some true, registration := some true, fixedDate := some true, beforeSenior := some false }

/-- 93다4083-1 (선고 19931123). 원고(임차인)는 1층을 임차해 입주·전입신고한 상태에서 소유자가 채무 담보로 피고 앞으로 소유권이전등기를 했고, 이후 경매로 근저당권자가 경락했다. 대법원은 양도담보권자는 양수인이 아니므로 피고에게 보증금반환을 구할 수 없다고 하며, 원심이 피고를 양수인으로 본 것은 잘못이나 청구기각 결론은 정당하다고 했다. -/
def «93다4083-1» : Facts := { date := 19931123, kind := .opposability, genuine := some true, delivered := some true, registration := some true }

/-- 93다55241-1 (선고 19940222). 원심은 배당을 받지 못한 우선채권자인 원고(임차인)가 배당받은 피고에게 부당이득반환을 청구할 수 있고, 나머지 보증금 800만원의 반환과 원고의 건물 명도는 동시이행관계라고 판단했다. 대법원은 제3조의2 제2항은 보증금 수령시 명도 증명을 요한다는 뜻일 뿐 명도의 선이행을 요하는 것이 아니라며 원심을 지지했다. (800만원은 나머지 보증금액) -/
def «93다55241-1» : Facts := { date := 19940222, kind := .priority, deposit := some 8000000 }

/-- 94다3155-1 (선고 19940624). 원고(임차인)는 1990.10.1 보증금 1,500만원에 임차하고 임대인 동의 하에 소외2가 1990.10.26경 주민등록을 이전해 거주했으며, 피고가 1991.6.25 매수해 7.29 이전등기를 했다. 원심은 원고 자신의 점유·주민등록이 없다며 대항력을 부정했으나, 대법원은 승낙 있는 전차인이 인도·주민등록을 마친 때부터 임차인이 대항력을 취득한다며 파기 -/
def «94다3155-1» : Facts := { date := 19901026, kind := .opposability, deposit := some 15000000, genuine := some true, delivered := some true, registration := some true }

/-- 94마2134-2 (선고 19950605). 재항고인 4는 재항고인 5로부터 건물 일부를 전차해 인도받았으나 이 건물로 주민등록을 이전하지 않았으므로 이해관계인이 아니라는 원심 판단은 결과적으로 정당하다고 했다. -/
def «94마2134-2» : Facts := { date := 19950605, kind := .opposability, delivered := some true, registration := some false }

/-- 94마2134-3 (선고 19950605). 재항고인 5는 1991.6.30 임차·인도받고 처와 가족의 주민등록을 1991.6.8 이전했으며 일부를 전대해 전차인들도 전입했으므로 대항요건을 갖춘 이해관계인이다. 원심의 항고각하는 잘못이나 항고이유가 없어 불이익변경금지상 원심결정을 유지했다. -/
def «94마2134-3» : Facts := { date := 19910630, kind := .opposability, genuine := some true, delivered := some true, registration := some true }

/-- 95다32037-1 (선고 19951212). 피고(임차인)는 매수인 소외3과 전세금 1,800만원의 전세계약을 맺고 1993.12.12 입주, 12.15 확정일자, 12.22 주민등록을 마쳤다. 원심은 대항요건을 갖춘 이상 매매계약 해제로도 채권적 전세권을 부인할 수 없다고 했으나, 대법원은 매수인의 임대권한은 해제조건부여서 해제로 권한이 소멸하면 임차인은 대항요건·확정일자를 갖추었더라도 매도인에게  -/
def «95다32037-1» : Facts := { date := 19931222, kind := .opposability, deposit := some 18000000, genuine := some true, delivered := some true, registration := some true, fixedDate := some true }

/-- 95다30338-1 (선고 19960126). 피고(임차인)는 1992.2.17 임차·입주하고 아들과 함께 주민등록, 어머니도 3.16 주민등록했으며, 경매개시결정 기입등기(1993.1.12) 후 피고만 1993.4.1 퇴거했다가 10.25 재전입했고 가족 주민등록은 유지되었다. 원심은 피고 본인 주민등록만 기준으로 경매등기 전 대항요건이 없다며 소액임차인을 부정했으나, 대법원은 가족 주민등록 포함·일 -/
def «95다30338-1» : Facts := { date := 19960126, kind := .small, genuine := some true, delivered := some true, registration := some true, maintained := some true, beforeAuction := some true }

/-- 95다48421-1 (선고 19960223). 피고들(임차인)은 다세대주택 시동 101호·201호를 임차했으나 주민등록은 동·호수 없이 부지 중 일부 지번(605의 23, 605의 22)으로만 되어 있었다. 대법원은 제3자가 특정 동·호수에 주소를 가진 것으로 인식할 수 없어 유효한 공시방법이 아니고, 원고가 대물로 소유권을 이전받은 사정 등으로도 주민등록 없이 대항력을 취득할 수 없다며 원심을 지지했 -/
def «95다48421-1» : Facts := { date := 19960223, kind := .opposability, genuine := some true, delivered := some true, registration := some false }

/-- 95다46104-1 (선고 19960312). 피고(임차인)는 서울 성동구 다세대주택 301호를 임차하면서 동·호수 없이 부지 지번 중 하나로만 전입신고했다. 대법원은 제3자가 301호에 주소를 가진 자로 인식할 수 없어 유효한 공시방법이 아니라는 원심을 지지하고, 주민등록법시행령 제5조 제5항 신설(1994.6.30) 전후로 달리 볼 것도 아니라고 했다. -/
def «95다46104-1» : Facts := { date := 19960312, kind := .priority, region := some .seoul, genuine := some true, registration := some false }

/-- 95다55474-1 (선고 19960412). 피고(임차인)는 1992.9.18 보증금 2,300만원에 등기부상 2층 202호를 현관문 표시대로 302호로 계약하고 입주하여 1992.10.14 302호로 전입신고, 1993.10.8 확정일자를 받았다. 대법원은 실제 표시와 불일치한 주민등록은 유효한 공시방법이 아니어서 대항력이 없고 경매대금에서 우선변제받을 권리가 없다는 원심 판단을 수긍했다. -/
def «95다55474-1» : Facts := { date := 19960412, kind := .priority, deposit := some 23000000, genuine := some true, delivered := some true, registration := some false, fixedDate := some true }

/-- 96다53628-1 (선고 19970822). 2층 부분 전세권이 피고(임차인)의 대항력 취득 전에 설정되었다가 경락으로 소멸했더라도, 피고의 임차권은 전세권 목적물이 아닌 1층 일부를 목적으로 하므로 경락으로 소멸하지 않는다는 원심을 지지했다(before_senior는 임차 목적 부분에 대한 관계로 기재). -/
def «96다53628-1» : Facts := { date := 19970822, kind := .opposability, genuine := some true, delivered := some true, registration := some true, beforeSenior := some true }

/-- 96다53628-2 (선고 19970822). 피고는 제3조 제1항, 제3조의2 제1항, 제8조 제1항 요건을 갖추어 두 권리를 겸유한 임차인으로서 보증금 1,500만원 전액 배당요구를 했으나 순위상 500만원만 배당받을 수 있었다. 대법원은 경락인 원고가 잔액 1,000만원을 반환할 임대인 지위를 승계했으므로 그 반환시까지 명도를 거절할 수 있다는 원심을 지지했다. -/
def «96다53628-2» : Facts := { date := 19970822, kind := .opposability, deposit := some 15000000, genuine := some true, delivered := some true, registration := some true, fixedDate := some true, claimFiled := some true, smallByCourt := some true }

/-- 97다11195-1 (선고 19970829). 피고(임차인)는 1994.6.2 보증금 8,000만원에 임차, 6.16 입주, 7.11 주민등록했고 경매에서 배당요구하여 전액 배당하는 배당표가 작성되었으나 후순위 근저당권자의 배당이의소송이 제기되었다. 원심은 경락인에게 보증금 전액 반환과 동시이행을 인정했으나, 대법원은 전액 배당받을 수 있는 경우 경락인에게 임대차 존속을 주장할 수 없고 다만 배당표 확 -/
def «97다11195-1» : Facts := { date := 19940711, kind := .opposability, deposit := some 80000000, genuine := some true, delivered := some true, registration := some true, fixedDate := some true, claimFiled := some true }

/-- 97다22393-1 (선고 19971212). 피고(임차인)는 1994.9.15 아파트를 임차하고 9.16 입주·전입신고 및 확정일자를 받았는데 같은 날 원고 은행의 근저당권설정등기가 마쳐졌다. 대법원은 확정일자를 대항요건과 같은 날 또는 그 이전에 갖춘 경우 우선변제권은 대항력과 마찬가지로 다음날(9.17) 발생하므로 원고가 선순위라는 원심을 지지했다. -/
def «97다22393-1» : Facts := { date := 19940916, kind := .priority, genuine := some true, delivered := some true, registration := some true, beforeSenior := some false, fixedDate := some true }

/-- 97다43468-1 (선고 19980123). 원고(임차인)는 1995.6.16 전입신고, 7.10경 입주하여 1995.12.16 피고 근저당권설정 전에 대항력을 취득했으나 1996.1.26 주민등록을 다른 곳으로 옮겼다가 2.27 재전입했다. 대법원은 가족과 함께 전출하면 대항력은 소멸하고 재전입시부터 새로운 대항력이 생길 뿐이어서 근저당권자보다 후순위이며, 확정일자 시기와 무관하게 우선변제받을 수  -/
def «97다43468-1» : Facts := { date := 19950710, kind := .priority, genuine := some true, delivered := some true, registration := some true, maintained := some false, beforeSenior := some true, fixedDate := some true }

/-- 98마1031-1 (선고 19980824). 채권최고액 375만원 선순위 근저당권 다음에 보증금 5,000만원의 대항요건을 갖춘 임차권, 그 후 후순위 근저당권이 있었고, 낙찰허가결정(1998.3.5) 후 대금지급기일(3.26) 전인 3.24 선순위 근저당권이 말소되었다. 원심은 낙찰기일 기준으로 대항력이 소멸한다고 보았으나, 대법원은 대금지급기일 전 선순위 근저당권이 소멸하면 임차권의 대항력은 소멸 -/
def «98마1031-1» : Facts := { date := 19980824, kind := .opposability, deposit := some 50000000, genuine := some true, delivered := some true, registration := some true, beforeSenior := some true }

/-- 98다26002-1 (선고 19980908). 원고(임차인)는 1995.10.20경 임차하고 11.19 인도받아 11.27 주민등록과 확정일자를 받았으며 같은 날 피고 은행의 근저당권설정등기가 마쳐졌다. 대법원은 우선변제권은 다음날인 11.28 발생하므로 근저당권에 우선할 수 없다는 원심을 지지했다. -/
def «98다26002-1» : Facts := { date := 19951127, kind := .priority, genuine := some true, delivered := some true, registration := some true, beforeSenior := some false, fixedDate := some true }

/-- 97다28407-1 (선고 19980918). 양수인에게 대항할 수 있고 우선변제권도 있는 피고(임차인)가 기간 만료 전 배당요구를 했으나 경매법원이 임대인에게 배당요구 사실을 통지하지 않았고 합의해지나 해지통고도 없었다. 대법원은 대항력 있는 임차인은 임대차 종료 후가 아니면 우선순위 배당을 받을 수 없고 배당요구만으로 임대차가 종료되지 않으므로 배당받을 수 없다는 원심을 지지했다. -/
def «97다28407-1» : Facts := { date := 19980918, kind := .priority, genuine := some true, beforeSenior := some true, fixedDate := some true, claimFiled := some true }

/-- 97다28650-1 (선고 19980925). 피고(임차인)는 1994.10.10 보증금 2,000만원에 임차·입주, 11.16 전입신고, 11.28 확정일자를 받았고 원고 근저당권은 1995.1.9 설정되었다. 피고는 배당요구 후 직접 낙찰받아 1996.10.1 대금을 납부했다. 대법원은 대항력 있는 임차인이 경락으로 소유권을 취득하면 혼동으로 임대차가 종료되므로 피고에게 2,000만원을 우선배당한  -/
def «97다28650-1» : Facts := { date := 19941116, kind := .priority, deposit := some 20000000, genuine := some true, delivered := some true, registration := some true, beforeSenior := some true, fixedDate := some true, claimFiled := some true }

/-- 98다12379-1 (선고 19981013). 원고(임차인)는 적법한 배당요구를 하지 않아 배당에서 제외되었고 그 금액이 후순위채권자인 피고 은행에 배당되었다. 대법원은 임대차보증금반환채권은 배당요구가 필요한 채권이므로 배당요구를 하지 않은 이상 실체법상 우선변제권이 있어도 부당이득반환을 청구할 수 없다는 원심을 지지했다. -/
def «98다12379-1» : Facts := { date := 19981013, kind := .priority, claimFiled := some false }

/-- 98다1560-1 (선고 19981027). 경매법원이 피고(임차인)의 배당요구통지서를 금융기관이 신고한 임대인 주소로 송달했다가 송달불능되자 등기우편으로 발송했다. 대법원은 금융기관연체대출금특조법상 송달 간주는 경매절차상 효력일 뿐 해지 의사표시의 도달로 볼 수 없어 임대차가 종료되지 않았으므로 우선배당을 받을 수 없다는 원심을 지지했다. -/
def «98다1560-1» : Facts := { date := 19981027, kind := .priority, genuine := some true, beforeSenior := some true, fixedDate := some true, claimFiled := some true }

/-- 98다34584-1 (선고 19981211). 피고(임차인)는 대항요건과 확정일자를 갖춘 후 계속 거주하면서 주민등록만 1995.6.5 이전했다가 6.14 재전입했고, 원고 근저당권은 1995.10.13 설정되었다. 대법원은 재전입시부터 새 대항력이 생기고 임대차의 동일성이 유지되면 다시 확정일자를 받을 필요 없이 재전입 후 담보권자보다 우선한다는 원심을 지지했다(최초 대항력은 전출로 소멸하여 main -/
def «98다34584-1» : Facts := { date := 19950614, kind := .priority, genuine := some true, delivered := some true, registration := some true, maintained := some true, beforeSenior := some true, fixedDate := some true }

/-- 98다46938-1 (선고 19990323). 피고(임차인)는 1996.9.19 아파트를 임차하여 확정일자를 받고 인도받은 후 원고 근저당권설정등기일과 같은 9.24 전입신고했다. 대법원은 우선변제권은 다음날인 9.25 발생하므로 피고가 원고보다 후순위라는 원심을 지지했다. -/
def «98다46938-1» : Facts := { date := 19960924, kind := .priority, genuine := some true, delivered := some true, registration := some true, beforeSenior := some false, fixedDate := some true }

/-- 99다4207-1 (선고 19990413). 원고(일반채권자)의 강제경매에서 피고1(지하실, 보증금 1,000만원)과 피고2(1층, 보증금 3,500만원)가 배당요구하여 선순위로 배당받았다. 등기부상 '디동 103호'인 주택에 건물외벽 표시대로 '라동 103호'로 전입신고했는데, 원심은 유효한 공시방법으로 보았으나 대법원은 등기부 표시와 불일치하여 유효한 공시방법이 아니라며 파기환송했다. -/
def «99다4207-1» : Facts := { date := 19990413, kind := .priority, deposit := some 10000000, genuine := some true, delivered := some true, registration := some false, claimFiled := some true }

/-- 99다4207-2 (선고 19990413). 원고(일반채권자)의 강제경매에서 피고1(지하실, 보증금 1,000만원)과 피고2(1층, 보증금 3,500만원)가 배당요구하여 선순위로 배당받았다. 등기부상 '디동 103호'인 주택에 건물외벽 표시대로 '라동 103호'로 전입신고했는데, 원심은 유효한 공시방법으로 보았으나 대법원은 등기부 표시와 불일치하여 유효한 공시방법이 아니라며 파기환송했다. -/
def «99다4207-2» : Facts := { date := 19990413, kind := .priority, deposit := some 35000000, genuine := some true, delivered := some true, registration := some false, claimFiled := some true }

/-- 98다49753-1 (선고 19990423). 피고(임차인)는 1996.1.29 서울 금천구 연립주택을 실소유자(명의신탁자)인 소외인으로부터 보증금 7,000만원에 임차하고 3.31부터 점유했다. 등기명의자 원고는 1998.6.9 조정으로 종국적 처분권한을 이전받았다. 대법원은 명의수탁자는 적법한 임대권한자와 체결된 임대차의 임차인에게 명도를 구할 수 없고, 처분권한을 종국적으로 이전받았으므로 양수인으 -/
def «98다49753-1» : Facts := { date := 19990423, kind := .opposability, region := some .seoul, deposit := some 70000000, genuine := some true, delivered := some true }

/-- 99다9981-1 (선고 19990525). 선정자(임차인)는 1996.8.16 보증금 5,100만원에 임차하고 8.27 전입신고를 마쳤으며 저당권은 8.28 주간에 설정되었다. 대법원은 대항력이 익일인 8.28 오전 0시부터 생기므로 같은 날 주간에 설정된 저당권에 기한 경락인에게 대항할 수 있다는 원심을 지지했다. -/
def «99다9981-1» : Facts := { date := 19960827, kind := .opposability, deposit := some 51000000, genuine := some true, registration := some true, beforeSenior := some true }

/-- 99다25532-1 (선고 19990723). 원고의 대지 저당권 설정 후에 건물이 신축되었고 피고는 그 건물의 소액임차인이다. 대법원은 대지 저당권 실행시 지상건물 소액임차인의 대지 환가대금 우선변제는 저당권 설정 당시 건물이 존재한 경우에만 인정되므로 피고에게 우선변제권이 없다는 원심을 지지했다. -/
def «99다25532-1» : Facts := { date := 19990723, kind := .small, smallByCourt := some true }

/-- 99다15597-1 (선고 19990903). 피고(임차인)는 1994.9.12 서울 양천구 건축중 다가구주택 일부를 보증금 3,800만원에 임차하고 1994.10.18경 지번만으로 전입신고, 11.1 확정일자를 받았다. 이후 다세대주택으로 구분 보존등기(1995.5.3)되고 5.23 원고 근저당권이 설정된 뒤 5.25에야 주소를 정정했다. 대법원은 당초 주민등록은 달라진 표시를 전제로 이해관계를 가진 -/
def «99다15597-1» : Facts := { date := 19941018, kind := .priority, region := some .seoul, deposit := some 38000000, genuine := some true, registration := some false, beforeSenior := some false, fixedDate := some true }

/-- 99다44762-1 (선고 19991207). 피고2(임차인)는 1995.8.20 보증금 2,500만원에 임차하고 8.23 당시 실제 지번대로 전입신고했는데, 9.14 토지분할로 지번이 바뀌어 10.6 새 지번으로 보존등기 및 1번 근저당권이 설정되었고 원고가 낙찰받았다. 원심은 근저당권 설정 시점 기준으로 대항요건을 부정했으나, 대법원은 전입신고 당시 지번 기준으로 판단해야 하므로 대항력을 취득했고  -/
def «99다44762-1» : Facts := { date := 19950823, kind := .opposability, deposit := some 25000000, genuine := some true, registration := some true, beforeSenior := some true }

theorem «83다카116-1_ok» : calibrated «83다카116-1» = unlawful := by decide
theorem «83다카2131-1_fail» : calibrated «83다카2131-1» ≠ unlawful := by decide
theorem «86다카466-1_ok» : calibrated «86다카466-1» = lawful := by decide
theorem «86다카466-2_ok» : calibrated «86다카466-2» = unlawful := by decide
theorem «86다카1852-1_ok» : calibrated «86다카1852-1» = lawful := by decide
theorem «86다카164-1_ok» : calibrated «86다카164-1» = lawful := by decide
theorem «87다카2509-1_ok» : calibrated «87다카2509-1» = lawful := by decide
theorem «87다카3093-1_ok» : calibrated «87다카3093-1» = lawful := by decide
theorem «88다카143-1_ok» : calibrated «88다카143-1» = lawful := by decide
theorem «90다카315-1_fail» : calibrated «90다카315-1» ≠ lawful := by decide
theorem «89다카18648-1_ok» : calibrated «89다카18648-1» = unlawful := by decide
theorem «91다18118-1_ok» : calibrated «91다18118-1» = lawful := by decide
theorem «92다12827-1_ok» : calibrated «92다12827-1» = lawful := by decide
theorem «92다12827-2_ok» : calibrated «92다12827-2» = lawful := by decide
theorem «92다30597-1_ok» : calibrated «92다30597-1» = unlawful := by decide
theorem «93다4083-1_fail» : calibrated «93다4083-1» ≠ unlawful := by decide
theorem «93다55241-1_ok» : calibrated «93다55241-1» = lawful := by decide
theorem «94다3155-1_ok» : calibrated «94다3155-1» = lawful := by decide
theorem «94마2134-2_ok» : calibrated «94마2134-2» = unlawful := by decide
theorem «94마2134-3_ok» : calibrated «94마2134-3» = lawful := by decide
theorem «95다32037-1_fail» : calibrated «95다32037-1» ≠ unlawful := by decide
theorem «95다30338-1_fail» : calibrated «95다30338-1» ≠ undetermined := by decide
theorem «95다48421-1_ok» : calibrated «95다48421-1» = unlawful := by decide
theorem «95다46104-1_ok» : calibrated «95다46104-1» = unlawful := by decide
theorem «95다55474-1_ok» : calibrated «95다55474-1» = unlawful := by decide
theorem «96다53628-1_ok» : calibrated «96다53628-1» = lawful := by decide
theorem «96다53628-2_ok» : calibrated «96다53628-2» = lawful := by decide
theorem «97다11195-1_fail» : calibrated «97다11195-1» ≠ unlawful := by decide
theorem «97다22393-1_ok» : calibrated «97다22393-1» = unlawful := by decide
theorem «97다43468-1_ok» : calibrated «97다43468-1» = unlawful := by decide
theorem «98마1031-1_ok» : calibrated «98마1031-1» = lawful := by decide
theorem «98다26002-1_ok» : calibrated «98다26002-1» = unlawful := by decide
theorem «97다28407-1_fail» : calibrated «97다28407-1» ≠ unlawful := by decide
theorem «97다28650-1_ok» : calibrated «97다28650-1» = lawful := by decide
theorem «98다12379-1_ok» : calibrated «98다12379-1» = unlawful := by decide
theorem «98다1560-1_fail» : calibrated «98다1560-1» ≠ unlawful := by decide
theorem «98다34584-1_ok» : calibrated «98다34584-1» = lawful := by decide
theorem «98다46938-1_ok» : calibrated «98다46938-1» = unlawful := by decide
theorem «99다4207-1_ok» : calibrated «99다4207-1» = unlawful := by decide
theorem «99다4207-2_ok» : calibrated «99다4207-2» = unlawful := by decide
theorem «98다49753-1_ok» : calibrated «98다49753-1» = lawful := by decide
theorem «99다9981-1_ok» : calibrated «99다9981-1» = lawful := by decide
theorem «99다25532-1_fail» : calibrated «99다25532-1» ≠ unlawful := by decide
theorem «99다15597-1_ok» : calibrated «99다15597-1» = unlawful := by decide
theorem «99다44762-1_ok» : calibrated «99다44762-1» = lawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «83다카116-1_literal» : literal «83다카116-1» = unlawful := by decide
theorem «83다카2131-1_literal_fails» : literal «83다카2131-1» ≠ unlawful := by decide
theorem «86다카466-1_literal» : literal «86다카466-1» = lawful := by decide
theorem «86다카466-2_literal» : literal «86다카466-2» = unlawful := by decide
theorem «86다카1852-1_literal» : literal «86다카1852-1» = lawful := by decide
theorem «86다카164-1_literal» : literal «86다카164-1» = lawful := by decide
theorem «87다카2509-1_literal» : literal «87다카2509-1» = lawful := by decide
theorem «87다카3093-1_literal» : literal «87다카3093-1» = lawful := by decide
theorem «88다카143-1_literal» : literal «88다카143-1» = lawful := by decide
theorem «90다카315-1_literal_fails» : literal «90다카315-1» ≠ lawful := by decide
theorem «89다카18648-1_literal» : literal «89다카18648-1» = unlawful := by decide
theorem «91다18118-1_literal» : literal «91다18118-1» = lawful := by decide
theorem «92다12827-1_literal» : literal «92다12827-1» = lawful := by decide
theorem «92다12827-2_literal» : literal «92다12827-2» = lawful := by decide
theorem «92다30597-1_literal» : literal «92다30597-1» = unlawful := by decide
theorem «93다4083-1_literal_fails» : literal «93다4083-1» ≠ unlawful := by decide
theorem «93다55241-1_literal» : literal «93다55241-1» = lawful := by decide
theorem «94다3155-1_literal» : literal «94다3155-1» = lawful := by decide
theorem «94마2134-2_literal» : literal «94마2134-2» = unlawful := by decide
theorem «94마2134-3_literal» : literal «94마2134-3» = lawful := by decide
theorem «95다32037-1_literal_fails» : literal «95다32037-1» ≠ unlawful := by decide
theorem «95다30338-1_literal_fails» : literal «95다30338-1» ≠ undetermined := by decide
theorem «95다48421-1_literal» : literal «95다48421-1» = unlawful := by decide
theorem «95다46104-1_literal» : literal «95다46104-1» = unlawful := by decide
theorem «95다55474-1_literal» : literal «95다55474-1» = unlawful := by decide
theorem «96다53628-1_literal» : literal «96다53628-1» = lawful := by decide
theorem «96다53628-2_literal» : literal «96다53628-2» = lawful := by decide
theorem «97다11195-1_literal_fails» : literal «97다11195-1» ≠ unlawful := by decide
theorem «97다22393-1_literal_fails» : literal «97다22393-1» ≠ unlawful := by decide
theorem «97다43468-1_literal» : literal «97다43468-1» = unlawful := by decide
theorem «98마1031-1_literal» : literal «98마1031-1» = lawful := by decide
theorem «98다26002-1_literal_fails» : literal «98다26002-1» ≠ unlawful := by decide
theorem «97다28407-1_literal_fails» : literal «97다28407-1» ≠ unlawful := by decide
theorem «97다28650-1_literal» : literal «97다28650-1» = lawful := by decide
theorem «98다12379-1_literal» : literal «98다12379-1» = unlawful := by decide
theorem «98다1560-1_literal_fails» : literal «98다1560-1» ≠ unlawful := by decide
theorem «98다34584-1_literal» : literal «98다34584-1» = lawful := by decide
theorem «98다46938-1_literal_fails» : literal «98다46938-1» ≠ unlawful := by decide
theorem «99다4207-1_literal» : literal «99다4207-1» = unlawful := by decide
theorem «99다4207-2_literal» : literal «99다4207-2» = unlawful := by decide
theorem «98다49753-1_literal» : literal «98다49753-1» = lawful := by decide
theorem «99다9981-1_literal» : literal «99다9981-1» = lawful := by decide
theorem «99다25532-1_literal_fails» : literal «99다25532-1» ≠ unlawful := by decide
theorem «99다15597-1_literal» : literal «99다15597-1» = unlawful := by decide
theorem «99다44762-1_literal» : literal «99다44762-1» = lawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("83다카116-1", «83다카116-1», unlawful),
  ("83다카2131-1", «83다카2131-1», unlawful),
  ("86다카466-1", «86다카466-1», lawful),
  ("86다카466-2", «86다카466-2», unlawful),
  ("86다카1852-1", «86다카1852-1», lawful),
  ("86다카164-1", «86다카164-1», lawful),
  ("87다카2509-1", «87다카2509-1», lawful),
  ("87다카3093-1", «87다카3093-1», lawful),
  ("88다카143-1", «88다카143-1», lawful),
  ("90다카315-1", «90다카315-1», lawful),
  ("89다카18648-1", «89다카18648-1», unlawful),
  ("91다18118-1", «91다18118-1», lawful),
  ("92다12827-1", «92다12827-1», lawful),
  ("92다12827-2", «92다12827-2», lawful),
  ("92다30597-1", «92다30597-1», unlawful),
  ("93다4083-1", «93다4083-1», unlawful),
  ("93다55241-1", «93다55241-1», lawful),
  ("94다3155-1", «94다3155-1», lawful),
  ("94마2134-2", «94마2134-2», unlawful),
  ("94마2134-3", «94마2134-3», lawful),
  ("95다32037-1", «95다32037-1», unlawful),
  ("95다30338-1", «95다30338-1», undetermined),
  ("95다48421-1", «95다48421-1», unlawful),
  ("95다46104-1", «95다46104-1», unlawful),
  ("95다55474-1", «95다55474-1», unlawful),
  ("96다53628-1", «96다53628-1», lawful),
  ("96다53628-2", «96다53628-2», lawful),
  ("97다11195-1", «97다11195-1», unlawful),
  ("97다22393-1", «97다22393-1», unlawful),
  ("97다43468-1", «97다43468-1», unlawful),
  ("98마1031-1", «98마1031-1», lawful),
  ("98다26002-1", «98다26002-1», unlawful),
  ("97다28407-1", «97다28407-1», unlawful),
  ("97다28650-1", «97다28650-1», lawful),
  ("98다12379-1", «98다12379-1», unlawful),
  ("98다1560-1", «98다1560-1», unlawful),
  ("98다34584-1", «98다34584-1», lawful),
  ("98다46938-1", «98다46938-1», unlawful),
  ("99다4207-1", «99다4207-1», unlawful),
  ("99다4207-2", «99다4207-2», unlawful),
  ("98다49753-1", «98다49753-1», lawful),
  ("99다9981-1", «99다9981-1», lawful),
  ("99다25532-1", «99다25532-1», unlawful),
  ("99다15597-1", «99다15597-1», unlawful),
  ("99다44762-1", «99다44762-1», lawful)
]

end VJK.Civil.Lease.Holdout
