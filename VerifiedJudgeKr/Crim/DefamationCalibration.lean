import VerifiedJudgeKr.Crim.Defamation

/-!
# 명예훼손·모욕 보정용 판례 (2000~2014년 선고)

`scripts/defamation/calibration.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.Crim.Defamation.Calibration

open Verdict

/-- 99도3048-1 (선고 20000211). 원심이 이 사건 유인물은 편지봉투로 우송될 정도의 인쇄물에 불과하여 '기타 출판물'이 아니라고 본 판단을 수긍. 출판물 요건 불충족으로 제309조 불성립. 검사 상고기각. -/
def «99도3048-1» : Facts := { charge := .pressFact, press := false }

/-- 99도3048-2 (선고 20000211). 원심이 세부에 차이·과장이 있어도 중요 부분이 객관적 사실과 합치하여 허위가 아니고, 작성경위·배포 상대방·내용에 비추어 공공의 이익을 위한 것이라 본 판단을 수긍. 검사의 위법성조각사유 법리오해 주장 배척. -/
def «99도3048-2» : Facts := { charge := .fact, truth := some .mainlyTrue, publicInterest := some true, belief := some .proven }

/-- 99도5734-1 (선고 20000512). 게시 내용은 진실한 사실이나 피해자를 비방하는 취지가 주조를 이루고 있어 오로지 공공의 이익에 관한 것이라 할 수 없다는 원심 판단을 수긍. 피고인 상고기각. -/
def «99도5734-1» : Facts := { charge := .fact, truth := some .truth, publicInterest := some false, belief := some .proven }

/-- 2000도329-1 (선고 20020823). 원심은 허위 단정 곤란, 허위 인식 및 비방 목적 부정으로 무죄 유지. 대법원은 감사원 관계자 진술의 신빙성을 배척한 원심이 채증법칙 위반이라며, 감사 중단은 내부 토론을 거친 것으로 적시사실은 허위이고 감사 전 과정에 관여한 피고인에게 허위 인식과 비방 목적이 있다고 보아 파기환송(채증법칙 위반·법리오해). -/
def «2000도329-1» : Facts := { charge := .pressFalse, truth := some .falsehood }

/-- 2003도3606-1 (선고 20031113). 연설자(공소외 1)의 사실적시는 진실하고 공익 동기가 있어 제310조 또는 공직선거법 제251조 단서로 위법성이 조각된다는 원심 판단을 수긍. 그 결과 피고인의 연설방해에 대한 정당방위 주장이 배척되어 피고인 상고기각(피고인 자신은 유죄). -/
def «2003도3606-1» : Facts := { charge := .fact, truth := some .mainlyTrue, publicInterest := some true, belief := some .proven }

/-- 2004도340-1 (선고 20040409). 피고인이 정무부시장이 야당 국회의원 등을 통해 공론화할 것을 인식·용인했다고 보아 전파가능성에 의한 공연성과 미필적 고의를 인정한 원심을 수긍. 파기판결 기속력 법리오해 주장도 배척. -/
def «2004도340-1» : Facts := { charge := .falseFact, audience := .few (some true), truth := some .falsehood }

/-- 2004도340-2 (선고 20040409). 제보 내용이 모두 허위이고 진실이라는 확신 없이 함부로 기자들에게 제보하였으므로 허위 인식과 비방 목적이 인정된다는 원심을 수긍. -/
def «2004도340-2» : Facts := { charge := .pressFalse, truth := some .falsehood }

/-- 2004도3912-1 (선고 20041015). 행위의 동기와 목적, 공표 상대방의 범위에 비추어 공공의 이익을 위한 사실적시로 볼 수 없다며 명예훼손 유죄를 인정한 원심을 수긍. 근로자의 정당한 활동범위 법리오해 주장도 배척. -/
def «2004도3912-1» : Facts := { charge := .fact, publicInterest := some false }

/-- 2005도5068-1 (선고 20051014). 고소인과 피고인의 지위, 적시사실의 내용, 표현방법, 게재동기와 시기, 사이트 성격 등을 종합해 공공의 이익을 위한 것이어서 비방 목적이 없다고 본 원심을 수긍. 검사 상고기각. -/
def «2005도5068-1» : Facts := { charge := .netFact, slanderPurpose := false, publicInterest := some true }

/-- 2005도2049-1 (선고 20060525). 알린 경위와 상대방의 지위에 비추어 개별적으로 알렸더라도 전파가능성이 있어 공연성이 인정되고, 개인적 이해관계에 따른 행위로서 공공의 이익에 관한 것이 아니라는 원심을 수긍. 피고인 1 상고기각. -/
def «2005도2049-1» : Facts := { charge := .fact, audience := .few (some true), publicInterest := some false }

/-- 2006도4407-1 (선고 20060922). 피고인·피해자·청자들 사이의 친분관계, 청자들이 10개월여 동안 전파하지 않다가 분쟁으로 관계가 악화되자 비로소 피해자에게 알린 점 등에 비추어 전파가능성이 없다고 본 원심의 무죄 판단을 수긍. 검사 상고기각. -/
def «2006도4407-1» : Facts := { charge := .fact, audience := .few (some false) }

/-- 2004도1632-1 (선고 20070126). 공문 사본을 그대로 전재하고 발췌한 사실적시는 허위가 아니며 덧붙인 모욕적 표현이 공문의 전체적·객관적 의미 해석을 그르칠 정도에 이르지 않아 기재 사실 전체가 진실하다는 원심을 수긍. 검사 상고기각. -/
def «2004도1632-1» : Facts := { charge := .pressFalse, truth := some .mainlyTrue }

/-- 2004도1632-2 (선고 20070126). 원심은 광고 동기, 표현의 부적절함 등을 들어 비방 목적을 인정해 유죄. 대법원은 공적 관심사안에 관한 진실한 사실 공표로서 장관 개인 비방보다 정책 비판이 주된 동기라고 보아 비방 목적·공공의 이익 법리오해로 파기환송. -/
def «2004도1632-2» : Facts := { charge := .pressFact, truth := some .truth, slanderPurpose := false, publicInterest := some true }

/-- 2007도1307-1 (선고 20070510). 출석율 꼴지 부분은 사실의 적시로 이해될 여지가 충분하고 피해자(국회의원)의 의정활동에 관한 명예 관련 사실이라는 원심을 수긍. 표현이 허용 정도를 넘었다는 위법성 판단도 수긍하여 피고인 상고기각. -/
def «2007도1307-1» : Facts := { charge := .fact }

/-- 2006도5924-1 (선고 20071026). 유인물 주요 기재는 의견표명일 뿐 사실 적시로 보기 어렵고, 나머지 사실 부분은 명예훼손적 표현이 아니라며 무죄로 본 원심을 수긍. 종교 비판의 자유도 고려. 검사 상고기각. -/
def «2006도5924-1» : Facts := { charge := .fact, isFact := false, defamatory := false }

/-- 2007도9885-1 (선고 20080710). [진실성은 다툼 없음(검사 상고이유는 공익성뿐): belief := proven] 글이 교장의 명예를 훼손한 사실은 인정되나 게재의 주요 동기·목적이 공공의 이익에 관한 것이라 제310조로 위법성이 조각된다는 1심·원심을 수긍. 검사 상고기각. -/
def «2007도9885-1» : Facts := { charge := .fact, publicInterest := some true, belief := some .proven }

/-- 2008도6515-1 (선고 20081023). 원심은 전파가능성 용인 의사를 부정해 무죄 유지. 대법원은 비밀유지를 요청하지 않았고 이후 스스로 상인들에게 전과사실을 알린 점 등에 비추어 전파가능성 인식·용인이 인정되어 공연성이 충족된다며 파기환송(법리오해). -/
def «2008도6515-1» : Facts := { charge := .fact, audience := .few (some true) }

/-- 2008도6515-3 (선고 20081023). 발언 경위에 비추어 전과의 진위 확인 또는 확인해 보자는 소극적 확인답변에 불과하여 사실 적시도 아니고 범의도 없다는 원심을 수긍. -/
def «2008도6515-3» : Facts := { charge := .fact, intent := false, isFact := false }

/-- 2007도5312-2 (선고 20081127). 피고인 2는 제보를 진실이라고 믿고 성명서를 작성한 것으로 보여 허위 인식이 있었다고 보기 어렵다는 원심을 수긍. 검사 상고기각. -/
def «2007도5312-2» : Facts := { charge := .falseFact, knewFalsity := false }

/-- 2009도156-1 (선고 20090611). 소설 집필·출간은 진상규명 필요성을 호소하기 위한 공공의 이익을 위한 것으로 비방 목적이 인정되지 않는다는 원심의 무죄 판단을 수긍. 검사 상고기각. -/
def «2009도156-1» : Facts := { charge := .pressFact, slanderPurpose := false, publicInterest := some true }

/-- 2010도2877-1 (선고 20101028). 발언 당시 전파가능성에 관한 인식 및 용인 의사가 증명되지 않았다며 1심 유죄를 파기하고 무죄로 한 원심을 수긍. 검사 상고기각. -/
def «2010도2877-1» : Facts := { charge := .fact, audience := .few (some false) }

/-- 2010도2877-2 (선고 20101028). 해명 요구에 대한 답변 차원에서 한 발언으로 명예훼손 고의를 인정할 수 없다며 무죄로 한 원심을 수긍. -/
def «2010도2877-2» : Facts := { charge := .fact, intent := false }

/-- 2013도12430-1 (선고 20140313). 차명계좌 및 특검 발언은 중요 부분이 객관적 사실과 합치하지 않아 허위이고, 정보 출처의 신빙성이 없고 확인 노력도 하지 않은 점 등으로 허위 인식(미필적 고의)이 인정된다는 원심을 수긍. 피고인 상고기각. -/
def «2013도12430-1» : Facts := { charge := .falseFact, truth := some .falsehood }

/-- 99도4579-1 (선고 20000211). 원심은 범행 경위·목적·관계 등을 종합해 전파가능성(공연성)을 인정했다. 대법원은 수신인이 피해자의 친구로서 피해자에게 서신을 전달했을 뿐이고 전파한 자료가 없어 피고인과 수신인의 관계에 비추어 전파가능성이 없다고 보아 원심을 파기환송(공연성 법리오해·채증법칙 위배)했다. -/
def «99도4579-1» : Facts := { charge := .fact, audience := .few (some false) }

/-- 99도5622-1 (선고 20000516). 기자를 통해 사실을 적시하는 경우 기사화되어 보도되어야 외부에 공표되므로, 취재만 하고 보도하지 않은 경우 전파가능성이 없어 공연성이 없다. 공연성 부정으로 무죄를 선고한 제1심을 유지한 원심을 수긍하고 검사의 상고를 기각했다. -/
def «99도5622-1» : Facts := { charge := .fact, audience := .few (some false) }

/-- 2001도3594-1 (선고 20011009). 원심은 교감 책상에 앉은 사람을 공소외 1로 적은 부분이 허위이고 진실이라 믿을 상당한 이유도 없다며 유죄로 보았다. 대법원은 피고인에게 허위 인식이 있었다고 보기 어렵고, 중요 부분은 객관적 사실과 합치하며 누가 앉았는지는 세부 묘사에 불과해 '진실한 사실'이고 공공의 이익을 위한 것이라 하여 원심을 파기환송했다. -/
def «2001도3594-1» : Facts := { charge := .falseFact, truth := some .mainlyTrue, knewFalsity := false, publicInterest := some true, belief := some .proven }

/-- 2002도3570-1 (선고 20020924). 피고인은 유인물 내용의 진실을 확보하기 위한 노력을 다하지 않은 채 유인물을 제작·배포했으므로, 진실이라고 믿은 데 상당한 이유가 있다거나 세부의 차이·과장에 불과하다거나 주요 동기가 공익이라고 보기 어렵다. 유죄로 본 원심을 수긍하고 상고를 기각했다. -/
def «2002도3570-1» : Facts := { charge := .pressFact, publicInterest := some false, belief := some .no }

/-- 2003도3972-1 (선고 20031128). 원심은 글 전체 맥락상 경멸적 판단 표시로 보기 어렵다며 무죄를 유지했다. 대법원은 해당 표현이 피해자의 사회적 평가를 훼손할 만한 모욕적 언사라고 보면서도, 방송 내용을 전제로 의견을 개진하고 반론을 구하는 과정에서 부분적으로 쓴 표현이어서 사회상규에 위배되지 않는다고 보았다. 이유는 달리하나 무죄 결론을 수긍해 검사 상고를 기각했다. -/
def «2003도3972-1» : Facts := { charge := .insult, isFact := false, socialNorm := true }

/-- 2003도5370-1 (선고 20040514). 선관위가 감사활동 저지를 위해 선거를 무효로 했다는 것은 피고인의 추측에 불과하고 그렇게 추측한 데 상당한 이유도 없다는 원심 판단을 수긍했다. 허위 기사 재료를 기자에게 제공해 게재되게 한 이상 제309조 제2항 죄책을 지고, 비방 목적이 인정되어 제310조가 적용되지 않는다며 상고를 기각했다. -/
def «2003도5370-1» : Facts := { charge := .pressFalse, truth := some .falsehood, belief := some .no }

/-- 2003도2137-1 (선고 20050429). 강간의 방법은 중요한 요소이므로 마취약 사용과 상습범 가능성 게재는 세부 차이나 과장이 아닌 허위사실이다. 조사 없이 판결 선고 전에 일방 진술만으로 적시해 적어도 미필적 허위 인식이 있다고 본 원심을 수긍했다. -/
def «2003도2137-1» : Facts := { charge := .falseFact, truth := some .falsehood }

/-- 2003도2137-2 (선고 20050429). 원심은 무죄추정, 실명 공개, 단정적 표현 등을 들어 오로지 공공의 이익에 관한 것이 아니라고 보았다. 대법원은 피해자의 지위, 적시사실의 공공성, 표현 방법, 동기 등을 종합하면 공공의 이익을 위한 것이라며 원심을 파기환송(법리오해)했다. -/
def «2003도2137-2» : Facts := { charge := .fact, truth := some .truth, publicInterest := some true, belief := some .proven }

/-- 2003도2137-3 (선고 20050429). 적시 사실이 공공의 이익에 관한 것이면 특별한 사정이 없는 한 비방 목적은 부인된다. 비방 목적을 인정한 원심을 법리오해로 파기환송했다. -/
def «2003도2137-3» : Facts := { charge := .pressFact, truth := some .truth, slanderPurpose := false, publicInterest := some true }

/-- 2004도2880-1 (선고 20051209). 피해자 본인만 들을 수 있도록 귀엣말로 말한 것은 불특정 또는 다수인에게 전파될 가능성이 없어 공연성이 없다. 명예훼손 부분 무죄를 선고한 원심을 수긍하고 검사 상고를 기각했다. -/
def «2004도2880-1» : Facts := { charge := .fact, audience := .few (some false) }

/-- 2004도6371-1 (선고 20060928). 분쟁 상대방에게 인격적 비난 용어를 써 주로 비방한 사실과 명예훼손 정도를 참작하면 비방 목적이 인정되고, 글은 사회적 평가를 침해하는 사실의 적시라고 본 원심을 수긍했다. 다만 피고인 1 부분은 직권 파기 사유(심판범위)로 파기환송되었다. -/
def «2004도6371-1» : Facts := { charge := .pressFact }

/-- 2004도6371-2 (선고 20060928). 사실을 적시하여 피고인 1 및 공소외 2 회사의 명예를 훼손하는 데 고의와 비방 목적이 인정된다는 원심을 수긍했다. 게시글이 비방으로 일관해 목적·수단의 정당성이 없어 정당행위도 아니라며 피고인 2의 상고를 기각했다. -/
def «2004도6371-2» : Facts := { charge := .netFact }

/-- 2006도4486-1 (선고 20070208). 종교의 자유에는 타 종교 비판의 자유가 포함되고 종교적 목적의 표현은 고도의 보장을 받는다. 그러나 전단지 배포 상대방과 문장 표현 등에 비추어 종교적 자유의 한계를 벗어나 위법성이 인정된다는 원심을 수긍하고 상고를 기각했다. -/
def «2006도4486-1» : Facts := { charge := .fact }

/-- 2004도4573-1 (선고 20070615). 인사 검증은 대통령비서실의 당연한 직무이므로 민정수석이 리스트를 작성하고 그 리스트에서 더 많은 인선이 이루어졌다고 해서 인사에 부적절하게 관여한 것으로 평가할 수 없다. 허위라 하더라도 사회적 평가를 저하시키는 내용이 아니면 명예훼손죄가 성립하지 않는다며 유죄로 본 원심을 파기환송했다. -/
def «2004도4573-1» : Facts := { charge := .fact, defamatory := false }

/-- 2004도4573-2 (선고 20070615). 기사 중 구체적 사실의 적시가 있다고 하려면 적어도 특정 문구로 그 사실이 곧바로 유추될 수 있어야 한다. '극비 보고서 단독 입수' 문구는 특종 과시에 불과해 관리 소홀을 암시하지 않으므로, 유죄로 본 원심을 파기환송했다. -/
def «2004도4573-2» : Facts := { charge := .fact, defamatory := false }

/-- 2007도7140-1 (선고 20071115). 허위사실 현수막·유인물로 공연히 허위사실을 적시해 명예를 훼손했다고 본 원심의 사실인정은 정당하고 법리오해가 없다. 다만 죄수 판단 잘못으로 원심 전체가 파기되었다. -/
def «2007도7140-1» : Facts := { charge := .falseFact, truth := some .falsehood }

/-- 2007도8155-1 (선고 20080214). [파기환송(심리미진): 전파가능성 미심리라 기대값 undetermined] 원심은 일대일 비밀대화라는 이유로 공연성을 부정했다. 대법원은 인터넷 일대일 대화이거나 상대방이 비밀을 지키겠다고 했다는 사정만으로 전파가능성이 없다고 할 수 없다고 보았다. 대화 경위, 관계, 이후 태도 등을 심리해 전파가능성을 판단해야 한다며 파기환송(심리미진·공연성 법리오해)했다. -/
def «2007도8155-1» : Facts := { charge := .netFalse, audience := .few none }

/-- 2008도1433-1 (선고 20080710). 원심은 모욕적 언사라고 보기 어렵다며 무죄를 선고했다. 대법원은 해당 표현이 모욕적 언사일 수는 있으나 게시 동기·경위, 피해자를 구체적으로 지칭하지 않은 점, 1회의 경미한 표현으로 비중이 작은 점, 게시 장소의 성격 등에 비추어 사회상규에 위배되지 않는다고 보았다. 이유는 달리하나 무죄 결론을 수긍했다. -/
def «2008도1433-1» : Facts := { charge := .insult, isFact := false, socialNorm := true }

/-- 2008도6999-1 (선고 20081023). [허위성은 다툼 없음(원심 인정, 상고이유는 비방 목적·제310조): truth := falsehood] 비방 목적과 명예훼손 범의를 인정해 유죄로 본 원심을 수긍했다. 비방 목적이 필요한 구법 제61조 제2항에는 제310조가 적용되지 않고, 글이 비방으로 일관해 정당행위도 아니라며 상고를 기각했다. -/
def «2008도6999-1» : Facts := { charge := .netFalse, truth := some .falsehood }

/-- 2008도6728-1 (선고 20081127). 일부 소비자의 구매가 소극적이 될 여지가 있더라도 일본 기업이 되었다는 적시는 가치중립적 표현으로서 사회통념상 피해 회사의 사회적 평가를 침해할 명예훼손적 표현이 아니다. 공연성·허위 인식도 증명 부족이라며 무죄를 유지한 원심을 수긍하고 검사 상고를 기각했다. -/
def «2008도6728-1» : Facts := { charge := .falseFact, audience := .few (some false), defamatory := false, knewFalsity := false }

/-- 2009도6687-1 (선고 20090924). 누구든지 범죄가 있다고 생각하면 고발할 수 있으므로 고발 사실 자체만으로 고발인의 사회적 평가가 침해될 가능성이 없고, 고발 동기·경위가 불순하다는 사정이 함께 알려져야 한다. 피고인이 동기·경위도 언급했는지 심리하지 않고 유죄로 본 원심을 직권으로 파기환송(법리오해·심리미진)했다. -/
def «2009도6687-1» : Facts := { charge := .falseFact, defamatory := false, truth := some .falsehood }

/-- 2010도8265-1 (선고 20101111). 유포 사실이 불특정 또는 다수인에게 전파될 가능성이 없다는 이유로 명예훼손 공소사실을 무죄로 본 원심을 수긍하고 검사 상고를 기각했다. -/
def «2010도8265-1» : Facts := { charge := .fact, audience := .few (some false) }

/-- 2011도6904-1 (선고 20110818). 문자 내용은 '지청에서 공소외 2를 구속하고 군수를 조사 중'이라는 취지일 뿐 '지청장 또는 구성원이 그 내용을 알린다'는 사실이 곧바로 유추되지 않고, 다수 기자도 발신자를 몰랐다. 지청장 등의 사회적 평가를 저하시킬 구체적 사실 적시가 없는데도 유죄로 본 원심을 법리오해로 파기환송했다. -/
def «2011도6904-1» : Facts := { charge := .falseFact, defamatory := false, truth := some .falsehood }

/-- 2011도11226-2 (선고 20140327). 글은 허위사실을 적시한 것이나 위법한 진압명령에 불복하기로 했다는 취지로서 전경들의 사회적 평가를 객관적으로 저하시키지 않는다. 게시 목적이 집회 참여 독려에 있고 일반인 인식상 전경 개개인의 평가가 근본적으로 변동되지 않는다며 유죄로 본 원심을 파기환송했다. -/
def «2011도11226-2» : Facts := { charge := .falseFact, defamatory := false, truth := some .falsehood }

/-- 98도2188-1 (선고 20000225). 합성사진과 '친일매국' 문구는 기사에 적시된 기초사실에 대한 의견·논평을 강조하는 표현에 불과하다. 이를 별도 허위사실 적시라는 검사 주장을 배척한 원심을 지지했다. -/
def «98도2188-1» : Facts := { charge := .pressFalse, isFact := false }

/-- 98도2188-2 (선고 20000225). 시 공무원들이 시장의 뜻을 전달한 뒤 사무국장이 사직한 사정 등에 비추어 '해직' 사실은 허위로 볼 수 없고 진실이라 믿을 상당한 이유도 있다. 공익 목적의 기사로 비방 목적도 인정되지 않는다며 무죄로 본 원심을 지지했다. -/
def «98도2188-2» : Facts := { charge := .pressFalse, truth := some .mainlyTrue, knewFalsity := false, slanderPurpose := false, publicInterest := some true, belief := some .reasonable }

/-- 99도5407-1 (선고 20001010). 보도자료 내용이 허위이고 미필적 인식도 있으며, 기자들에게 배포한 행위에 공연성이 있다. 교사 66명 중 37명 규모의 동지회는 구성원이 특정되어 있어 소속 교사 전원의 명예가 훼손되었다고 본 원심을 지지했다. -/
def «99도5407-1» : Facts := { charge := .falseFact, truth := some .falsehood }

/-- 2001도5008-1 (선고 20011127). 1998년 6월 중순경 명예훼손 부분을 유죄로 인정한 원심에 채증법칙 위배 등 잘못이 없다고 보았다. 다만 경합범 관계로 원심판결 전부가 파기되었다. 적용 법조항은 판결문에 명시되지 않음. -/
def «2001도5008-1» : Facts := { charge := .fact }

/-- 2001도7095-1 (선고 20021210). 출판물로 적시한 사실이 허위이고 비방 목적이 넉넉히 인정된다며 유죄로 본 원심을 지지했다. 허위사실 적시이므로 제310조가 적용될 여지가 없고, 동기·목적·수단 등에 비추어 제20조 정당행위도 아니라고 보았다. -/
def «2001도7095-1» : Facts := { charge := .pressFalse, truth := some .falsehood, publicInterest := some false, belief := some .no }

/-- 2003도6036-1 (선고 20031226). 적시 사실이 허위가 아니고 공공의 이익에 관한 것이어서 비방 목적이 부인되므로 제309조 제1항에 해당하지 않는다. 제307조 제1항에 해당하더라도 제310조로 위법성이 조각된다. 비방 목적을 인정해 유죄로 본 원심을 파기환송(채증법칙 위반·법리오해). -/
def «2003도6036-1» : Facts := { charge := .pressFact, truth := some .truth, knewFalsity := false, slanderPurpose := false, publicInterest := some true, belief := some .proven }

/-- 2004도1497-1 (선고 20040528). 비방 취지가 내용의 주조를 이루고 불특정 다수가 보는 홈페이지에 게재한 점에서 '오로지 공공의 이익에 관한 때'가 아니라고 본 원심을 지지했다. 수단·방법의 상당성과 긴급성·불가피성이 없어 제20조 정당행위도 부정했다. -/
def «2004도1497-1» : Facts := { charge := .fact, publicInterest := some false }

/-- 2005도2316-1 (선고 20050610). 성명이 명시되지 않았어도 표현 내용을 주위사정과 종합하면 피해자를 특정할 수 있고 경남 교육계의 많은 사람이 이를 알 수 있어 피해자가 특정되었다고 본 원심을 지지했다. 허위사실 출판물 명예훼손이므로 제310조 주장도 배척했다. -/
def «2005도2316-1» : Facts := { charge := .pressFalse, truth := some .falsehood }

/-- 2004도207-1 (선고 20060414). 책자 기재사실 대부분이 허위라고 단정할 증거가 없고 일부 부정확하거나 과장된 표현이 있어도 허위로 볼 수 없다며 무죄를 선고한 원심을 지지했다. -/
def «2004도207-1» : Facts := { charge := .pressFalse, truth := some .mainlyTrue }

/-- 2004도207-2 (선고 20060414). 원심이 판시 사정을 들어 종교단체를 비방할 목적이 있었다고 보기 어렵다고 한 판단을 정당하다고 보았다. -/
def «2004도207-2» : Facts := { charge := .pressFalse, slanderPurpose := false }

/-- 2005도3112-1 (선고 20061013). 공인의 공적 활동과 밀접한 사안에 관하여 진실을 공표한 기사이므로 공공의 이익에 관한 것이고 비방 목적을 인정하기 어렵다. 일부 감정적·원색적 표현을 근거로 비방 목적을 인정한 원심은 언론의 감시·비판 기능을 지나치게 위축시킨다며 파기환송(법리오해·채증법칙 위반). -/
def «2005도3112-1» : Facts := { charge := .netFact, truth := some .truth, slanderPurpose := false, publicInterest := some true, belief := some .proven }

/-- 2006도8915-1 (선고 20070222). 공소사실과 같은 '양아치' 발언은 증명이 부족하다고 본 원심의 사실인정을 지지했다. 인정되는 '부모가 그런 식이니 자식도 그런 것이다'라는 말은 상대방 기분이 다소 상할 수 있어도 내용이 너무 막연하여 명예감정을 해하는 모욕에 해당하지 않는다고 보았다. -/
def «2006도8915-1» : Facts := { charge := .insult, contemptuous := false }

/-- 2006도6322-1 (선고 20070713). 신문광고 내용은 의견 표명이 아니라 구체적 사실 적시이고, 객관적 사실에 배치되어 허위이며, 비방 목적도 인정된다고 본 원심을 지지했다. -/
def «2006도6322-1» : Facts := { charge := .pressFalse, truth := some .falsehood }

/-- 2006도6049-1 (선고 20080314). 원심은 적시 사실이 진실이고 학교운영의 공공성·투명성 확보 목적이라며 제310조로 무죄를 선고했다. 대법원은 피해자 거주지 앞에서 주소까지 명시한 점에서 오로지 공공의 이익에 관한 것으로 볼 수 없다며 파기환송(제310조 법리오해). -/
def «2006도6049-1» : Facts := { charge := .fact, truth := some .truth, publicInterest := some false, belief := some .proven }

/-- 2008도2422-1 (선고 20080710). 우회적 댓글도 허위사실을 구체적으로 암시하여 사실 적시에 해당하고, 불특정 다수가 확인할 수 있어 공연성이 있다. 소문만 듣고 진위 확인 없이 명예를 심각하게 훼손하는 댓글을 단 이상 비방 목적과 고의도 인정된다며 원심을 지지했다. -/
def «2008도2422-1» : Facts := { charge := .netFalse, truth := some .falsehood }

/-- 2006도7915-1 (선고 20081113). 메모, 감사자 견해에 대한 상급자들의 무반박, 토론 개최 의문 등에 비추어 국장 지시로 감사가 중단되었다는 공표사실은 허위가 아니거나 허위라는 점에 합리적 의심이 충분하다. 허위사실 적시로 보기 어렵다고 한 원심을 지지했다. -/
def «2006도7915-1» : Facts := { charge := .pressFalse, truth := some .unproven, knewFalsity := false }

/-- 2006도7915-2 (선고 20081113). 원심이 사실 적시를 부정한 것은 잘못이나, 피고인이 구체성 있는 소명자료를 제시했고 검사가 이를 탄핵하지 못해 허위 증명이 없다. 설령 허위라도 외압이 있었다고 믿을 상당한 근거가 있어 허위 인식이 인정되지 않으므로 원심의 잘못은 결론에 영향이 없다. -/
def «2006도7915-2» : Facts := { charge := .pressFalse, truth := some .unproven, knewFalsity := false, belief := some .reasonable }

/-- 2006도7915-3 (선고 20081113). 허위가 아니거나 허위 인식이 없어 제309조 제1항으로 인정할 수 있는지 보더라도, 공표 행위는 공공의 이익을 위한 것이어서 비방 목적이 부인된다고 본 원심을 지지했다. -/
def «2006도7915-3» : Facts := { charge := .pressFalse, slanderPurpose := false, publicInterest := some true, belief := some .reasonable }

/-- 2008도8917-1 (선고 20081211). 원심은 피해자가 주택공사와 유착해 부당 이익을 취한 것처럼 오인받을 수 있는 모욕적 언사라고 보았다. 대법원은 전후 문맥상 새 대표회의 구성 배경을 강조하기 위한 사회적으로 용납할 수 있는 비판일 뿐 추상적 판단이나 경멸적 감정 표현이 아니라며 파기환송(모욕 법리오해). -/
def «2008도8917-1» : Facts := { charge := .insult, isFact := false, contemptuous := false }

/-- 2009도8949-1 (선고 20091112). 비방 목적으로 허위 기사 재료를 기자에게 제공하여 진실로 오신한 기자가 기사를 작성·공표한 이상 제보자는 출판물 명예훼손 죄책을 면할 수 없다고 본 원심을 지지했다. -/
def «2009도8949-1» : Facts := { charge := .pressFalse, truth := some .falsehood }

/-- 2010도17237-1 (선고 20110902). 이 부분 보도는 정부가 협상에 필요한 만큼 미국 도축시스템 실태를 알지 못했다는 주관적 평가로서 비판·의견 제시에 해당하여 사실 적시가 아니라고 본 원심을 지지했다. -/
def «2010도17237-1» : Facts := { charge := .falseFact, isFact := false }

/-- 2010도17237-2 (선고 20110902). 허위로 인정되는 보도 내용은 광우병 위험성에 관한 것으로 공직자 개인의 명예와 직접 연관이 없고 악의적이거나 현저히 상당성을 잃은 공격도 아니다. 피해자 개인의 명예를 훼손한다는 인식, 즉 명예훼손 고의를 인정하기 어렵다고 본 원심을 지지했다. -/
def «2010도17237-2» : Facts := { charge := .falseFact, intent := false, truth := some .falsehood, publicInterest := some true }

/-- 2010도2690-1 (선고 20120509). 분담금은 이미 14채 수입금을 포함해 산출되어 더 인하가 불가능함을 피고인들이 미필적으로 인식하고도 안내문을 배포했으므로 허위사실 적시 명예훼손이다. 진실이라 믿을 상당한 이유도 없고 제310조도 적용되지 않는다고 본 원심을 지지했다. -/
def «2010도2690-1» : Facts := { charge := .falseFact, truth := some .falsehood, belief := some .no }

/-- 2011도15631-1 (선고 20140327). 발언이 여성 아나운서에게 수치심과 분노를 일으키는 경멸적 표현이라는 원심 판단은 수긍했다. 그러나 '여성 아나운서'는 경계가 불분명하고 결속력이 약한 큰 집단이어서 비난이 개별 구성원에 이르러 희석되므로 고소인 154명 개개인에 대한 모욕으로 보기 어렵다며 유죄 원심을 파기환송(집단표시 모욕 법리오해). -/
def «2011도15631-1» : Facts := { charge := .insult, identified := false }

/-- 99도4757-1 (선고 20000225). 파기환송(법리오해·증거 없는 사실인정). 원심은 표현 전부를 허위사실 적시로 보았으나, 대법원은 적시 사실이 진실에 부합하거나(부자 세습, 목재소 부지 등 중요 부분 진실) 허위 입증이 없거나 순수한 의견 표명에 불과하다고 보았다. 고소인들의 결론적 부인 진술만으로는 허위 입증이 부족하다. -/
def «99도4757-1» : Facts := { charge := .falseFact, truth := some .unproven }

/-- 99도4757-2 (선고 20000225). 파기환송. 혼합의견의 전제 사실들이 허위라고 단정할 수 없으므로 허위사실 적시 명예훼손으로 처벌할 수 없다고 보아 원심 유죄 판단을 배척하였다. -/
def «99도4757-2» : Facts := { charge := .falseFact, truth := some .unproven }

/-- 99도4757-3 (선고 20000225). 파기환송. '사장총장' 표현은 전제 사실을 알 수 없어 허위사실 적시라 할 수 없고, 회유·협박 부분은 기록상 객관적 사실에 부합한다고 보아 원심 유죄 판단을 배척하였다. -/
def «99도4757-3» : Facts := { charge := .falseFact, truth := some .truth }

/-- 2001도1012-1 (선고 20010612). 원심이 정당행위와 제310조 위법성조각을 모두 부정한 판단을 지지하였다. 피해자를 비방하면 노사협상에서 유리하리라는 동기로 한 행위로서 공공의 이익을 위한 사실 적시라 볼 수 없다. -/
def «2001도1012-1» : Facts := { charge := .fact, publicInterest := some false }

/-- 2001도1012-2 (선고 20010612). 원심은 피고인들이 피해자를 모욕하거나 명예를 훼손하였다고 인정하고 동기·목적의 정당성과 수단의 상당성이 없어 정당행위가 아니라고 보았으며 대법원이 이를 지지하였다. -/
def «2001도1012-2» : Facts := { charge := .fact }

/-- 2000도3045-1 (선고 20020628). [기사화를 부탁하거나 고도로 예상한 사정이 없어 출판물 이용을 피고인에게 귀속할 수 없음: press := false] 파기환송(법리오해). 피고인은 분쟁을 야당 의원을 통해 정치적으로 해결하려 한 것일 뿐 기사화를 특별히 부탁했거나 기사화가 고도로 예상되는 사정이 없으므로, 국회의원의 공개로 신문에 보도되었더라도 출판물에 의한 명예훼손죄 책임을 물을 수 없다. 원심 유죄 판단 배척. -/
def «2000도3045-1» : Facts := { charge := .pressFalse, truth := some .falsehood, press := false }

/-- 2000도3045-2 (선고 20020628). 원심이 제보 내용을 모두 허위로 보고, 자기 주장을 공적으로 인정받으려는 욕심에서 진실이라는 확신 없이 기자들에게 함부로 제보하였으므로 허위 인식이 있다고 한 판단과 비방 목적 인정을 지지하였다. 다만 제1항 파기로 경합범 전체가 파기되었다. -/
def «2000도3045-2» : Facts := { charge := .pressFalse, truth := some .falsehood }

/-- 2002도7420-1 (선고 20030513). 파기환송(사실 적시 법리오해). 원심은 장래 사실로서 의견 진술 또는 가치판단에 불과하다며 무죄로 보았으나, 대법원은 발언 경위(진정사건 내사종결, 며칠 후 '구속되었다'고 말함 등)에 비추어 현재 사실에 대한 주장을 포함한 사실 적시라고 보았다. -/
def «2002도7420-1» : Facts := { charge := .falseFact, truth := some .falsehood }

/-- 2003도6675-1 (선고 20040213). 원심이 기사 중요 부분이 객관적 사실과 합치되고 제목은 과장·비유적 표현에 불과하여 전체적으로 허위사실 적시가 아니라며 무죄로 한 판단을 지지하고 검사 상고를 기각하였다. -/
def «2003도6675-1» : Facts := { charge := .pressFalse, truth := some .mainlyTrue }

/-- 2003도4934-1 (선고 20040625). 원심이 상대방이 사회적 영향력과 전파력 있는 사람들이어서 피해가 심각하고, 수단·방법의 상당성 및 법익균형성이 없어 정당행위·정당방위가 아니라고 한 판단을 지지하였다. -/
def «2003도4934-1» : Facts := { charge := .fact }

/-- 2003도4934-3 (선고 20040625). 원심이 모욕죄에는 제310조가 적용될 여지가 없고, 공익보다 비방 목적이 강하여 정당행위도 아니라고 한 판단을 지지하였다. 피해자를 대면할 때만 모욕죄가 성립한다는 주장을 배척하였다. -/
def «2003도4934-3» : Facts := { charge := .insult, isFact := false }

/-- 2003도4934-4 (선고 20040625). 원심이 전문진술 조서의 증거능력을 부정하고, 나머지 증거로는 공소외7이 들은 말을 전파할 개연성이 인정되지 않는다며 무죄로 한 판단을 지지하고 검사 상고를 기각하였다. -/
def «2003도4934-4» : Facts := { charge := .fact, audience := .few (some false) }

/-- 2004도1388-1 (선고 20050715). 원심이 오로지 공공의 이익에 관한 때가 아니라며 제310조 주장을 배척하고 유죄로 한 판단을 지지하였다. -/
def «2004도1388-1» : Facts := { charge := .fact, publicInterest := some false }

/-- 2004도1388-2 (선고 20050715). 파기환송(위법성조각사유 법리오해). 원심은 고소사건 결과를 알리려는 목적이라며 공익성을 부정하였으나, 대법원은 내용이 대체로 객관적 사실과 일치하고 의혹 해명이라는 동기, 제한된 배포 범위, 표현 방법 등에 비추어 오로지 공공의 이익을 위하여 진실한 사실을 적시한 경우라고 보았다. -/
def «2004도1388-2» : Facts := { charge := .fact, truth := some .mainlyTrue, publicInterest := some true, belief := some .proven }

/-- 2003도4735-1 (선고 20060427). 원심이 문건 내용이 객관적 사실에 합치하고 발송 동기가 주민들의 적정한 결정을 위한 것이라며 위법성 조각을 인정한 판단을 지지하고 검사 상고를 기각하였다. -/
def «2003도4735-1» : Facts := { charge := .fact, truth := some .truth, publicInterest := some true, belief := some .proven }

/-- 2006도648-1 (선고 20060825). 원심의 사실 적시 및 비방 목적 인정을 지지하였다. 정보통신망을 통한 명예훼손이나 허위사실 적시 명예훼손에는 제310조가 적용되지 않고, 게시물 내용을 진실로 믿은 데 정당한 이유도 없다고 보았다. charge는 구 정보통신망법 제61조 제2항과 형법 제309조 제2항의 병합. -/
def «2006도648-1» : Facts := { charge := .netFalse, truth := some .falsehood, belief := some .no }

/-- 2006도648-2 (선고 20060825). 원심이 주위적 공소사실(309-2)에 대해 기사 내용이 허위라 할 수 없다며 무죄로 한 판단과, 공익 목적의 기사로서 비방 목적이 없다고 한 판단을 모두 지지하고 검사 상고를 기각하였다. -/
def «2006도648-2» : Facts := { charge := .pressFact, truth := some .truth, slanderPurpose := false, publicInterest := some true }

/-- 2004도5288-1 (선고 20061026). 파기환송(비방 목적 법리오해). 원심은 '비리' 부분이 글의 취지와 필연적 관련이 없고 범죄 인상을 줄 수 있다며 비방 목적을 인정했으나, 대법원은 피해자·피고인의 지위, 적시 내용, 게재 동기와 게시판 성격 등에 비추어 공익을 위한 것으로서 비방 목적을 단정할 수 없다고 보았다. -/
def «2004도5288-1» : Facts := { charge := .netFact, slanderPurpose := false, publicInterest := some true }

/-- 2006도8544-1 (선고 20070510). 간판 일부를 편집하였어도 일반 시청자가 대상 업체를 충분히 인식할 수 있어 피해자가 특정되고 명예훼손 고의도 인정된다는 원심 판단을 지지하였다. 기자회견문 내용이 진실이 아님에도 진위 확인 없이 독자 취재처럼 단정 보도하였으므로, 신속 보도 필요나 취재원 신빙성 담보 등 특단의 사정이 없는 한 진실이라 믿을 상당한 이유가 없다. -/
def «2006도8544-1» : Facts := { charge := .fact, truth := some .falsehood, belief := some .no }

/-- 2007도5077-1 (선고 20071025). 동성애자라고 공개적으로 밝히는 경우 사회적으로 상당한 주목을 받는 점, 피해자를 괴롭히기 위하여 게재한 점 등에 비추어 명예훼손 행위에 해당한다고 본 원심을 지지하였다. 사건명은 정보통신망법위반(명예훼손)이나 판결문에 항 구분이 명시되지 않음(허위 사실 전제로 보아 net70-2로 분류). -/
def «2007도5077-1» : Facts := { charge := .netFalse, truth := some .falsehood }

/-- 2006도2074-1 (선고 20071214). 파기환송(법리오해·심리미진). 원심은 유죄로 보았으나, 대법원은 발언·유인물이 대체로 진실이거나 비판적 의견이고, 진실 여부가 다소 불명확한 부분도 진실이라 믿을 상당한 이유가 있으며, 조합원들의 공공 이익에 관한 것이어서 위법성이 조각된다고 보았다. -/
def «2006도2074-1» : Facts := { charge := .fact, truth := some .mainlyTrue, publicInterest := some true, belief := some .reasonable }

/-- 2008도1421-1 (선고 20080612). 파기환송(법리오해·증거 없는 사실인정). 원심은 허위사실 적시로 보았으나 진실한 사실이 무엇인지 기재가 없고, 피해자 진술로도 허위 입증이 부족하며, 오히려 조합장이 관광 위주의 해외여행을 조합경비로 다녀온 사실이 인정되므로 허위사실 적시 명예훼손이 성립하지 않는다. -/
def «2008도1421-1» : Facts := { charge := .falseFact, truth := some .unproven }

/-- 2007도1220-1 (선고 20081009). 원심이 허위 입증이 없다며 무죄로 한 판단을 지지하였다. '이단 중에 이단'은 사실 적시가 아니고, 피가름 부분도 혼음 교리 교육 사실을 적시하였다고 단정할 수 없으며, 직권으로 제307조 제1항을 인정하지 않은 것도 위법이 아니라며 검사 상고를 기각하였다. -/
def «2007도1220-1» : Facts := { charge := .falseFact, truth := some .unproven }

/-- 2008도6342-1 (선고 20081113). 파기환송(위법성조각 법리오해). 원심은 피고인 개인에 대한 폭행사건이라며 공익성을 부정했으나, 대법원은 관리회 대표의 공적 업무와 밀접한 사안에 관하여 진실을 간략히 공표한 것으로 공공의 이익에 관한 것이라 보았다. -/
def «2008도6342-1» : Facts := { charge := .fact, truth := some .truth, publicInterest := some true, belief := some .proven }

/-- 2009도4949-1 (선고 20101028). 파기환송(범의 법리오해). 원심은 무효심결 이후이고 침해 주장 구성이 피해자 등록고안에도 있다는 이유로 허위 인식을 인정했으나, 대법원은 특허권자는 통상 권리가 유효하다고 믿는 것이 보통이고 무효심결이 확정되지 않은 상태에서 통상의 기술자가 아닌 피고인이 무효사유를 알았다고 단정하기 어렵고, 침해라고 판단할 여지도 있어 허위 인식이 없다고 보았다. 업무방해 부분도 같은 법리. -/
def «2009도4949-1» : Facts := { charge := .netFalse, truth := some .falsehood, knewFalsity := false }

/-- 2009도4949-2 (선고 20101028). 파기환송(범의 법리오해). 원심은 무효심결 이후이고 침해 주장 구성이 피해자 등록고안에도 있다는 이유로 허위 인식을 인정했으나, 대법원은 특허권자는 통상 권리가 유효하다고 믿는 것이 보통이고 무효심결이 확정되지 않은 상태에서 통상의 기술자가 아닌 피고인이 무효사유를 알았다고 단정하기 어렵고, 침해라고 판단할 여지도 있어 허위 인식이 없다고 보았다. 업무방해 부분도 같은 법리. -/
def «2009도4949-2» : Facts := { charge := .falseFact, truth := some .falsehood, knewFalsity := false }

/-- 2011도1147-1 (선고 20110610). 피해자가 대표이사 지위를 허위로 고지하고 다닌 이상 '허위사실 유포' 기재는 거짓의 사실이 아니고 허위 인식 입증도 없으며, 단체 회원들의 공공의 이익에 관한 것이어서 비방 목적도 없다. 원심의 판단누락은 판결에 영향이 없다며 검사 상고를 기각하였다. 제명 사실 적시 부분도 공익 관련으로 비방 목적 부정. -/
def «2011도1147-1» : Facts := { charge := .netFalse, truth := some .truth, knewFalsity := false, slanderPurpose := false, publicInterest := some true }

/-- 2010도7497-1 (선고 20110908). 파기환송(법리오해·심리미진). 원심은 공소외2를 통한 전파가능성과 미필적 용인을 인정해 유죄로 보았으나, 대법원은 녹취록의 증거능력을 부정하고, 발언 자체도 과거 정신과 진료 여부를 물은 것으로 볼 여지가 있어 범의를 단정하기 어려우며, 피해자 모와 가까운 이웃과 피고인 일행만 있던 4명의 자리로서 전파가능성이 없어 공연성이 없다고 보았다. -/
def «2010도7497-1» : Facts := { charge := .falseFact, audience := .few (some false), intent := false }

/-- 2012도13189-1 (선고 20130110). 파기환송(집단표시 모욕 법리오해). 원심은 카페 회원인 피해자에 대한 모욕을 유죄로 인정했으나, 대법원은 가입이 쉽고 회원 수가 3만6천여 명이며 익명으로 활동하는 카페 회원 일반을 대상으로 한 글이어서 개별 회원인 피해자에 이르러서는 비난이 희석되어 사회적 평가에 영향을 미칠 정도가 아니고, 피해자를 모욕할 고의도 보기 어렵다고 하였다. -/
def «2012도13189-1» : Facts := { charge := .insult, isFact := false, identified := false, intent := false }

/-- 2012도13718-1 (선고 20140904). 파기환송(법리오해·증거 없는 사실인정). 원심은 국수를 먹은 직후 뇌출혈로 다음날 사망했다는 사실과 다르다며 유죄로 보았으나, 대법원은 냉면도 국수의 일종이고 뇌출혈과 중풍은 혼용되며 즉사와 다음날 사망 사이에 사회적 평가 침해의 유의미한 차이가 없어, 중요 부분이 진실에 합치하거나 허위 증명이 없다고 보았다. -/
def «2012도13718-1» : Facts := { charge := .falseFact, defamatory := false, truth := some .mainlyTrue, publicInterest := some true }

/-- 2012도13718-2 (선고 20140904). 부첩관계를 인정할 직접 증거가 없는데도 진위 확인 노력 없이 단정적·반복적으로 강연하였으므로 허위 인식이 있고 믿은 데 정당한 이유도 없다며 원심의 유죄 판단을 지지하였다. 다만 포괄일죄 관계로 명예훼손 부분 전부가 파기되었다. -/
def «2012도13718-2» : Facts := { charge := .falseFact, truth := some .falsehood, belief := some .no }

theorem «99도3048-1_ok» : calibrated «99도3048-1» = notGuilty := by decide
theorem «99도3048-2_ok» : calibrated «99도3048-2» = notGuilty := by decide
theorem «99도5734-1_ok» : calibrated «99도5734-1» = guilty := by decide
theorem «2000도329-1_ok» : calibrated «2000도329-1» = guilty := by decide
theorem «2003도3606-1_ok» : calibrated «2003도3606-1» = notGuilty := by decide
theorem «2004도340-1_ok» : calibrated «2004도340-1» = guilty := by decide
theorem «2004도340-2_ok» : calibrated «2004도340-2» = guilty := by decide
theorem «2004도3912-1_ok» : calibrated «2004도3912-1» = guilty := by decide
theorem «2005도5068-1_ok» : calibrated «2005도5068-1» = notGuilty := by decide
theorem «2005도2049-1_ok» : calibrated «2005도2049-1» = guilty := by decide
theorem «2006도4407-1_ok» : calibrated «2006도4407-1» = notGuilty := by decide
theorem «2004도1632-1_ok» : calibrated «2004도1632-1» = notGuilty := by decide
theorem «2004도1632-2_ok» : calibrated «2004도1632-2» = notGuilty := by decide
theorem «2007도1307-1_ok» : calibrated «2007도1307-1» = guilty := by decide
theorem «2006도5924-1_ok» : calibrated «2006도5924-1» = notGuilty := by decide
theorem «2007도9885-1_ok» : calibrated «2007도9885-1» = notGuilty := by decide
theorem «2008도6515-1_ok» : calibrated «2008도6515-1» = guilty := by decide
theorem «2008도6515-3_ok» : calibrated «2008도6515-3» = notGuilty := by decide
theorem «2007도5312-2_ok» : calibrated «2007도5312-2» = notGuilty := by decide
theorem «2009도156-1_ok» : calibrated «2009도156-1» = notGuilty := by decide
theorem «2010도2877-1_ok» : calibrated «2010도2877-1» = notGuilty := by decide
theorem «2010도2877-2_ok» : calibrated «2010도2877-2» = notGuilty := by decide
theorem «2013도12430-1_ok» : calibrated «2013도12430-1» = guilty := by decide
theorem «99도4579-1_ok» : calibrated «99도4579-1» = notGuilty := by decide
theorem «99도5622-1_ok» : calibrated «99도5622-1» = notGuilty := by decide
theorem «2001도3594-1_ok» : calibrated «2001도3594-1» = notGuilty := by decide
theorem «2002도3570-1_ok» : calibrated «2002도3570-1» = guilty := by decide
theorem «2003도3972-1_ok» : calibrated «2003도3972-1» = notGuilty := by decide
theorem «2003도5370-1_ok» : calibrated «2003도5370-1» = guilty := by decide
theorem «2003도2137-1_ok» : calibrated «2003도2137-1» = guilty := by decide
theorem «2003도2137-2_ok» : calibrated «2003도2137-2» = notGuilty := by decide
theorem «2003도2137-3_ok» : calibrated «2003도2137-3» = notGuilty := by decide
theorem «2004도2880-1_ok» : calibrated «2004도2880-1» = notGuilty := by decide
theorem «2004도6371-1_ok» : calibrated «2004도6371-1» = guilty := by decide
theorem «2004도6371-2_ok» : calibrated «2004도6371-2» = guilty := by decide
theorem «2006도4486-1_ok» : calibrated «2006도4486-1» = guilty := by decide
theorem «2004도4573-1_ok» : calibrated «2004도4573-1» = notGuilty := by decide
theorem «2004도4573-2_ok» : calibrated «2004도4573-2» = notGuilty := by decide
theorem «2007도7140-1_ok» : calibrated «2007도7140-1» = guilty := by decide
theorem «2007도8155-1_ok» : calibrated «2007도8155-1» = undetermined := by decide
theorem «2008도1433-1_ok» : calibrated «2008도1433-1» = notGuilty := by decide
theorem «2008도6999-1_ok» : calibrated «2008도6999-1» = guilty := by decide
theorem «2008도6728-1_ok» : calibrated «2008도6728-1» = notGuilty := by decide
theorem «2009도6687-1_ok» : calibrated «2009도6687-1» = notGuilty := by decide
theorem «2010도8265-1_ok» : calibrated «2010도8265-1» = notGuilty := by decide
theorem «2011도6904-1_ok» : calibrated «2011도6904-1» = notGuilty := by decide
theorem «2011도11226-2_ok» : calibrated «2011도11226-2» = notGuilty := by decide
theorem «98도2188-1_ok» : calibrated «98도2188-1» = notGuilty := by decide
theorem «98도2188-2_ok» : calibrated «98도2188-2» = notGuilty := by decide
theorem «99도5407-1_ok» : calibrated «99도5407-1» = guilty := by decide
theorem «2001도5008-1_ok» : calibrated «2001도5008-1» = guilty := by decide
theorem «2001도7095-1_ok» : calibrated «2001도7095-1» = guilty := by decide
theorem «2003도6036-1_ok» : calibrated «2003도6036-1» = notGuilty := by decide
theorem «2004도1497-1_ok» : calibrated «2004도1497-1» = guilty := by decide
theorem «2005도2316-1_ok» : calibrated «2005도2316-1» = guilty := by decide
theorem «2004도207-1_ok» : calibrated «2004도207-1» = notGuilty := by decide
theorem «2004도207-2_ok» : calibrated «2004도207-2» = notGuilty := by decide
theorem «2005도3112-1_ok» : calibrated «2005도3112-1» = notGuilty := by decide
theorem «2006도8915-1_ok» : calibrated «2006도8915-1» = notGuilty := by decide
theorem «2006도6322-1_ok» : calibrated «2006도6322-1» = guilty := by decide
theorem «2006도6049-1_ok» : calibrated «2006도6049-1» = guilty := by decide
theorem «2008도2422-1_ok» : calibrated «2008도2422-1» = guilty := by decide
theorem «2006도7915-1_ok» : calibrated «2006도7915-1» = notGuilty := by decide
theorem «2006도7915-2_ok» : calibrated «2006도7915-2» = notGuilty := by decide
theorem «2006도7915-3_ok» : calibrated «2006도7915-3» = notGuilty := by decide
theorem «2008도8917-1_ok» : calibrated «2008도8917-1» = notGuilty := by decide
theorem «2009도8949-1_ok» : calibrated «2009도8949-1» = guilty := by decide
theorem «2010도17237-1_ok» : calibrated «2010도17237-1» = notGuilty := by decide
theorem «2010도17237-2_ok» : calibrated «2010도17237-2» = notGuilty := by decide
theorem «2010도2690-1_ok» : calibrated «2010도2690-1» = guilty := by decide
theorem «2011도15631-1_ok» : calibrated «2011도15631-1» = notGuilty := by decide
theorem «99도4757-1_ok» : calibrated «99도4757-1» = notGuilty := by decide
theorem «99도4757-2_ok» : calibrated «99도4757-2» = notGuilty := by decide
theorem «99도4757-3_ok» : calibrated «99도4757-3» = notGuilty := by decide
theorem «2001도1012-1_ok» : calibrated «2001도1012-1» = guilty := by decide
theorem «2001도1012-2_ok» : calibrated «2001도1012-2» = guilty := by decide
theorem «2000도3045-1_ok» : calibrated «2000도3045-1» = notGuilty := by decide
theorem «2000도3045-2_ok» : calibrated «2000도3045-2» = guilty := by decide
theorem «2002도7420-1_ok» : calibrated «2002도7420-1» = guilty := by decide
theorem «2003도6675-1_ok» : calibrated «2003도6675-1» = notGuilty := by decide
theorem «2003도4934-1_ok» : calibrated «2003도4934-1» = guilty := by decide
theorem «2003도4934-3_ok» : calibrated «2003도4934-3» = guilty := by decide
theorem «2003도4934-4_ok» : calibrated «2003도4934-4» = notGuilty := by decide
theorem «2004도1388-1_ok» : calibrated «2004도1388-1» = guilty := by decide
theorem «2004도1388-2_ok» : calibrated «2004도1388-2» = notGuilty := by decide
theorem «2003도4735-1_ok» : calibrated «2003도4735-1» = notGuilty := by decide
theorem «2006도648-1_ok» : calibrated «2006도648-1» = guilty := by decide
theorem «2006도648-2_ok» : calibrated «2006도648-2» = notGuilty := by decide
theorem «2004도5288-1_ok» : calibrated «2004도5288-1» = notGuilty := by decide
theorem «2006도8544-1_ok» : calibrated «2006도8544-1» = guilty := by decide
theorem «2007도5077-1_ok» : calibrated «2007도5077-1» = guilty := by decide
theorem «2006도2074-1_ok» : calibrated «2006도2074-1» = notGuilty := by decide
theorem «2008도1421-1_ok» : calibrated «2008도1421-1» = notGuilty := by decide
theorem «2007도1220-1_ok» : calibrated «2007도1220-1» = notGuilty := by decide
theorem «2008도6342-1_ok» : calibrated «2008도6342-1» = notGuilty := by decide
theorem «2009도4949-1_ok» : calibrated «2009도4949-1» = notGuilty := by decide
theorem «2009도4949-2_ok» : calibrated «2009도4949-2» = notGuilty := by decide
theorem «2011도1147-1_ok» : calibrated «2011도1147-1» = notGuilty := by decide
theorem «2010도7497-1_ok» : calibrated «2010도7497-1» = notGuilty := by decide
theorem «2012도13189-1_ok» : calibrated «2012도13189-1» = notGuilty := by decide
theorem «2012도13718-1_ok» : calibrated «2012도13718-1» = notGuilty := by decide
theorem «2012도13718-2_ok» : calibrated «2012도13718-2» = guilty := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «99도3048-1_literal» : literal «99도3048-1» = notGuilty := by decide
theorem «99도3048-2_literal_fails» : literal «99도3048-2» ≠ notGuilty := by decide
theorem «99도5734-1_literal» : literal «99도5734-1» = guilty := by decide
theorem «2000도329-1_literal» : literal «2000도329-1» = guilty := by decide
theorem «2003도3606-1_literal_fails» : literal «2003도3606-1» ≠ notGuilty := by decide
theorem «2004도340-1_literal_fails» : literal «2004도340-1» ≠ guilty := by decide
theorem «2004도340-2_literal» : literal «2004도340-2» = guilty := by decide
theorem «2004도3912-1_literal» : literal «2004도3912-1» = guilty := by decide
theorem «2005도5068-1_literal» : literal «2005도5068-1» = notGuilty := by decide
theorem «2005도2049-1_literal_fails» : literal «2005도2049-1» ≠ guilty := by decide
theorem «2006도4407-1_literal» : literal «2006도4407-1» = notGuilty := by decide
theorem «2004도1632-1_literal_fails» : literal «2004도1632-1» ≠ notGuilty := by decide
theorem «2004도1632-2_literal» : literal «2004도1632-2» = notGuilty := by decide
theorem «2007도1307-1_literal» : literal «2007도1307-1» = guilty := by decide
theorem «2006도5924-1_literal» : literal «2006도5924-1» = notGuilty := by decide
theorem «2007도9885-1_literal_fails» : literal «2007도9885-1» ≠ notGuilty := by decide
theorem «2008도6515-1_literal_fails» : literal «2008도6515-1» ≠ guilty := by decide
theorem «2008도6515-3_literal» : literal «2008도6515-3» = notGuilty := by decide
theorem «2007도5312-2_literal» : literal «2007도5312-2» = notGuilty := by decide
theorem «2009도156-1_literal» : literal «2009도156-1» = notGuilty := by decide
theorem «2010도2877-1_literal» : literal «2010도2877-1» = notGuilty := by decide
theorem «2010도2877-2_literal» : literal «2010도2877-2» = notGuilty := by decide
theorem «2013도12430-1_literal» : literal «2013도12430-1» = guilty := by decide
theorem «99도4579-1_literal» : literal «99도4579-1» = notGuilty := by decide
theorem «99도5622-1_literal» : literal «99도5622-1» = notGuilty := by decide
theorem «2001도3594-1_literal» : literal «2001도3594-1» = notGuilty := by decide
theorem «2002도3570-1_literal» : literal «2002도3570-1» = guilty := by decide
theorem «2003도3972-1_literal» : literal «2003도3972-1» = notGuilty := by decide
theorem «2003도5370-1_literal» : literal «2003도5370-1» = guilty := by decide
theorem «2003도2137-1_literal» : literal «2003도2137-1» = guilty := by decide
theorem «2003도2137-2_literal» : literal «2003도2137-2» = notGuilty := by decide
theorem «2003도2137-3_literal» : literal «2003도2137-3» = notGuilty := by decide
theorem «2004도2880-1_literal» : literal «2004도2880-1» = notGuilty := by decide
theorem «2004도6371-1_literal» : literal «2004도6371-1» = guilty := by decide
theorem «2004도6371-2_literal» : literal «2004도6371-2» = guilty := by decide
theorem «2006도4486-1_literal» : literal «2006도4486-1» = guilty := by decide
theorem «2004도4573-1_literal» : literal «2004도4573-1» = notGuilty := by decide
theorem «2004도4573-2_literal» : literal «2004도4573-2» = notGuilty := by decide
theorem «2007도7140-1_literal» : literal «2007도7140-1» = guilty := by decide
theorem «2007도8155-1_literal_fails» : literal «2007도8155-1» ≠ undetermined := by decide
theorem «2008도1433-1_literal» : literal «2008도1433-1» = notGuilty := by decide
theorem «2008도6999-1_literal» : literal «2008도6999-1» = guilty := by decide
theorem «2008도6728-1_literal» : literal «2008도6728-1» = notGuilty := by decide
theorem «2009도6687-1_literal» : literal «2009도6687-1» = notGuilty := by decide
theorem «2010도8265-1_literal» : literal «2010도8265-1» = notGuilty := by decide
theorem «2011도6904-1_literal» : literal «2011도6904-1» = notGuilty := by decide
theorem «2011도11226-2_literal» : literal «2011도11226-2» = notGuilty := by decide
theorem «98도2188-1_literal» : literal «98도2188-1» = notGuilty := by decide
theorem «98도2188-2_literal» : literal «98도2188-2» = notGuilty := by decide
theorem «99도5407-1_literal» : literal «99도5407-1» = guilty := by decide
theorem «2001도5008-1_literal» : literal «2001도5008-1» = guilty := by decide
theorem «2001도7095-1_literal» : literal «2001도7095-1» = guilty := by decide
theorem «2003도6036-1_literal» : literal «2003도6036-1» = notGuilty := by decide
theorem «2004도1497-1_literal» : literal «2004도1497-1» = guilty := by decide
theorem «2005도2316-1_literal» : literal «2005도2316-1» = guilty := by decide
theorem «2004도207-1_literal_fails» : literal «2004도207-1» ≠ notGuilty := by decide
theorem «2004도207-2_literal» : literal «2004도207-2» = notGuilty := by decide
theorem «2005도3112-1_literal» : literal «2005도3112-1» = notGuilty := by decide
theorem «2006도8915-1_literal» : literal «2006도8915-1» = notGuilty := by decide
theorem «2006도6322-1_literal» : literal «2006도6322-1» = guilty := by decide
theorem «2006도6049-1_literal» : literal «2006도6049-1» = guilty := by decide
theorem «2008도2422-1_literal» : literal «2008도2422-1» = guilty := by decide
theorem «2006도7915-1_literal» : literal «2006도7915-1» = notGuilty := by decide
theorem «2006도7915-2_literal» : literal «2006도7915-2» = notGuilty := by decide
theorem «2006도7915-3_literal» : literal «2006도7915-3» = notGuilty := by decide
theorem «2008도8917-1_literal» : literal «2008도8917-1» = notGuilty := by decide
theorem «2009도8949-1_literal» : literal «2009도8949-1» = guilty := by decide
theorem «2010도17237-1_literal» : literal «2010도17237-1» = notGuilty := by decide
theorem «2010도17237-2_literal» : literal «2010도17237-2» = notGuilty := by decide
theorem «2010도2690-1_literal» : literal «2010도2690-1» = guilty := by decide
theorem «2011도15631-1_literal» : literal «2011도15631-1» = notGuilty := by decide
theorem «99도4757-1_literal_fails» : literal «99도4757-1» ≠ notGuilty := by decide
theorem «99도4757-2_literal_fails» : literal «99도4757-2» ≠ notGuilty := by decide
theorem «99도4757-3_literal» : literal «99도4757-3» = notGuilty := by decide
theorem «2001도1012-1_literal» : literal «2001도1012-1» = guilty := by decide
theorem «2001도1012-2_literal» : literal «2001도1012-2» = guilty := by decide
theorem «2000도3045-1_literal» : literal «2000도3045-1» = notGuilty := by decide
theorem «2000도3045-2_literal» : literal «2000도3045-2» = guilty := by decide
theorem «2002도7420-1_literal» : literal «2002도7420-1» = guilty := by decide
theorem «2003도6675-1_literal_fails» : literal «2003도6675-1» ≠ notGuilty := by decide
theorem «2003도4934-1_literal» : literal «2003도4934-1» = guilty := by decide
theorem «2003도4934-3_literal» : literal «2003도4934-3» = guilty := by decide
theorem «2003도4934-4_literal» : literal «2003도4934-4» = notGuilty := by decide
theorem «2004도1388-1_literal» : literal «2004도1388-1» = guilty := by decide
theorem «2004도1388-2_literal_fails» : literal «2004도1388-2» ≠ notGuilty := by decide
theorem «2003도4735-1_literal» : literal «2003도4735-1» = notGuilty := by decide
theorem «2006도648-1_literal» : literal «2006도648-1» = guilty := by decide
theorem «2006도648-2_literal» : literal «2006도648-2» = notGuilty := by decide
theorem «2004도5288-1_literal» : literal «2004도5288-1» = notGuilty := by decide
theorem «2006도8544-1_literal» : literal «2006도8544-1» = guilty := by decide
theorem «2007도5077-1_literal» : literal «2007도5077-1» = guilty := by decide
theorem «2006도2074-1_literal_fails» : literal «2006도2074-1» ≠ notGuilty := by decide
theorem «2008도1421-1_literal_fails» : literal «2008도1421-1» ≠ notGuilty := by decide
theorem «2007도1220-1_literal_fails» : literal «2007도1220-1» ≠ notGuilty := by decide
theorem «2008도6342-1_literal» : literal «2008도6342-1» = notGuilty := by decide
theorem «2009도4949-1_literal» : literal «2009도4949-1» = notGuilty := by decide
theorem «2009도4949-2_literal» : literal «2009도4949-2» = notGuilty := by decide
theorem «2011도1147-1_literal» : literal «2011도1147-1» = notGuilty := by decide
theorem «2010도7497-1_literal» : literal «2010도7497-1» = notGuilty := by decide
theorem «2012도13189-1_literal» : literal «2012도13189-1» = notGuilty := by decide
theorem «2012도13718-1_literal» : literal «2012도13718-1» = notGuilty := by decide
theorem «2012도13718-2_literal» : literal «2012도13718-2» = guilty := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("99도3048-1", «99도3048-1», notGuilty),
  ("99도3048-2", «99도3048-2», notGuilty),
  ("99도5734-1", «99도5734-1», guilty),
  ("2000도329-1", «2000도329-1», guilty),
  ("2003도3606-1", «2003도3606-1», notGuilty),
  ("2004도340-1", «2004도340-1», guilty),
  ("2004도340-2", «2004도340-2», guilty),
  ("2004도3912-1", «2004도3912-1», guilty),
  ("2005도5068-1", «2005도5068-1», notGuilty),
  ("2005도2049-1", «2005도2049-1», guilty),
  ("2006도4407-1", «2006도4407-1», notGuilty),
  ("2004도1632-1", «2004도1632-1», notGuilty),
  ("2004도1632-2", «2004도1632-2», notGuilty),
  ("2007도1307-1", «2007도1307-1», guilty),
  ("2006도5924-1", «2006도5924-1», notGuilty),
  ("2007도9885-1", «2007도9885-1», notGuilty),
  ("2008도6515-1", «2008도6515-1», guilty),
  ("2008도6515-3", «2008도6515-3», notGuilty),
  ("2007도5312-2", «2007도5312-2», notGuilty),
  ("2009도156-1", «2009도156-1», notGuilty),
  ("2010도2877-1", «2010도2877-1», notGuilty),
  ("2010도2877-2", «2010도2877-2», notGuilty),
  ("2013도12430-1", «2013도12430-1», guilty),
  ("99도4579-1", «99도4579-1», notGuilty),
  ("99도5622-1", «99도5622-1», notGuilty),
  ("2001도3594-1", «2001도3594-1», notGuilty),
  ("2002도3570-1", «2002도3570-1», guilty),
  ("2003도3972-1", «2003도3972-1», notGuilty),
  ("2003도5370-1", «2003도5370-1», guilty),
  ("2003도2137-1", «2003도2137-1», guilty),
  ("2003도2137-2", «2003도2137-2», notGuilty),
  ("2003도2137-3", «2003도2137-3», notGuilty),
  ("2004도2880-1", «2004도2880-1», notGuilty),
  ("2004도6371-1", «2004도6371-1», guilty),
  ("2004도6371-2", «2004도6371-2», guilty),
  ("2006도4486-1", «2006도4486-1», guilty),
  ("2004도4573-1", «2004도4573-1», notGuilty),
  ("2004도4573-2", «2004도4573-2», notGuilty),
  ("2007도7140-1", «2007도7140-1», guilty),
  ("2007도8155-1", «2007도8155-1», undetermined),
  ("2008도1433-1", «2008도1433-1», notGuilty),
  ("2008도6999-1", «2008도6999-1», guilty),
  ("2008도6728-1", «2008도6728-1», notGuilty),
  ("2009도6687-1", «2009도6687-1», notGuilty),
  ("2010도8265-1", «2010도8265-1», notGuilty),
  ("2011도6904-1", «2011도6904-1», notGuilty),
  ("2011도11226-2", «2011도11226-2», notGuilty),
  ("98도2188-1", «98도2188-1», notGuilty),
  ("98도2188-2", «98도2188-2», notGuilty),
  ("99도5407-1", «99도5407-1», guilty),
  ("2001도5008-1", «2001도5008-1», guilty),
  ("2001도7095-1", «2001도7095-1», guilty),
  ("2003도6036-1", «2003도6036-1», notGuilty),
  ("2004도1497-1", «2004도1497-1», guilty),
  ("2005도2316-1", «2005도2316-1», guilty),
  ("2004도207-1", «2004도207-1», notGuilty),
  ("2004도207-2", «2004도207-2», notGuilty),
  ("2005도3112-1", «2005도3112-1», notGuilty),
  ("2006도8915-1", «2006도8915-1», notGuilty),
  ("2006도6322-1", «2006도6322-1», guilty),
  ("2006도6049-1", «2006도6049-1», guilty),
  ("2008도2422-1", «2008도2422-1», guilty),
  ("2006도7915-1", «2006도7915-1», notGuilty),
  ("2006도7915-2", «2006도7915-2», notGuilty),
  ("2006도7915-3", «2006도7915-3», notGuilty),
  ("2008도8917-1", «2008도8917-1», notGuilty),
  ("2009도8949-1", «2009도8949-1», guilty),
  ("2010도17237-1", «2010도17237-1», notGuilty),
  ("2010도17237-2", «2010도17237-2», notGuilty),
  ("2010도2690-1", «2010도2690-1», guilty),
  ("2011도15631-1", «2011도15631-1», notGuilty),
  ("99도4757-1", «99도4757-1», notGuilty),
  ("99도4757-2", «99도4757-2», notGuilty),
  ("99도4757-3", «99도4757-3», notGuilty),
  ("2001도1012-1", «2001도1012-1», guilty),
  ("2001도1012-2", «2001도1012-2», guilty),
  ("2000도3045-1", «2000도3045-1», notGuilty),
  ("2000도3045-2", «2000도3045-2», guilty),
  ("2002도7420-1", «2002도7420-1», guilty),
  ("2003도6675-1", «2003도6675-1», notGuilty),
  ("2003도4934-1", «2003도4934-1», guilty),
  ("2003도4934-3", «2003도4934-3», guilty),
  ("2003도4934-4", «2003도4934-4», notGuilty),
  ("2004도1388-1", «2004도1388-1», guilty),
  ("2004도1388-2", «2004도1388-2», notGuilty),
  ("2003도4735-1", «2003도4735-1», notGuilty),
  ("2006도648-1", «2006도648-1», guilty),
  ("2006도648-2", «2006도648-2», notGuilty),
  ("2004도5288-1", «2004도5288-1», notGuilty),
  ("2006도8544-1", «2006도8544-1», guilty),
  ("2007도5077-1", «2007도5077-1», guilty),
  ("2006도2074-1", «2006도2074-1», notGuilty),
  ("2008도1421-1", «2008도1421-1», notGuilty),
  ("2007도1220-1", «2007도1220-1», notGuilty),
  ("2008도6342-1", «2008도6342-1», notGuilty),
  ("2009도4949-1", «2009도4949-1», notGuilty),
  ("2009도4949-2", «2009도4949-2», notGuilty),
  ("2011도1147-1", «2011도1147-1», notGuilty),
  ("2010도7497-1", «2010도7497-1», notGuilty),
  ("2012도13189-1", «2012도13189-1», notGuilty),
  ("2012도13718-1", «2012도13718-1», notGuilty),
  ("2012도13718-2", «2012도13718-2», guilty)
]

end VJK.Crim.Defamation.Calibration
