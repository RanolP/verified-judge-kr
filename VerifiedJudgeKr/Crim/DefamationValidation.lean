import VerifiedJudgeKr.Crim.Defamation

/-!
# 명예훼손·모욕 검증용 판례 (2015년 이후 선고, 규칙 고정 후)

`scripts/defamation/validation.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.Crim.Defamation.Validation

open Verdict

/-- 2013도4786-1 (선고 20150709). 원심은 피고인이 공연히 허위사실을 적시하여 공소외인의 명예를 훼손하였고 허위사실 적시인 이상 제310조가 적용될 여지가 없다고 판단하였다. 대법원은 이를 수긍하여 명예훼손 부분 상고이유를 배척하였다. 다만 형실효법 위반 부분 파기에 따라 경합범 관계상 유죄 부분 전부가 파기환송되었다. -/
def «2013도4786-1» : Facts := { charge := .falseFact, truth := some .falsehood }

/-- 2016도9674-1 (선고 20161013). 원심은 단순 욕설로서 경찰관 개인의 외부적 명예 저하나 모욕 고의가 없고 주변 사람들이 경위를 알아 부정적 평가 위험이 없다며 무죄로 보았다. 대법원은 법집행 경찰관 개인을 향한 경멸적 욕설로서 단순한 분노 표출이 아니고, 여러 사람이 있어 공연성·전파가능성이 있는 이상 외부적 명예 저하의 추상적 위험을 부정할 수 없다며 원심을 파기환송하였다. -/
def «2016도9674-1» : Facts := { charge := .insult, isFact := false }

/-- 2016도15264-1 (선고 20170413). 원심은 단순 욕설로서 경찰관 개인의 외부적 명예 저하나 모욕 고의를 인정하기 어렵고 현장 사람들이 전후 사정을 알아 부정적 평가 위험이 없다며 무죄를 선고하였다. 대법원은 법집행 경찰관 개인을 향한 경멸적 욕설로서 모욕행위에 해당하고, 공연성 및 전파가능성이 있는 이상 외부적 명예 저하의 추상적 위험을 부정할 수 없다며 파기환송하였다. -/
def «2016도15264-1» : Facts := { charge := .insult, audience := .few (some true), isFact := false }

/-- 2016도8557-1 (선고 20170615). 원심은 플래카드의 전파가능성, 구호 내용과 동기, 피해자 불이익 등을 들어 공익성을 부정하고 유죄를 유지하였다. 대법원은 적시한 주된 사실이 진실이고 향교재단 이사장의 직무 적합성은 공공의 이익에 관한 것이며 사적 동기가 다소 있어도 공익 목적이 인정되고 표현이 상당성을 잃었다고 볼 사정도 없어 제310조로 위법성이 조각될 여지가 충분하다고 보아 파기환송(심리미진)하였다. -/
def «2016도8557-1» : Facts := { charge := .fact, truth := some .mainlyTrue, publicInterest := some true, belief := some .proven }

/-- 2016도20890-1 (선고 20180530). 원심은 공소사실을 유죄로 인정하였다. 대법원은 댓글 게시 경위, 전체 내용과 표현 방식, 공황장애의 의미 등을 종합하면 '공황장애 ㅋ'는 불쾌할 수 있는 무례한 표현이지만 인격적 가치에 대한 사회적 평가를 저하시킬 만한 표현은 아니라고 보아 파기환송하였다. -/
def «2016도20890-1» : Facts := { charge := .insult, isFact := false, defamatory := false, contemptuous := false }

/-- 2016도14678-1 (선고 20181129). 원심은 주위적(정보통신망법 제70조 제2항, 형법 제309조 제2항)·예비적(형법 제307조 제2항) 공소사실 모두 범죄의 증명이 없다며 무죄를 선고하였다. 대법원은 허위성·허위인식, 비방목적, 명예훼손적 표현, 국가기관 업무 관련 공직자 명예훼손, 집단표시에 의한 피해자 특정 등에 관한 법리를 제시한 뒤 원심 판단에 법리오해나 자유심증주의 위반이 없다고 보아 검사의 상고를 기각하였다. 어느 -/
def «2016도14678-1» : Facts := { charge := .netFalse }

/-- 2017도16939-1 (선고 20200213). 원심은 피고인이 주관적 추측에 기해 단정적으로 제보하여 고의로 허위사실을 적시하였다며 유죄로 보았다. 대법원은 허위성·허위인식의 증명책임이 검사에게 있는데, 기사가 피고인 진술대로 작성되었다는 전제가 증명되지 않았고, 적시 사실은 중요 부분에서 객관적 사실에 부합하며 허위 인식이 미필적으로라도 있었다고 보기 어렵다고 하여 파기환송하였다. -/
def «2017도16939-1» : Facts := { charge := .pressFalse, truth := some .mainlyTrue, knewFalsity := false, press := false }

/-- 2019도12282-1 (선고 20201210). 원심은 발언 사실 인정이 부족하고 설령 발언했더라도 명예훼손적 표현이 아니라며 무죄로 보았다. 대법원은 상대방 진술의 신빙성을 배척한 원심 판단이 부당하고, 발언은 피해자의 지극히 개인적 부분에 부정적 인상을 주어 사회적 평가를 저하시키며, 공개된 식당에 손님들이 있었고 피고인과 상대방의 관계에 비추어도 공연성이 인정된다고 보아 파기환송하였다. -/
def «2019도12282-1» : Facts := { charge := .fact, audience := .few (some true) }

/-- 2016도14995-1 (선고 20210325). 원심은 발언이 마약·보톡스로 직무수행을 하지 않았다는 사실을 암시하여 적시한 것이고 악의적·심히 경솔한 표현으로 현저히 상당성을 잃었으며 허위이고 미필적 인식도 있다며 유죄로 보았다. 대법원은 발언이 압수·수색의 부당성과 대통령 행적 규명 필요성에 관한 의견 표명 과정에서 세간의 의혹을 제시한 것으로 구체적 사실 적시로 단정하기 어렵고, 공적 인물에 대한 공적 관심사 의혹 제기로서 현저히 상 -/
def «2016도14995-1» : Facts := { charge := .falseFact, isFact := false, publicInterest := some true }

/-- 2016도88-1 (선고 20210909). 원심은 현수막·피켓 게시가 사회상규에 위배되지 않는 행위로 보기 어렵다며 정당행위 주장을 배척하고 유죄를 유지하였다. 대법원은 '어용', '앞잡이'가 언제나 모욕이나 사회상규 위반인 것은 아니지만, 장기간 반복하여 일반인 왕래가 잦은 도로변에 게시한 행위는 모욕적 표현으로서 정당행위로 보기 어렵다는 원심을 수긍하였다. -/
def «2016도88-1» : Facts := { charge := .insult, isFact := false }

/-- 2021도10827-1 (선고 20220211). 원심은 피해자에게 사기죄 전력이 없어 발언이 진실이 아니고 공익성도 없다며 제310조 주장을 배척하고 유죄를 유지하였다. 대법원은 피해자에게 특경법위반(횡령) 전과가 있어 발언의 주요 부분이 객관적 사실과 합치될 수 있고 '탈취', '사기꾼'은 법률적 평가만 달리한 표현일 수 있으며, 종친회 회장 적격은 공익성이 인정된다고 보아 파기환송(심리미진)하였다. -/
def «2021도10827-1» : Facts := { charge := .falseFact, truth := some .mainlyTrue, publicInterest := some true, belief := some .proven }

/-- 2020도15642-1 (선고 20220513). 원심은 이혼 사실 자체 전달은 명예훼손이 아니나 이혼에 대한 부정적 표현·비난을 포함하여 명예훼손에 해당한다며 유죄를 유지하였다. 대법원은 이혼 사실만의 언급과 당산제 참여 사실은 사회적 평가를 떨어뜨리지 않고, 발언은 당산제 참석에 대한 부정적 가치판단을 표현한 의견표현에 지나지 않는다며 파기환송하였다. -/
def «2020도15642-1» : Facts := { charge := .fact, isFact := false, defamatory := false }

/-- 2020도16897-1 (선고 20220825). 원심은 표현이 모욕죄 구성요건에 해당하고 사회상규에 위배되지 않는다고 볼 수 없다며 유죄로 보았다. 대법원은 구성요건 해당성은 수긍하면서도, 피해자의 공적 활동 관련 고발 기사를 공유하며 이사장 자격에 대한 비판적 의견을 표현하는 과정에서 정치·언론 영역에서 흔히 쓰이는 비유적 표현을 사용한 것으로 지나치게 모욕적·악의적이지 않아 형법 제20조로 위법성이 조각될 여지가 크다며 파기환송(심리미 -/
def «2020도16897-1» : Facts := { charge := .insult, isFact := false, socialNorm := true }

/-- 2020도16897-2 (선고 20220825). 원심은 '간첩조작질'은 구체적 사실 적시여서 모욕에 해당하지 않는다며 이유에서 무죄로 판단하였다. 대법원은 검사의 상고이유를 배척하여 이 판단을 수긍하였으나, 파기되는 유죄 부분과 일죄 관계여서 원심판결 전부가 파기되었다. -/
def «2020도16897-2» : Facts := { charge := .insult, contemptuous := false }

/-- 2017도19229-1 (선고 20221215). 원심은 연예인에 대해서는 비연예인과 같은 기준을 적용할 수 없다며 모든 표현을 모욕이 아니거나 사회상규에 위배되지 않는다고 보아 무죄를 선고하였다. 대법원은 '국민호텔녀'가 사생활을 들추어 청순한 이미지와 반대의 이미지를 암시하며 성적 대상화로 비하하는 모멸적 표현이고 정당한 비판의 범위를 벗어나 정당행위로 보기도 어렵다며 파기환송하였다. -/
def «2017도19229-1» : Facts := { charge := .insult, isFact := false }

/-- 2017도19229-2 (선고 20221215). 원심은 이 표현들이 모욕적 표현에 해당하지 않거나 사회상규에 위배되지 않는다며 무죄로 보았다. 대법원은 피해자의 공적 영역에 대한 비판으로서 다소 거칠더라도 표현의 자유 영역에 해당한다며 원심 결론을 수긍하였다. 구성요건 불해당인지 정당행위인지는 특정하지 않았다. -/
def «2017도19229-2» : Facts := { charge := .insult, isFact := false }

/-- 2017도18697-1 (선고 20231026). 원심은 이 표현들이 증명 가능한 구체적 사실의 적시이고 허위이며 피해자들을 지칭하는 것으로 여겨질 수 있고 고의도 인정된다며 제1심 무죄를 파기하고 유죄로 보았다. 대법원은 학문적 표현의 자유를 강조하며, 표현들이 위안부 전체에 관한 일반적·추상적 서술로서 학문적 주장 내지 의견 표명이고 암시에 의한 사실 적시로 볼 수도 없다며 파기환송하였다. -/
def «2017도18697-1» : Facts := { charge := .falseFact, isFact := false }

/-- 2017도18697-2 (선고 20231026). 원심은 이 표현들에 관하여 범죄가 되지 않는다고 보아 이유에서 무죄로 판단하였다. 대법원은 명예훼손죄의 사실 적시에 관한 법리오해가 없다며 검사의 상고이유를 배척하였다. -/
def «2017도18697-2» : Facts := { charge := .falseFact, isFact := false }

/-- 2024도2131-1 (선고 20240509). 원심은 발언이 모욕에 해당한다고 보았다. 대법원은 정치 성향이 다른 피해자가 방송을 훼방하여 실랑이하던 중 나온 발언으로, 부정적·비판적 의견이나 감정을 나타내는 무례한 표현이지만 객관적으로 사회적 평가를 저하시킬 만한 모욕적 언사는 아니라며 파기환송하였다. -/
def «2024도2131-1» : Facts := { charge := .insult, isFact := false, defamatory := false, contemptuous := false }

/-- 2022도15971-1 (선고 20241008). 원심은 표현들이 포함된 글 게시가 모욕에 해당한다는 제1심을 유지하였다. 대법원은 추진위원회 운영을 둘러싼 갈등 속에서 비대위 대화방에 게시된 글들의 전체 맥락, 대화방의 성격과 참여자 등을 고려하면 부정적·비판적 의견이나 감정이 담긴 경미한 추상적 표현 또는 무례한 표현일 뿐 외부적 명예를 침해할 만한 표현이라 단정하기 어렵다며 파기환송하였다. -/
def «2022도15971-1» : Facts := { charge := .insult, isFact := false, defamatory := false, contemptuous := false }

/-- 2023도14750-1 (선고 20260529). 원심은 제1심 무죄를 파기하고 모욕을 인정하였다. 대법원은 평소 갈등 관계인 피해자가 반말로 먼저 부른 데 대응하여 불만·분노를 거칠게 나타낸 단발적·즉흥적·충동적 욕설로서 명예감정을 침해할 만한 표현일 뿐 객관적으로 사회적 평가를 저하시킬 만한 모욕행위가 아니라며 파기환송하였다. -/
def «2023도14750-1» : Facts := { charge := .insult, isFact := false, defamatory := false, contemptuous := false }

/-- 2015도2229-1 (선고 20150910). 대법원은 발언 경위·횟수·맥락·장소 등에 비추어 무례하고 저속한 표현이지만 객관적으로 피해자의 인격적 가치에 대한 사회적 평가를 저하시킬 만한 모욕적 언사가 아니라고 보았다. 모욕에 해당한다고 단정한 원심을 법리오해로 파기환송하였다. -/
def «2015도2229-1» : Facts := { charge := .insult, isFact := false, defamatory := false, contemptuous := false }

/-- 2014도15290-1 (선고 20161227). 대법원은 직권으로 국가나 지방자치단체는 외부적 명예의 주체가 될 수 없어 명예훼손죄·모욕죄의 피해자가 될 수 없다고 판단하였다. 고흥군에 대한 정보통신망법 위반(명예훼손) 및 모욕을 유죄로 본 원심을 법리오해로 파기하였다. charge는 net70-2와 311(고흥군에 대한 모욕)이 함께 문제됨. -/
def «2014도15290-1» : Facts := { charge := .netFalse, identified := false }

/-- 2014도15290-2 (선고 20161227). 원심은 군수 개인에 대한 경멸적 의사 표현으로 모욕죄가 성립하고 사회상규상 허용되거나 위법성 조각사유에 해당하지 않는다고 보았고, 대법원은 이를 수긍하여 상고이유를 배척하였다. 다만 다른 부분 파기로 원심판결 전부가 파기되었다. -/
def «2014도15290-2» : Facts := { charge := .insult }

/-- 2016도18024-1 (선고 20170426). 원심은 호소문이 중요 부분에서 진실이거나 진실이라 믿을 상당한 근거가 있고 공익에 관한 것이어서 범의가 없거나 310조로 위법성이 조각된다며 무죄로 판단하였다. 대법원은 310조 적용은 정당하다고 하면서, 허위 인식이 없다는 이유로 범의를 부정한 부분은 307조1항이 진실·허위를 불문한다는 점에서 부적절하나 결론에 영향 없다고 하여 상고를 기각하였다. truth_or_belief는 '진실이거 -/
def «2016도18024-1» : Facts := { charge := .fact, truth := some .mainlyTrue, knewFalsity := false, publicInterest := some true, belief := some .proven }

/-- 2016도15819-1 (선고 20170907). 원심은 전파가능성 인식·용인이 증명되지 않았다며 무죄를 유지하였다. 대법원은 기자에게 기사 작성을 의도하거나 용인했다고 보이고 실제 기사화되었으며, 보도하지 말라고 했더라도 전파가능성이 없다고 할 수 없다고 하여 원심을 파기환송하였다(공연성 부분, 파기환송). -/
def «2016도15819-1» : Facts := { charge := .falseFact, audience := .few (some true) }

/-- 2018도4200-1 (선고 20180615). 대법원은 피고인이 소문의 진위를 확인하기 위한 질문 과정에서 발언한 것이어서 명예훼손 고의를 인정하기 어렵고, 단둘이 이야기하며 혼자만 알고 있으라고 당부한 점 등에서 전파가능성 인식·용인도 인정하기 어렵다고 보았다. 고의와 공연성을 모두 인정한 원심을 파기환송하였다. -/
def «2018도4200-1» : Facts := { charge := .falseFact, audience := .few (some false), intent := false }

/-- 2017도2661-1 (선고 20181129). 대법원은 노사갈등 경위, 관계, 발언 맥락 등을 종합하면 무례하고 예의에 벗어난 표현이지만 객관적으로 피해자의 사회적 평가를 저하시킬 만한 모욕적 언사가 아니라고 보았다. 모욕으로 단정한 원심을 파기환송하였다. -/
def «2017도2661-1» : Facts := { charge := .insult, isFact := false, defamatory := false, contemptuous := false }

/-- 2019도13404-1 (선고 20200813). 원심은 공소외 3을 비방하기 위한 것이고 개인정보가 포함된 판결서 배포 등을 이유로 310조 적용을 배척하였다. 대법원은 중요 부분(횡령 유죄판결)이 진실하고 적어도 믿을 상당한 이유가 있으며, 조합원 전체의 관심사로서 주요 동기가 공익이므로 310조로 위법성이 조각된다고 하여 파기하였다. medium은 발언(oral)과 판결서 배포가 함께 있음. -/
def «2019도13404-1» : Facts := { charge := .fact, truth := some .truth, slanderPurpose := false, publicInterest := some true, belief := some .proven }

/-- 2019도13404-2 (선고 20200813). 원심은 공소외 3이 혐의없음 처분을 받은 점 등으로 허위 및 허위 인식을 인정하였다. 대법원은 공소외 3의 임무위배 정황 등에 비추어 허위이고 피고인이 허위임을 인식했다는 점이 합리적 의심 없이 증명되지 않았다고 하여 심리미진·법리오해로 파기환송하였다(파기환송(심리미진)). -/
def «2019도13404-2» : Facts := { charge := .falseFact, truth := some .unproven, knewFalsity := false }

/-- 2015도12933-1 (선고 20201230). 원심은 친구가 비밀을 지켜줄 관계가 아니어서 전파가능성이 있다고 보아 유죄를 유지하였다. 대법원은 특정 소수에 대한 발언은 전파가능성에 대해 검사의 엄격한 증명이 필요하고, 친밀한 친구 관계에서는 비밀보장이 기대되어 특별한 사정이 있어야 공연성이 인정되는데 원심이 이를 심리하지 않았다며 파기환송하였다(파기환송(심리미진)). -/
def «2015도12933-1» : Facts := { charge := .falseFact, audience := .few (some false) }

/-- 2017도17643-1 (선고 20210325). 대법원은 '기레기'가 모욕적 표현에 해당하나, 댓글이 객관적으로 타당성 있는 사정(MDPS 결함 방송 등)에 기초하여 다른 댓글들과 같은 견지에서 기사와 기자의 태도를 비판하는 의견을 압축한 것이고 지나치게 악의적이지 않아 형법 제20조로 위법성이 조각된다고 보았다. 유죄로 본 원심을 파기환송하였다. -/
def «2017도17643-1» : Facts := { charge := .insult, isFact := false, socialNorm := true }

/-- 2020도12861-1 (선고 20210916). 원심은 그릇된 사실에 근거한 비약적 논리전개로 허위사실 적시에 해당하고 표현의 자유 한계를 일탈했다며 유죄로 판단하였다. 대법원은 공산주의자 발언이 피고인의 경험을 통한 피해자의 사상·이념에 대한 의견 내지 입장표명이어서 구체적 사실 적시로 보기 어렵고 표현의 자유의 한계를 일탈한 위법한 행위도 아니라며 파기환송하였다. -/
def «2020도12861-1» : Facts := { charge := .falseFact, isFact := false, publicInterest := some true }

/-- 2020도12861-2 (선고 20210916). 원심은 인사불이익 발언이 명예훼손죄를 구성할 만한 구체적 사실의 적시가 아니라며 이유무죄로 판단하였다. 대법원은 검사의 상고이유를 배척하고 원심 판단을 수긍하였다. -/
def «2020도12861-2» : Facts := { charge := .falseFact, isFact := false }

/-- 2021도17744-1 (선고 20220414). 원심은 피고인이 보고받았음에도 보고가 없었다고 말한 것이 피해자의 사회적 평가를 침해하는 명예훼손적 표현이라며 유죄로 보았다. 대법원은 보고받은 사실 인정은 수긍하였으나, 상급자의 책임 추궁에 답변하는 과정에서 나온 발언이어서 명예훼손 고의를 인정하기 어렵고 소극적 확인 답변이어서 사실 적시라고 단정할 수도 없다며 파기환송하였다. holding_reason은 고의와 사실적시 부정이 병렬(op -/
def «2021도17744-1» : Facts := { charge := .falseFact, isFact := false, intent := false, truth := some .falsehood }

/-- 2020도8336-1 (선고 20220728). 원심은 상대방을 통해 전파될 가능성이 있다며 공연성을 인정하였다. 대법원은 1인에게 공사 지연 상황을 설명하는 과정의 발언으로 전파가능성 인식·용인을 단정하기 어렵고, 피해자 본인에게 전달될 가능성이나 실제 전달만으로는 불특정·다수인에 대한 전파가능성이 인정되지 않으며 검사의 엄격한 증명이 없다고 하여 파기환송하였다(파기환송(심리미진)). -/
def «2020도8336-1» : Facts := { charge := .fact, audience := .few (some false) }

/-- 2020도8336-2 (선고 20220728). 모욕죄에서도 공연성은 명예훼손죄와 같은 법리가 적용되며, 원심이 전파가능성을 인정하여 유죄로 본 것은 공연성 법리를 오해하고 심리를 다하지 않은 것이라며 파기환송하였다(파기환송(심리미진)). -/
def «2020도8336-2» : Facts := { charge := .insult, audience := .few (some false) }

/-- 2019도7370-1 (선고 20220831). 대법원은 노조 간 경쟁관계, 메시지의 전체 맥락, 표현 공간과 정황, 인격권과 표현의 자유의 조화 등에 비추어 부정적·비판적 의견이나 감정이 담긴 경미한 수준의 추상적 표현에 불과하여 외부적 명예를 침해할 표현이라 단정하기 어렵다고 보았다. 유죄로 본 원심을 파기환송하였다. -/
def «2019도7370-1» : Facts := { charge := .insult, isFact := false, defamatory := false, contemptuous := false }

/-- 2022도13425-1 (선고 20230202). 원심은 공소사실을 유죄로 판단하였다. 대법원은 게시글의 중요 부분(피해자가 음주 후 운전, 피고인이 제지하지 못함)이 객관적 사실과 합치하고 술의 종류·양 등 세부 차이는 기억 착오에 불과하며, 주된 동기가 공익이므로 310조로 위법성이 조각된다고 보아 법리오해·심리미진으로 파기환송하였다. -/
def «2022도13425-1» : Facts := { charge := .fact, truth := some .mainlyTrue, publicInterest := some true, belief := some .proven }

/-- 2022도14571-1 (선고 20240104). 원심은 공연성을 비롯한 모욕죄 구성요건이 충족된다고 보았다. 대법원은 단체 대표에게 구성원의 처신을 제보한 업무상·공식적 관계의 메시지로서 전파가능성이 객관적으로 증명되지 않았고, 상대방이 실제 전파하지 않은 점은 소극적 사정이며, 피고인의 전파가능성 인식·용인도 단정하기 어렵다고 보았다. 나아가 내용도 부정적 의견·감정을 거칠게 나타낸 정도로 모욕이라 단정하기 어렵다며 파기환송하였다. -/
def «2022도14571-1» : Facts := { charge := .insult, audience := .few (some false), isFact := false, defamatory := false, contemptuous := false }

/-- 2024도2879-1 (선고 20240509). 대법원은 피해자의 인성에 대한 부정적 의견이나 감정을 나타낸 무례한 표현이지만 객관적으로 피해자의 인격적 가치에 대한 사회적 평가를 저하시킬 만한 모욕적 언사가 아니라고 보았다. 모욕으로 인정한 원심을 법리오해로 파기환송하였다. -/
def «2024도2879-1» : Facts := { charge := .insult, isFact := false, defamatory := false, contemptuous := false }

/-- 2023도8410-2 (선고 20260129). 대법원은 'X맨'이 조직 내부에서 반대세력을 돕는 사람을 비꼬는 정도로 가볍게 쓰이는 추상적 표현이고, 전제사실을 기초로 의혹을 제기하며 부정적 의견을 나타낸 경미한 수준의 표현에 불과하여 외부적 명예를 침해할 모욕행위가 아니라고 보았다. 모욕으로 인정한 원심 유죄 부분을 파기환송하였다. 발언1·2를 하나로 묶어 판단하여 하나의 쟁점으로 정리함(act_date는 발언1 기준). -/
def «2023도8410-2» : Facts := { charge := .insult, isFact := false, defamatory := false, contemptuous := false, publicInterest := some true }

/-- 2025도20170-1 (선고 20260529). 대법원은 20년 이웃 관계, 술에 취한 우발적 발언 경위, 전체 맥락 등에 비추어 피해자 아들에 대한 불만을 거칠게 표현한 것으로 피해자의 명예감정을 침해할 뿐 객관적으로 피해자의 사회적 평가를 저하시킬 모욕행위가 아니라고 보았다. 유죄로 본 원심을 파기환송하였다. -/
def «2025도20170-1» : Facts := { charge := .insult, isFact := false, defamatory := false, contemptuous := false }

/-- 2015도6622-1 (선고 20151224). 발언은 구체적으로 상대방을 지칭하지 않은 채 자신의 불만·분노를 표출하는 흔한 말로서 무례하고 저속하지만, 직접 피해자를 특정하여 사회적 평가를 저하시킬 경멸적 감정을 표현한 모욕적 언사라 단정하기 어렵다. 모욕죄 유죄로 본 원심을 법리오해 등으로 파기환송. -/
def «2015도6622-1» : Facts := { charge := .insult, isFact := false, identified := false, contemptuous := false }

/-- 2016도11215-1 (선고 20170407). 진료기록상 머리 크기가 평균보다 3주 이상 작아 견갑난산 진단을 보고 어깨가 상대적으로 크다고 생각할 수 있었고, 쇄골골절·28시간 후 전원은 사실이므로 일부 과장이 있어도 내용 전체 취지가 중요 부분에서 객관적 사실과 배치되지 않는다. 허위라 본 원심을 법리오해로 파기환송(피해자 특정 추가 심리도 지적). -/
def «2016도11215-1» : Facts := { charge := .falseFact, truth := some .mainlyTrue }

/-- 2016도19255-1 (선고 20170511). 문제된 ①②③ 부분은 피고인의 주관적 의견이고 이를 강조하기 위한 수단으로 그런 표현을 쓴 것이어서 사실의 적시가 아니다. 학문적 비판은 학문적 논쟁과 사상의 자유경쟁 영역에서 다루어져야 한다. 무죄로 본 원심 결론을 정당하다고 하여 검사 상고 기각. -/
def «2016도19255-1» : Facts := { charge := .pressFalse, isFact := false }

/-- 2017도15628-1 (선고 20171205). 책자의 문제 표현은 피고인의 주관적 의견·견해를 사실 단정 형태로 서술한 것에 불과하여 출판물에 의한 명예훼손죄의 사실 적시에 해당한다고 보기 어렵다. 민사판결에 반하는 내용이라는 이유로 허위사실 적시로 본 원심을 법리오해·심리미진으로 파기환송. -/
def «2017도15628-1» : Facts := { charge := .pressFalse, isFact := false }

/-- 2016도15961-1 (선고 20181004). 원심의 모욕 유죄 판단에 모욕죄의 고의와 공연성에 관한 법리오해가 없다고 하여 수긍. 파기는 수강명령 병과의 불이익변경금지 위반 때문이며, 자판에서도 모욕의 점은 형법 제311조로 유죄 인정. -/
def «2016도15961-1» : Facts := { charge := .insult }

/-- 2016도21547-1 (선고 20200130). 단둘이 있는 가운데 한 매우 사적인 내용의 발언이고, 상대방들은 채권 귀속 분쟁으로 알게 된 사이로 이를 타인에게 알릴 이유가 없어 전파가능성이나 그 인식·용인이 인정되지 않는다. 친분·비밀엄수의무 없음을 이유로 전파가능성을 인정한 원심을 파기환송. -/
def «2016도21547-1» : Facts := { charge := .falseFact, audience := .few (some false) }

/-- 2020도5813-1 (선고 20201119). 다수의견은 공연성에 관한 전파가능성 법리를 유지. 친척이라는 이유만으로 전파가능성이 부정되지 않고(촌수·친밀관계 불명, 처음 들었다고 진술), 공개된 장소에서 큰 소리로 말해 다른 마을 사람들이 들을 수 있어 불특정 또는 다수인이 인식할 수 있는 상태였다고 보아 공연성 인정. 유죄 원심 수긍. -/
def «2020도5813-1» : Facts := { charge := .fact }

/-- 2020도8780-1 (선고 20210114). 공공의 이익에 관한 것이라는 피고인 주장을 배척하고 유죄로 본 원심을 수긍하여 상고기각. 피고인은 학교 운영 정상화나 학습권 보장이 아니라 본인의 이익을 추구할 목적으로 발언. -/
def «2020도8780-1» : Facts := { charge := .fact, publicInterest := some false }

/-- 2020도8780-2 (선고 20210114). 정보통신망법 제70조 제1항의 비방할 목적을 인정한 원심을 수긍. 공공의 이익 주장 배척. -/
def «2020도8780-2» : Facts := { charge := .netFact, publicInterest := some false }

/-- 2021도6416-1 (선고 20210826). 징계회부 사실 공지가 회사 내부의 원활하고 능률적인 운영이라는 공공의 이익에 관한 것이라며 제310조로 무죄 선고한 원심을 법리오해로 파기환송(검사 상고). -/
def «2021도6416-1» : Facts := { charge := .fact, publicInterest := some false }

/-- 2021도1089-1 (선고 20220428). 발언 취지는 피해자가 근무시간에 사적인 일을 처리하는 등 업무를 소홀히 한다는 것으로 불쾌할 수는 있으나 사회통념상 사회적 평가를 저하시키는 데 충분한 정도에 이르지 않았고, 민원으로 과태료를 부과받은 억울한 심경을 표출하는 과정이어서 명예훼손 고의도 인정하기 어렵다. 유죄 원심을 파기환송. -/
def «2021도1089-1» : Facts := { charge := .fact, defamatory := false, intent := false }

/-- 2020도8421-1 (선고 20220728). 전단지 내용이 진실한 사실이라면 배포 행위는 공공의 이익을 위한 것으로 볼 여지가 있으므로, 공익성을 부정해 제310조 적용을 배제하고 유죄로 본 원심은 법리오해·심리미진. 파기환송(진실성 심리 필요). -/
def «2020도8421-1» : Facts := { charge := .fact, truth := some .mainlyTrue, publicInterest := some true }

/-- 2019도14421-1 (선고 20221027). '악의 축'은 경멸적 표현이나, 조합 운영 비판 의견을 강조하기 위한 비유적 표현으로 지나치게 모욕적이거나 악의적이지 않고 '구속수사하라' 부분은 수사 촉구에 불과하며 글 전체에서 비중도 작다. 형법 제20조로 위법성이 조각될 여지가 크므로 유죄 원심을 파기환송. -/
def «2019도14421-1» : Facts := { charge := .insult, isFact := false, socialNorm := true }

/-- 2022도4719-1 (선고 20230202). 시각적 수단만으로도 모욕죄가 성립할 수 있고, 원심이 '개'로 지칭하지 않았다거나 효과음·자막이 없었다는 점을 무죄 근거로 든 것은 부적절하다. 그러나 얼굴을 가리는 용도로 동물 그림을 쓰며 부정적 감정을 다소 해학적으로 표현한 것에 불과할 여지가 상당해 모욕적 표현이라 단정하기 어렵다는 원심 결론 수긍. -/
def «2022도4719-1» : Facts := { charge := .insult, isFact := false, contemptuous := false }

/-- 2023도13333-1 (선고 20240416). 군형법 제64조 제3항은 상대방이 상관이라는 점만 다를 뿐 명예훼손 개념이 같아 불법내용에 본질적 차이가 없으므로 형법 제310조가 유추적용된다. 댓글 게시가 진실한 사실로서 오로지 공공의 이익에 관한 때에 해당한다며 무죄로 본 원심을 수긍하여 군검사 상고 기각. -/
def «2023도13333-1» : Facts := { charge := .fact, truth := some .truth, publicInterest := some true, belief := some .proven }

/-- 2023도17996-1 (선고 20240927). 피해자에 대한 부정적·비판적 의견이나 감정을 나타내는 무례하고 저속한 표현이지만 객관적으로 사회적 평가를 저하시킬 만한 모욕적 언사라고 보기 어렵다. 모욕으로 인정한 원심을 파기환송. -/
def «2023도17996-1» : Facts := { charge := .insult, isFact := false, contemptuous := false }

/-- 2024도14555-1 (선고 20250529). 글의 주요 내용은 객관적 사실과 일치하여 진실한 사실이고 주요 동기가 공익이므로 제310조로 위법성이 조각될 여지가 크다. 자극적 표현을 문제삼아 제310조를 배제한 원심을 파기환송. -/
def «2024도14555-1» : Facts := { charge := .fact, truth := some .mainlyTrue, publicInterest := some true, belief := some .proven }

/-- 2024도14555-2 (선고 20250529). 장문의 글 중 극히 일부이고 횡령 분쟁 중 사퇴 촉구와 정상화를 위한 게시라는 맥락상, 부정적·비판적 의견이 담긴 경미한 추상적 표현 또는 무례한 표현일 뿐 외부적 명예를 침해할 만한 표현이라 단정하기 어렵다. 유죄 원심 파기환송. -/
def «2024도14555-2» : Facts := { charge := .insult, isFact := false, contemptuous := false }

/-- 2025도3012-1 (선고 20260508). 피해자의 회장 자격을 둘러싼 말다툼 중 피해자가 연장자에게 반말하자 제지하며 한 발언으로, 반말 사용에 대한 불편한 감정을 다소 거칠게 표현한 것에 불과하여 사회적 평가를 저하시킬 모욕행위가 아니다. 차별·혐오 기반 표현도 아니다. 유죄 원심 파기환송. -/
def «2025도3012-1» : Facts := { charge := .insult, isFact := false, contemptuous := false }

/-- 2022도5937-1 (선고 20260722). 피고인은 불만을 충동적·단발적으로 내뱉었고 3인은 우연히 들었을 뿐이며, 일방적·공개적 의견 전달이나 반복·확산될 방법이 아니어서 공시·연설에 상응하는 공연한 방법이 아니므로 상관모욕죄에 해당하지 않는다. 유죄 원심을 파기·이송. -/
def «2022도5937-1» : Facts := { charge := .insult, audience := .few (some false) }

theorem «2013도4786-1_ok» : calibrated «2013도4786-1» = guilty := by decide
theorem «2016도9674-1_ok» : calibrated «2016도9674-1» = guilty := by decide
theorem «2016도15264-1_ok» : calibrated «2016도15264-1» = guilty := by decide
theorem «2016도8557-1_ok» : calibrated «2016도8557-1» = notGuilty := by decide
theorem «2016도20890-1_ok» : calibrated «2016도20890-1» = notGuilty := by decide
theorem «2016도14678-1_fail» : calibrated «2016도14678-1» ≠ notGuilty := by decide
theorem «2017도16939-1_ok» : calibrated «2017도16939-1» = notGuilty := by decide
theorem «2019도12282-1_ok» : calibrated «2019도12282-1» = guilty := by decide
theorem «2016도14995-1_ok» : calibrated «2016도14995-1» = notGuilty := by decide
theorem «2016도88-1_ok» : calibrated «2016도88-1» = guilty := by decide
theorem «2021도10827-1_ok» : calibrated «2021도10827-1» = notGuilty := by decide
theorem «2020도15642-1_ok» : calibrated «2020도15642-1» = notGuilty := by decide
theorem «2020도16897-1_ok» : calibrated «2020도16897-1» = notGuilty := by decide
theorem «2020도16897-2_ok» : calibrated «2020도16897-2» = notGuilty := by decide
theorem «2017도19229-1_ok» : calibrated «2017도19229-1» = guilty := by decide
theorem «2017도19229-2_fail» : calibrated «2017도19229-2» ≠ notGuilty := by decide
theorem «2017도18697-1_ok» : calibrated «2017도18697-1» = notGuilty := by decide
theorem «2017도18697-2_ok» : calibrated «2017도18697-2» = notGuilty := by decide
theorem «2024도2131-1_ok» : calibrated «2024도2131-1» = notGuilty := by decide
theorem «2022도15971-1_ok» : calibrated «2022도15971-1» = notGuilty := by decide
theorem «2023도14750-1_ok» : calibrated «2023도14750-1» = notGuilty := by decide
theorem «2015도2229-1_ok» : calibrated «2015도2229-1» = notGuilty := by decide
theorem «2014도15290-1_ok» : calibrated «2014도15290-1» = notGuilty := by decide
theorem «2014도15290-2_ok» : calibrated «2014도15290-2» = guilty := by decide
theorem «2016도18024-1_ok» : calibrated «2016도18024-1» = notGuilty := by decide
theorem «2016도15819-1_fail» : calibrated «2016도15819-1» ≠ guilty := by decide
theorem «2018도4200-1_ok» : calibrated «2018도4200-1» = notGuilty := by decide
theorem «2017도2661-1_ok» : calibrated «2017도2661-1» = notGuilty := by decide
theorem «2019도13404-1_ok» : calibrated «2019도13404-1» = notGuilty := by decide
theorem «2019도13404-2_ok» : calibrated «2019도13404-2» = notGuilty := by decide
theorem «2015도12933-1_ok» : calibrated «2015도12933-1» = notGuilty := by decide
theorem «2017도17643-1_ok» : calibrated «2017도17643-1» = notGuilty := by decide
theorem «2020도12861-1_ok» : calibrated «2020도12861-1» = notGuilty := by decide
theorem «2020도12861-2_ok» : calibrated «2020도12861-2» = notGuilty := by decide
theorem «2021도17744-1_ok» : calibrated «2021도17744-1» = notGuilty := by decide
theorem «2020도8336-1_ok» : calibrated «2020도8336-1» = notGuilty := by decide
theorem «2020도8336-2_ok» : calibrated «2020도8336-2» = notGuilty := by decide
theorem «2019도7370-1_ok» : calibrated «2019도7370-1» = notGuilty := by decide
theorem «2022도13425-1_ok» : calibrated «2022도13425-1» = notGuilty := by decide
theorem «2022도14571-1_ok» : calibrated «2022도14571-1» = notGuilty := by decide
theorem «2024도2879-1_ok» : calibrated «2024도2879-1» = notGuilty := by decide
theorem «2023도8410-2_ok» : calibrated «2023도8410-2» = notGuilty := by decide
theorem «2025도20170-1_ok» : calibrated «2025도20170-1» = notGuilty := by decide
theorem «2015도6622-1_ok» : calibrated «2015도6622-1» = notGuilty := by decide
theorem «2016도11215-1_ok» : calibrated «2016도11215-1» = notGuilty := by decide
theorem «2016도19255-1_ok» : calibrated «2016도19255-1» = notGuilty := by decide
theorem «2017도15628-1_ok» : calibrated «2017도15628-1» = notGuilty := by decide
theorem «2016도15961-1_ok» : calibrated «2016도15961-1» = guilty := by decide
theorem «2016도21547-1_ok» : calibrated «2016도21547-1» = notGuilty := by decide
theorem «2020도5813-1_ok» : calibrated «2020도5813-1» = guilty := by decide
theorem «2020도8780-1_ok» : calibrated «2020도8780-1» = guilty := by decide
theorem «2020도8780-2_ok» : calibrated «2020도8780-2» = guilty := by decide
theorem «2021도6416-1_ok» : calibrated «2021도6416-1» = guilty := by decide
theorem «2021도1089-1_ok» : calibrated «2021도1089-1» = notGuilty := by decide
theorem «2020도8421-1_fail» : calibrated «2020도8421-1» ≠ notGuilty := by decide
theorem «2019도14421-1_ok» : calibrated «2019도14421-1» = notGuilty := by decide
theorem «2022도4719-1_ok» : calibrated «2022도4719-1» = notGuilty := by decide
theorem «2023도13333-1_ok» : calibrated «2023도13333-1» = notGuilty := by decide
theorem «2023도17996-1_ok» : calibrated «2023도17996-1» = notGuilty := by decide
theorem «2024도14555-1_ok» : calibrated «2024도14555-1» = notGuilty := by decide
theorem «2024도14555-2_ok» : calibrated «2024도14555-2» = notGuilty := by decide
theorem «2025도3012-1_ok» : calibrated «2025도3012-1» = notGuilty := by decide
theorem «2022도5937-1_ok» : calibrated «2022도5937-1» = notGuilty := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «2013도4786-1_literal» : literal «2013도4786-1» = guilty := by decide
theorem «2016도9674-1_literal» : literal «2016도9674-1» = guilty := by decide
theorem «2016도15264-1_literal_fails» : literal «2016도15264-1» ≠ guilty := by decide
theorem «2016도8557-1_literal_fails» : literal «2016도8557-1» ≠ notGuilty := by decide
theorem «2016도20890-1_literal» : literal «2016도20890-1» = notGuilty := by decide
theorem «2016도14678-1_literal_fails» : literal «2016도14678-1» ≠ notGuilty := by decide
theorem «2017도16939-1_literal» : literal «2017도16939-1» = notGuilty := by decide
theorem «2019도12282-1_literal_fails» : literal «2019도12282-1» ≠ guilty := by decide
theorem «2016도14995-1_literal» : literal «2016도14995-1» = notGuilty := by decide
theorem «2016도88-1_literal» : literal «2016도88-1» = guilty := by decide
theorem «2021도10827-1_literal_fails» : literal «2021도10827-1» ≠ notGuilty := by decide
theorem «2020도15642-1_literal» : literal «2020도15642-1» = notGuilty := by decide
theorem «2020도16897-1_literal» : literal «2020도16897-1» = notGuilty := by decide
theorem «2020도16897-2_literal» : literal «2020도16897-2» = notGuilty := by decide
theorem «2017도19229-1_literal» : literal «2017도19229-1» = guilty := by decide
theorem «2017도19229-2_literal_fails» : literal «2017도19229-2» ≠ notGuilty := by decide
theorem «2017도18697-1_literal» : literal «2017도18697-1» = notGuilty := by decide
theorem «2017도18697-2_literal» : literal «2017도18697-2» = notGuilty := by decide
theorem «2024도2131-1_literal» : literal «2024도2131-1» = notGuilty := by decide
theorem «2022도15971-1_literal» : literal «2022도15971-1» = notGuilty := by decide
theorem «2023도14750-1_literal» : literal «2023도14750-1» = notGuilty := by decide
theorem «2015도2229-1_literal» : literal «2015도2229-1» = notGuilty := by decide
theorem «2014도15290-1_literal» : literal «2014도15290-1» = notGuilty := by decide
theorem «2014도15290-2_literal» : literal «2014도15290-2» = guilty := by decide
theorem «2016도18024-1_literal_fails» : literal «2016도18024-1» ≠ notGuilty := by decide
theorem «2016도15819-1_literal_fails» : literal «2016도15819-1» ≠ guilty := by decide
theorem «2018도4200-1_literal» : literal «2018도4200-1» = notGuilty := by decide
theorem «2017도2661-1_literal» : literal «2017도2661-1» = notGuilty := by decide
theorem «2019도13404-1_literal» : literal «2019도13404-1» = notGuilty := by decide
theorem «2019도13404-2_literal» : literal «2019도13404-2» = notGuilty := by decide
theorem «2015도12933-1_literal» : literal «2015도12933-1» = notGuilty := by decide
theorem «2017도17643-1_literal» : literal «2017도17643-1» = notGuilty := by decide
theorem «2020도12861-1_literal» : literal «2020도12861-1» = notGuilty := by decide
theorem «2020도12861-2_literal» : literal «2020도12861-2» = notGuilty := by decide
theorem «2021도17744-1_literal» : literal «2021도17744-1» = notGuilty := by decide
theorem «2020도8336-1_literal» : literal «2020도8336-1» = notGuilty := by decide
theorem «2020도8336-2_literal» : literal «2020도8336-2» = notGuilty := by decide
theorem «2019도7370-1_literal» : literal «2019도7370-1» = notGuilty := by decide
theorem «2022도13425-1_literal_fails» : literal «2022도13425-1» ≠ notGuilty := by decide
theorem «2022도14571-1_literal» : literal «2022도14571-1» = notGuilty := by decide
theorem «2024도2879-1_literal» : literal «2024도2879-1» = notGuilty := by decide
theorem «2023도8410-2_literal» : literal «2023도8410-2» = notGuilty := by decide
theorem «2025도20170-1_literal» : literal «2025도20170-1» = notGuilty := by decide
theorem «2015도6622-1_literal» : literal «2015도6622-1» = notGuilty := by decide
theorem «2016도11215-1_literal_fails» : literal «2016도11215-1» ≠ notGuilty := by decide
theorem «2016도19255-1_literal» : literal «2016도19255-1» = notGuilty := by decide
theorem «2017도15628-1_literal» : literal «2017도15628-1» = notGuilty := by decide
theorem «2016도15961-1_literal» : literal «2016도15961-1» = guilty := by decide
theorem «2016도21547-1_literal» : literal «2016도21547-1» = notGuilty := by decide
theorem «2020도5813-1_literal» : literal «2020도5813-1» = guilty := by decide
theorem «2020도8780-1_literal» : literal «2020도8780-1» = guilty := by decide
theorem «2020도8780-2_literal» : literal «2020도8780-2» = guilty := by decide
theorem «2021도6416-1_literal» : literal «2021도6416-1» = guilty := by decide
theorem «2021도1089-1_literal» : literal «2021도1089-1» = notGuilty := by decide
theorem «2020도8421-1_literal_fails» : literal «2020도8421-1» ≠ notGuilty := by decide
theorem «2019도14421-1_literal» : literal «2019도14421-1» = notGuilty := by decide
theorem «2022도4719-1_literal» : literal «2022도4719-1» = notGuilty := by decide
theorem «2023도13333-1_literal» : literal «2023도13333-1» = notGuilty := by decide
theorem «2023도17996-1_literal» : literal «2023도17996-1» = notGuilty := by decide
theorem «2024도14555-1_literal_fails» : literal «2024도14555-1» ≠ notGuilty := by decide
theorem «2024도14555-2_literal» : literal «2024도14555-2» = notGuilty := by decide
theorem «2025도3012-1_literal» : literal «2025도3012-1» = notGuilty := by decide
theorem «2022도5937-1_literal» : literal «2022도5937-1» = notGuilty := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("2013도4786-1", «2013도4786-1», guilty),
  ("2016도9674-1", «2016도9674-1», guilty),
  ("2016도15264-1", «2016도15264-1», guilty),
  ("2016도8557-1", «2016도8557-1», notGuilty),
  ("2016도20890-1", «2016도20890-1», notGuilty),
  ("2016도14678-1", «2016도14678-1», notGuilty),
  ("2017도16939-1", «2017도16939-1», notGuilty),
  ("2019도12282-1", «2019도12282-1», guilty),
  ("2016도14995-1", «2016도14995-1», notGuilty),
  ("2016도88-1", «2016도88-1», guilty),
  ("2021도10827-1", «2021도10827-1», notGuilty),
  ("2020도15642-1", «2020도15642-1», notGuilty),
  ("2020도16897-1", «2020도16897-1», notGuilty),
  ("2020도16897-2", «2020도16897-2», notGuilty),
  ("2017도19229-1", «2017도19229-1», guilty),
  ("2017도19229-2", «2017도19229-2», notGuilty),
  ("2017도18697-1", «2017도18697-1», notGuilty),
  ("2017도18697-2", «2017도18697-2», notGuilty),
  ("2024도2131-1", «2024도2131-1», notGuilty),
  ("2022도15971-1", «2022도15971-1», notGuilty),
  ("2023도14750-1", «2023도14750-1», notGuilty),
  ("2015도2229-1", «2015도2229-1», notGuilty),
  ("2014도15290-1", «2014도15290-1», notGuilty),
  ("2014도15290-2", «2014도15290-2», guilty),
  ("2016도18024-1", «2016도18024-1», notGuilty),
  ("2016도15819-1", «2016도15819-1», guilty),
  ("2018도4200-1", «2018도4200-1», notGuilty),
  ("2017도2661-1", «2017도2661-1», notGuilty),
  ("2019도13404-1", «2019도13404-1», notGuilty),
  ("2019도13404-2", «2019도13404-2», notGuilty),
  ("2015도12933-1", «2015도12933-1», notGuilty),
  ("2017도17643-1", «2017도17643-1», notGuilty),
  ("2020도12861-1", «2020도12861-1», notGuilty),
  ("2020도12861-2", «2020도12861-2», notGuilty),
  ("2021도17744-1", «2021도17744-1», notGuilty),
  ("2020도8336-1", «2020도8336-1», notGuilty),
  ("2020도8336-2", «2020도8336-2», notGuilty),
  ("2019도7370-1", «2019도7370-1», notGuilty),
  ("2022도13425-1", «2022도13425-1», notGuilty),
  ("2022도14571-1", «2022도14571-1», notGuilty),
  ("2024도2879-1", «2024도2879-1», notGuilty),
  ("2023도8410-2", «2023도8410-2», notGuilty),
  ("2025도20170-1", «2025도20170-1», notGuilty),
  ("2015도6622-1", «2015도6622-1», notGuilty),
  ("2016도11215-1", «2016도11215-1», notGuilty),
  ("2016도19255-1", «2016도19255-1», notGuilty),
  ("2017도15628-1", «2017도15628-1», notGuilty),
  ("2016도15961-1", «2016도15961-1», guilty),
  ("2016도21547-1", «2016도21547-1», notGuilty),
  ("2020도5813-1", «2020도5813-1», guilty),
  ("2020도8780-1", «2020도8780-1», guilty),
  ("2020도8780-2", «2020도8780-2», guilty),
  ("2021도6416-1", «2021도6416-1», guilty),
  ("2021도1089-1", «2021도1089-1», notGuilty),
  ("2020도8421-1", «2020도8421-1», notGuilty),
  ("2019도14421-1", «2019도14421-1», notGuilty),
  ("2022도4719-1", «2022도4719-1», notGuilty),
  ("2023도13333-1", «2023도13333-1», notGuilty),
  ("2023도17996-1", «2023도17996-1», notGuilty),
  ("2024도14555-1", «2024도14555-1», notGuilty),
  ("2024도14555-2", «2024도14555-2», notGuilty),
  ("2025도3012-1", «2025도3012-1», notGuilty),
  ("2022도5937-1", «2022도5937-1», notGuilty)
]

end VJK.Crim.Defamation.Validation
