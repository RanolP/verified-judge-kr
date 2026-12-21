import VerifiedJudgeKr.Copyright.Infringement

/-!
# 저작권 침해 검증용 판례 (2015년 이후 선고, 규칙 고정 후)

`scripts/copyright/validation.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.Copyright.Validation

open Verdict

/-- 2012도13748-1 (선고 20150312). 링크 행위는 복제·전송에 해당하지 않고, 침해 웹페이지에 직접 연결되더라도 침해행위의 실행 자체를 용이하게 하지 않아 방조행위도 아니다. 링크 공간을 제공하거나 링크를 방치한 운영자에게도 방조죄가 성립하지 않는다며 무죄로 본 원심을 유지했다. -/
def «2012도13748-1» : Facts := { criminal := true, useAct := some false }

/-- 2015도11550-1 (선고 20151210). 캐릭터의 창작성을 인정하여 저작권 침해가 성립한다고 본 원심 결론은 정당하다(설시는 다소 부적절). 일본 본국의 응용미술 비보호·상호주의 주장은 베른협약 내국민대우 원칙에 따라 배척했다. -/
def «2015도11550-1» : Facts := { criminal := true, act := .distribute, actDate := some 20101124 }

/-- 2014도1196-1 (선고 20161215). 피해자 회사의 저작재산권 양수 증명이 없어 주위적 공소사실을 무죄로 본 원심 판단 자체는 정당하다고 했다. 다만 예비적 공소사실 파기에 따라 동일체인 주위적 부분도 함께 파기되었다. -/
def «2014도1196-1» : Facts := { criminal := true, owner := some false }

/-- 2017도10838-1 (선고 20171109). 제137조 제1항 제1호는 저작자 명의에 관한 사회 일반의 신뢰도 보호하므로 대상 저작물이 이전에 공표된 적이 있어도 범죄 성립에 영향이 없다. 유죄로 본 제1심을 유지한 원심을 지지했다(저작자 허위표시 공표죄로 성명표시 관련). -/
def «2017도10838-1» : Facts := { criminal := true, act := .moral }

/-- 2016도15974-1 (선고 20190510). 복제에는 도안·도면 형태의 저작물을 입체 조형물로 다시 제작하는 것도 포함되고, 제2조 제22호 후문(건축물 시공)은 확인적 규정에 불과하다. 도안에 따라 조형물을 제작한 것이 저작재산권 침해라고 본 원심과 양수·허락이 없었다는 사실인정을 모두 유지했다. -/
def «2016도15974-1» : Facts := { criminal := true }

/-- 2017도9459-1 (선고 20200409). 검사 상고에 대해 범죄의 증명이 없다며 피고인 1에게 무죄를 선고한 원심을 유지했다. 원심에 창작성 및 공동저작자에 관한 법리오해가 없다고만 하여 구체적 무죄 근거는 판결문에 드러나지 않는다. -/
def «2017도9459-1» : Facts := { criminal := true, act := .moral }

/-- 2017도9459-2 (선고 20200409). 대상 저작물이 이전에 공표된 적이 있어도 제137조 제1항 제1호 범죄 성립에 영향이 없다. 원심의 유죄 판단에 '공표' 및 구성요건적 착오에 관한 법리오해가 없다고 했다. -/
def «2017도9459-2» : Facts := { criminal := true, act := .moral }

/-- 2020도6425-1 (선고 20201210). 원심은 부칙 제4조 제3항의 이용행위가 실질적 동일성 유지 범위에 한정된다는 전제에서 유죄로 보았으나, 대법원은 이를 법리오해로 보고 파기환송했다. 신판은 구 번역본과 실질적으로 유사한 범위에서 이용한 것으로 부칙상 허용되는 2차적저작물 이용행위에 포함된다(무죄 방향의 환송). -/
def «2020도6425-1» : Facts := { criminal := true, actDate := some 20120315, exception := some true }

/-- 2020도13556-1 (선고 20210826). 피해자 교재 해당 부분의 편집저작물성, 실질적 유사성, 의거성(피해자 교재 참조), 고의를 모두 인정하여 유죄로 본 원심을 유지했다. 양형부당 주장은 적법한 상고이유가 아니다. -/
def «2020도13556-1» : Facts := { criminal := true }

/-- 2021도10903-1 (선고 20211125). 정범의 공중송신권 침해가 종료되기 전에 이를 충분히 인식하면서 460건의 링크를 광고수익 목적으로 유형별 분류·검색기능과 함께 계속 게시한 것은 방조범이 성립할 수 있다. 링크 행위가 정범의 실행행위를 용이하게 하지 않는다며 무죄로 본 원심을 2017도19025 전원합의체 판결에 따라 파기했다. -/
def «2021도10903-1» : Facts := { criminal := true, actDate := some 20140411 }

/-- 2021도10903-2 (선고 20211125). 인터넷 검색으로 링크가 불법이 아니라는 정보를 얻었을 뿐 기관 질의나 법률자문을 받지 않았고, 2012도13748 판결은 사이트 운영 개시 후 선고되어 이를 신뢰했다고 보기도 어렵다. 일시적으로 처벌대상이 아니라는 판례가 있었다는 사정만으로 정당한 이유가 없다며 원심의 법률의 착오 판단을 배척했다. -/
def «2021도10903-2» : Facts := { criminal := true, actDate := some 20140411 }

/-- 2023도17354-1 (선고 20240416). 피고인이 작업기간 단축을 위해 피해자 데이터베이스를 그대로 복제해 양적 또는 질적으로 상당한 부분을 복제했다고 본 원심의 유죄 판단을 유지했다. 공소사실 특정 등 법리오해 주장도 배척했다. -/
def «2023도17354-1» : Facts := { criminal := true }

/-- 2011다101148-1 (선고 20150409). 이용권은 채권에 불과하므로 신탁 종료 후에는 승계 약정 등 특별한 사정이 없으면 수탁자의 이용허락으로 원저작권자에게 대항할 수 없다. 정액제·기간무제한이라는 사정만으로 원고의 묵시적 승계 동의도 인정되지 않는다며, 대항할 수 있다고 본 원심을 파기했다. -/
def «2011다101148-1» : Facts := { actDate := some 20040406 }

/-- 2011다101148-2 (선고 20150409). 그러한 변경은 음악저작물을 노래반주기에 이용할 때 일반적으로 통용되는 범위를 초과하지 않는다며 동일성유지권 침해 주장을 배척한 원심을 유지했다. -/
def «2011다101148-2» : Facts := { act := .moral, useAct := some false }

/-- 2011다101148-3 (선고 20150409). 인터넷 사이트상 이용행위가 이용허락 범위를 벗어난 것이라는 원심 판단을 유지했다. -/
def «2011다101148-3» : Facts := { act := .transmit }

/-- 2011다101148-4 (선고 20150409). 작곡가를 소외인으로 표시하거나 표시하지 않아 성명표시권을 침해했고 과실도 있다는 원심을 유지했다. 다만 저작인격권 손해액이 구분 산정되지 않아 저작인격권 부분 전체가 파기되었다. -/
def «2011다101148-4» : Facts := { act := .moral }

/-- 2011다101148-5 (선고 20150409). 미리듣기는 음원 일부를 변경 없이 통상적 방법으로 전송하는 것이어서 수요자가 일부임을 쉽게 알 수 있고 사상·감정 왜곡이나 내용·형식 오인 우려가 없어, 이용허락이 없더라도 동일성유지권 침해가 아니다. 침해를 인정한 원심을 파기했다. -/
def «2011다101148-5» : Facts := { act := .moral, useAct := some false }

/-- 2011다101148-6 (선고 20150409). 정보제공계약 내용상 단순 매개 온라인서비스제공자가 아니라 자신의 이름으로 복제·전송을 포함한 서비스를 제공한 주체이고, 고의·과실이 없다는 주장도 배척한 원심을 유지했다. -/
def «2011다101148-6» : Facts := { criminal := false }

/-- 2013다14828-1 (선고 20150813). 전체가 창작물이라도 창작성 없는 부분에는 복제권 효력이 미치지 않으므로, 일부 복제가 다투어지면 그 부분의 창작성부터 살펴야 한다. 원고 대비 부분은 선행곡에 의거한 것으로 창작성 있는 표현이 아닌데도 심리 없이 손해배상책임을 인정한 원심을 파기환송했다. -/
def «2013다14828-1» : Facts := { original := some false }

/-- 2015다1017-1 (선고 20171123). HDD 설치는 영구적 복제이나 피고가 제공한 업데이트 과정을 통해 피고의 허락하에 복제가 완료되었다. 약관상 사용 방법·조건 위반은 채무불이행책임은 별론으로 복제권 침해가 아니라며 피고 주장을 배척한 원심 결론을 유지했다. -/
def «2015다1017-1» : Facts := { licensed := some true }

/-- 2015다1017-2 (선고 20171123). 실행 과정의 일시적 복제는 제35조의2의 원활하고 효율적인 정보처리를 위해 필요한 범위 내여서 일시적 복제권 침해가 아니라고 본 원심 결론을 유지했다. 약관이 비업무용에만 일시적 복제를 허락하더라도 계약 위반일 뿐 저작권 침해가 아니다. -/
def «2015다1017-2» : Facts := { licensed := some true, exception := some true }

/-- 2016다271608-1 (선고 20190228). 회원들이 원고 허락 없이 동영상을 카페에 업로드해 일반인이 재생·시청할 수 있게 하여 고의 또는 과실로 복제권·전송권을 침해했다는 원심 판단을 유지했다. -/
def «2016다271608-1» : Facts := { act := .transmit }

/-- 2016다271608-2 (선고 20190228). 원고의 요청서는 검색어와 카페 대표주소만 기재하고 URL이나 게시물 제목을 특정하지 않아 구체적·개별적 삭제·차단 요구로 보기 어렵고, 피고가 게시 사정을 구체적으로 인식하거나 기술적·경제적으로 관리·통제할 수 있었다고 보기도 어렵다. 삭제·차단 의무를 전제로 방조에 의한 공동불법행위책임을 인정한 원심을 파기했다. -/
def «2016다271608-2» : Facts := { accessoryDuty := some false }

/-- 2020다244672-1 (선고 20210603). 전속계약 해지 후 피고가 원고 녹음실의 MR파일을 외장 하드에 다운로드한 것은 음반제작자의 복제권 침해이고, 원본을 원고가 보유하더라도 정당한 대가 상당 손해가 있다고 볼 여지가 있다. 손해 발생을 부정한 원심을 파기했다. -/
def «2020다244672-1» : Facts := { criminal := false }

/-- 2021다236111-1 (선고 20210909). 업무상저작물 요건인 '법인 등의 기획'이 없다고 보아 원고의 저작권을 인정하고 피고의 침해 및 제125조 제2항에 따른 통상 사용료 39,600,000원의 손해를 인정한 원심을 유지했다. -/
def «2021다236111-1» : Facts := { criminal := false }

/-- 2019다283725-2 (선고 20221117). 분배기준은 신탁관리업자의 재량이고 개정은 이용 실태 파악 곤란 등을 고려한 것으로 사회관념상 현저히 타당성을 잃었다고 보기 어려우며, 로그데이터 기반 부분만 제외해 저작권의 본질적 내용 침해도 아니다. 원고들 주장을 배척한 원심을 유지했다. -/
def «2019다283725-2» : Facts := { criminal := false }

/-- 2023다290386-1 (선고 20250123). 원심은 대상 음원파일이 시판 음원파일의 복제물이어서 판매용 음반이라 보아 청구를 기각했으나, 대법원은 매장음악서비스를 위해 고정된 음반은 판매용 음반이 아니어서 매장 재생은 원고의 공연권 침해라며 파기환송했다. -/
def «2023다290386-1» : Facts := { act := .perform, actDate := some 20140401 }

/-- 2023다297400-1 (선고 20250904). 원심이 도면을 응용미술저작물로만 보고 건축저작물이 될 수 없다고 한 것은 잘못이나(실내건축도 건축저작물로 보호 가능), 응용미술·건축저작물 어느 쪽으로도 창작성이 없어 저작권 침해 청구를 배척한 결론은 정당하다. 파기자판은 추가된 예비적 청구에 대한 주문 누락 때문이며 피고 3의 영업비밀 침해만 일부 인용되었다. -/
def «2023다297400-1» : Facts := { actDate := some 20180503, original := some false }

/-- 2011도10872-1 (선고 20150611). 피고인이 양형부당 외 항소이유를 철회하여 사실오인·법리오해 주장은 적법한 상고이유가 아니라고 하면서, 직권으로 음란 영상저작물도 보호된다는 전제에서 공소사실을 유죄로 인정한 제1심을 유지한 원심을 수긍하였다. -/
def «2011도10872-1» : Facts := { criminal := true }

/-- 2015도16701-1 (선고 20160526). 앱 아이콘 클릭 시 인터넷 링크처럼 피해자 제작 모바일 웹페이지로 연결될 뿐이어서 복제·전시가 아니고 2차적저작물에도 해당하지 않는다고 보아 무죄를 선고한 제1심을 유지한 원심을 수긍하고 검사의 상고를 기각하였다. 대상은 모바일 웹페이지(저작물 유형 미특정). -/
def «2015도16701-1» : Facts := { criminal := true, act := .other, useAct := some false, link := true }

/-- 2015도1877-1 (선고 20170818). 복제·개작으로 침해 프로그램을 만든 사람은 침해 복제물을 '취득한 자'에 해당하지 않으므로 제29조 제1항 위반으로 처벌하면 족하고 제4항 제2호 위반은 아니라고 본 원심을 수긍하여 검사의 상고를 기각하였다. -/
def «2015도1877-1» : Facts := { criminal := true, act := .other, useAct := some false }

/-- 2015도1877-2 (선고 20170818). 피고인들이 퇴사 후 이 사건 프로그램의 상당부분을 이용하여 공소외 2 회사를 위한 프로그램을 개발함으로써 개작하였다고 본 원심을 수긍하여 피고인들의 상고를 기각하였다(구 프로그램보호법상 '개작'). -/
def «2015도1877-2» : Facts := { criminal := true, act := .derivative }

/-- 2017도18230-1 (선고 20180124). 1차(2012. 3. 10.경)·2차(2013. 9. 10.경) 개정판은 출판사 직원들이 피고인들과 무관하게 공동저작자를 추가하여 발행한 것으로 보이고 피고인들이 이를 승낙·용인하였다는 자료가 없어 범죄의 증명이 없다고 본 원심을 수긍하였다. 저작자 허위표시 공표죄로 저작재산권 침해죄는 아니다. -/
def «2017도18230-1» : Facts := { criminal := true, act := .other, actDate := some 20120310, intent := some false }

/-- 2017도18230-2 (선고 20180124). 3차 개정판은 인쇄 후 창고 입고 직후 압수되어 시중에 출고되지 않았으므로 복제만 있고 배포가 없어 발행(공표)에 해당하지 않는다고 보아 무죄로 판단한 제1심을 유지한 원심을 수긍하였다. -/
def «2017도18230-2» : Facts := { criminal := true, act := .other, actDate := some 20150920, useAct := some false }

/-- 2019도9601-1 (선고 20200429). 피해자 건축물의 창작성을 인정하고 피고인 건축물과의 실질적 유사성을 인정한 원심판단을 수긍하여 피고인의 상고를 기각하였다. -/
def «2019도9601-1» : Facts := { criminal := true, actDate := some 20130801 }

/-- 2018도525-1 (선고 20210708). 피고인 2는 저작자로 볼 수 없고 피고인 1은 이를 알면서 공동저작자 표시를 승낙하였다고 보아 피고인들을 유죄로 판단한 원심을 수긍하였다. 저작재산권 침해가 아닌 저작자 허위표시 공표죄 사안. -/
def «2018도525-1» : Facts := { criminal := true, act := .other }

/-- 2017도19025-1 (선고 20210909). 링크는 웹 위치 정보 또는 경로를 나타낸 것에 지나지 않고 전송 주체는 업로드한 측이므로 링크 행위는 전송에 해당하지 않는다는 확립된 판례를 유지하였다(정범 성립 부정). -/
def «2017도19025-1» : Facts := { criminal := true, act := .transmit, useAct := some false, link := true }

/-- 2017도19025-2 (선고 20210909). 정범이 게시를 철회하지 않는 한 범죄행위가 종료되지 않아 방조 대상이 되고, 피고인이 침해 사실을 충분히 인식하면서 광고수익 목적의 링크 사이트에 450회 링크를 영리적·계속적으로 게시한 것은 방조범이 성립할 수 있다고 보아, 방조가 될 수 없다며 무죄로 본 원심을 파기환송하였다(종전 2012도13748 판결 변경, 반대의견 3인). 영리·상습 방조이므로 고소 불요. -/
def «2017도19025-2» : Facts := { criminal := true, actDate := some 20150725 }

/-- 2020도10180-1 (선고 20231130). 약 3년 6개월간 45개 저작물을 피해자 성명 표시 없이 자신의 저작물처럼 게시하여 성명표시권을 침해하고, 피해자의 사회적 평판이 의심받을 위험을 야기하여 명예를 훼손하였다고 본 원심의 유죄 판단을 수긍하였다(act_date는 '2015. 3. 무렵'을 월 첫날로 기재). -/
def «2020도10180-1» : Facts := { criminal := true, act := .moral, actDate := some 20150301 }

/-- 2020도10180-2 (선고 20231130). 임의로 내용을 더하거나 변경하여 동일성유지권을 침해하였고, 피고인의 주관이나 오류가 원래 피해자 저작물에 있던 것으로 오해되어 피해자의 전문성에 대한 신망이 저하될 위험이 있다고 보아 유죄 판단을 수긍하였다. -/
def «2020도10180-2» : Facts := { criminal := true, act := .moral, actDate := some 20150301 }

/-- 2022도2827-1 (선고 20251211). 원심은 1987. 6. 30. 이전 공표 음반의 외국인 실연자 전송권이 사망 다음 해부터 30년간 보호된다며 유죄로 보았으나, 대법원은 실연자 국적국에서 보호기간이 만료되면 제64조 제2항에 따라 국내 보호기간이 인정되지 않으므로 국적국과 만료 여부를 심리하라며 유죄 부분을 파기환송하였다(만료 여부 미확정이므로 term_expired는 null). 대상은 실연(저작인접권)이라 work_typ -/
def «2022도2827-1» : Facts := { criminal := true, act := .transmit, actDate := some 20170301, owner := none }

/-- 2012다109798-1 (선고 20150409). 이용허락에 따른 이용권은 채권적 성질에 불과하므로 승계 약정 등 특별한 사정이 없는 한 신탁종료 후 이용행위에 대하여 수탁자의 이용허락으로 원저작권자에게 대항할 수 없다고 보아, 대항할 수 있다고 본 원심을 파기하였다. -/
def «2012다109798-1» : Facts := { criminal := false }

/-- 2012다109798-2 (선고 20150409). 녹음파일 저장은 이용자의 복제행위에 의한 것이라며 피고 1 회사의 침해를 부정한 원심을 수긍하였다(침해 주체 문제). -/
def «2012다109798-2» : Facts := { criminal := false, useAct := some false }

/-- 2012다109798-3 (선고 20150409). 사적 이용행위라며 침해를 부정한 원심에 사적 이용을 위한 복제에 관한 법리오해가 있다고 보아 파기하였다. -/
def «2012다109798-3» : Facts := { criminal := false }

/-- 2012다109798-4 (선고 20150409). 노래반주기 이용 시 일반적으로 통용되는 범위를 초과한 변경으로 보기 어렵다며 동일성유지권 침해를 부정한 원심을 수긍하였다. -/
def «2012다109798-4» : Facts := { act := .moral, useAct := some false }

/-- 2012다109798-5 (선고 20150409). 미리보기는 성격상 일부만 제공됨이 분명하여 전부로 오인될 염려가 없으므로 동일성유지권 침해가 아니라는 원심을 수긍하였다. -/
def «2012다109798-5» : Facts := { act := .moral, useAct := some false }

/-- 2012다109798-6 (선고 20150409). 피고 3·4 회사가 서비스 운영 주체로서 이용허락 없이 음악저작물을 이용하여 저작재산권 침해의 고의·과실이 있다고 본 원심을 수긍하였다. -/
def «2012다109798-6» : Facts := { criminal := false }

/-- 2014다5333-1 (선고 20160817). 원고와 이엑스이 사이에 지휘·감독관계 등 특별한 사정이 없으므로 위 약정은 이 사건 프로그램 저작재산권 전부 양도 약정이라고 본 원심을 수긍하였다. -/
def «2014다5333-1» : Facts := { owner := some false }

/-- 2014다5333-2 (선고 20160817). 2차적저작물 양도로 원저작물 저작재산권이 당연히 양도되지는 않지만, 개작권이 함께 양도되었고 오라클 기반 소스코드 제공, 계약 목적, 원고의 무이의 등에 비추어 오라클로의 전환 개작에 대해 원저작물 이용허락이 있었다고 보아 침해를 부정한 원심을 수긍하였다. -/
def «2014다5333-2» : Facts := { act := .derivative, licensed := some true }

/-- 2017다222757-1 (선고 20170907). 링크는 웹 위치 정보 내지 경로를 나타낸 것에 불과하여 전송에 해당하지 않으므로 전송권을 직접 침해하는 행위로 보기 어렵다는 원심을 수긍하였다. -/
def «2017다222757-1» : Facts := { act := .transmit, useAct := some false, link := true }

/-- 2016다227625-1 (선고 20180515). 창작성, 실질적 유사성, 의거관계를 모두 인정하여 피고들의 숭례문 모형 제작·판매가 저작재산권 침해라고 본 원심을 수긍하였다. 모형의 저작물 유형은 판결에 명시되지 않아 '미술'로 분류. -/
def «2016다227625-1» : Facts := { criminal := false }

/-- 2017다212095-1 (선고 20190627). 원고 게임물의 창작적 개성을 제대로 심리하지 않고 실질적 유사성을 부정한 원심에 게임저작물의 창작성과 실질적 유사성에 관한 법리오해가 있다고 보아 파기환송하였다(법리 방향은 침해). 게임물은 복합적 저작물이라 work_type은 '기타'. -/
def «2017다212095-1» : Facts := { criminal := false }

/-- 2017다261981-1 (선고 20210624). 원고 설계도서의 저작물성과 피고 설계도서와의 실질적 유사성을 인정하여 피고들의 손해배상책임을 인정한 원심을 수긍하였다. 원고 동의 없이 일부 수정하여 제작한 행위로 복제/2차적저작물작성 구분은 판결에 명시되지 않음. -/
def «2017다261981-1» : Facts := { criminal := false }

/-- 2021다303134-1 (선고 20220414). 제품키만 구입한 이용자가 사용권 계약상 허용되지 않는 방식으로 프로그램을 다운로드·복제하는 것은 저작권 침해이고 제품키 판매는 그 방조이며, 이미 사용된 제품키 구입만으로 라이선스가 이전되지 않는다고 본 원심을 수긍하였다. -/
def «2021다303134-1» : Facts := { criminal := false }

/-- 2021다216872-1 (선고 20240711). 공정이용 법리를 적용해 침해를 부정한 원심을 파기환송하였다(법리 방향은 침해). -/
def «2021다216872-1» : Facts := { fairUse := some false }

/-- 2021다216872-2 (선고 20240711). 노래비 제작(2005년경) 당시 이미 신탁으로 권리가 참가인에게 이전되었다면 망인은 이용허락 권한이 없으므로, 신탁계약 체결 시기·내용을 심리하지 않고 망인의 묵시적 허락을 인정한 원심을 파기환송하였다(이용허락 유효 여부는 미확정). -/
def «2021다216872-2» : Facts := { criminal := false }

/-- 2021다216872-3 (선고 20240711). 묵시적·포괄적 허락에 따른 것이라는 원심판단을 수긍하였다. -/
def «2021다216872-3» : Facts := { licensed := some true }

/-- 2021다216872-4 (선고 20240711). 동상들이 참가인이 관리하는 저작권을 침해하지 않는다는 원심을 수긍하였다. -/
def «2021다216872-4» : Facts := { original := some false }

/-- 2021다216872-5 (선고 20240711). 태안군은 2 노래비의 제작·관리 주체가 아니고 제천시는 3 노래비 관련 침해에 가담·방조하지 않았다는 원심을 수긍하였다. -/
def «2021다216872-5» : Facts := { criminal := false, accessoryDuty := some false }

/-- 2023다300443-1 (선고 20250123). 시중 판매 음원파일의 복제물이므로 판매용 음반이라며 공연권 제한을 인정한 원심을 파기환송하였다(act_date는 '2013. 1. 무렵'을 월 첫날로 기재). -/
def «2023다300443-1» : Facts := { act := .perform, actDate := some 20130101 }

/-- 2024다228661-1 (선고 20260226). 원고가 특정한 구성요소의 선택·배치·조합 형상의 창작성을 심리하지 않고 창작성을 부정하여 청구를 기각한 원심을 파기환송하였다. 대법원은 창작성 부정 판단만 배척하였고 실질적 유사성 등 나머지 요건은 판단하지 않았다(침해 방향은 법리 방향 기준). -/
def «2024다228661-1» : Facts := { criminal := false }

/-- 2015도3352-2 (선고 20150709). 실제 공연행위자는 노래방 영업주이므로 피고인들을 직접정범으로 본 원심 설시는 잘못이나, 영업주들의 정액제 공연허락은 보호조치를 통한 인증을 전제로 한 것이어서 무력화 장치를 사용한 경우 저작권자의 진정한 허락이 없다. 사정을 모르는 영업주로 하여금 허락 없이 공연하게 한 간접정범으로서 같은 형으로 처벌되므로 유죄 결론은 정당하다고 하였다. -/
def «2015도3352-2» : Facts := { criminal := true, act := .perform }

/-- 2014도16517-1 (선고 20160729). 선행 저작자인 피해자는 자신의 창작으로 완결된 저작물을 만들려는 의사만 있었고 해지 후 이용금지까지 통보했으므로 공동창작 의사가 없다. 전체 극본이 공동저작물이라 침해가 아니라는 상고이유를 배척하고 유죄 원심을 유지하였다. -/
def «2014도16517-1» : Facts := { criminal := true, act := .derivative, actDate := some 20101025 }

/-- 2014도16517-2 (선고 20160729). 집필계약 내용, 피고인들의 지위, 소설 출판 경위, 기울인 주의 정도 등에 비추어 고의가 인정되고 침해가 아니라고 믿은 데 정당한 이유가 없다는 원심을 지지하였다. -/
def «2014도16517-2» : Facts := { criminal := true, act := .derivative, actDate := some 20101025 }

/-- 2016도16031-1 (선고 20171026). 저작자 아닌 자(교수)를 공저자로 표시하여 서적을 발행한 사안에서, 실제 저작자와 표시된 자의 동의가 있었거나 저작물이 이전에 공표되었더라도 죄가 성립한다고 보아 유죄 원심을 유지하였다. -/
def «2016도16031-1» : Facts := { criminal := true, act := .moral }

/-- 2017도18746-2 (선고 20180124). 발행의 정의 중 '복제·배포'는 '복제하여 배포하는 행위'로 엄격히 해석해야 하므로 복제만으로는 발행이 아니다. 3차 개정판은 인쇄되어 창고에 입고된 직후 압수되어 시중에 출고되지 않았으므로 공표가 없다고 보아 무죄를 유지하였다. -/
def «2017도18746-2» : Facts := { criminal := true, act := .moral, actDate := some 20150920, useAct := some false }

/-- 2018도144-1 (선고 20210715). 저작자 아닌 자를 저작자로 표시하여 공표한 이상 특별한 사정이 없는 한 당사자 동의가 있어도 죄가 성립하고, 실제 저작자가 가담하면 공범으로 처벌할 수 있으며 대상 저작물이 이전에 공표되었어도 무방하다. 피고인 1~3에 대한 유죄 원심을 유지하였다. -/
def «2018도144-1» : Facts := { criminal := true, act := .moral }

/-- 2016도8040-1 (선고 20210930). 정범들이 허락 없이 해외 동영상 사이트에 영상저작물을 올려 공중송신권을 침해하는 중에, 피고인이 이를 알면서 링크 636건을 광고 수익 사이트에 유형별로 게시한 것은 공중송신권 침해의 방조에 해당한다. 링크가 실행행위를 용이하게 하지 않는다며 무죄로 본 원심을 파기환송하였다(2017도19025 전원합의체 판결 법리). -/
def «2016도8040-1» : Facts := { criminal := true, actDate := some 20140925, link := true, act := .transmit }

/-- 2020도17863-1 (선고 20231207). 실질적 유사성은 창작적 표현형식만 대비하여 판단해야 한다는 법리에 따라, 촙파를 제외한 나머지 블록 모형이 캐릭터들과 실질적으로 유사하다는 원심 판단에 법리오해가 없다고 하였다. -/
def «2020도17863-1» : Facts := { criminal := true }

/-- 2020도17863-2 (선고 20231207). 제품은 중국에서 거래에 제공되지 않고 곧바로 수입되어 피고인에게 처분권이 이전되었으므로 제20조 단서로 판단해야 하고, 광동이 허락받은 판매지역을 넘어 판매한 것은 저작재산권자의 허락이 없어 국내 배포권이 소진되지 않았다. 원심 설시에 부적절한 점은 있으나 침해 결론은 정당하다고 하였다. -/
def «2020도17863-2» : Facts := { criminal := true, act := .distribute }

/-- 2013다14378-1 (선고 20150312). 원고 소설이 동성애 소설 독자층에 널리 알려졌고 피고도 같은 사이트에서 활동하며 원고의 데뷔작을 읽은 점, 책을 쉽게 구할 수 있는 점, 주제·주변인물·명칭의 유사성 등을 종합하여 의거관계를 인정한 원심을 지지하였다. -/
def «2013다14378-1» : Facts := { criminal := false }

/-- 2013다14378-2 (선고 20150312). 창작적 표현형식만 대비해야 한다는 법리 아래, 두 소설이 사건전개의 중핵이 되는 인물·갈등·줄거리·에피소드에서 창작성을 상당 부분 공유한다고 본 원심의 실질적 유사성 판단을 수긍하였다. -/
def «2013다14378-2» : Facts := { criminal := false }

/-- 2016다204653-2 (선고 20160824). 매장음악서비스 제공업체가 피고 매장에 전송한 음원은 시중 판매 목적으로 제작된 음반이 아니어서 제29조 제2항이 적용되지 않는다는 원심 판단을 정당하다고 하였다. -/
def «2016다204653-2» : Facts := { act := .perform }

/-- 2014다49180-1 (선고 20171109). 원고 영상물의 저작물성을 부정한 원심 판단은 잘못이라고 하였다. 리얼리티 프로그램도 구성요소의 선택·배열이 구체적으로 어우러져 창작적 개성을 가지면 저작물로 보호된다. -/
def «2014다49180-1» : Facts := { criminal := false }

/-- 2014다49180-2 (선고 20171109). 저작물성을 부정한 원심 이유는 잘못이나 피고 영상물 1과의 실질적 유사성을 부정한 결론은 수긍하여 이 부분 상고를 기각하였다. -/
def «2014다49180-2» : Facts := { similar := some false }

/-- 2014다49180-3 (선고 20171109). 원심은 선택·배열의 창작성을 심리하지 않은 채 저작물성을 부정하고 실질적 유사성도 단정적으로 부정하였으므로 창작성과 실질적 유사성 법리를 오해하였다며 피고 영상물 2 부분을 파기환송하였다(유사성 인정 '여지'가 있다는 취지). -/
def «2014다49180-3» : Facts := { criminal := false, similar := none }

/-- 2016다20916-1 (선고 20181115). 라이선스 계약은 약정한 최대 수를 넘는 일시적 복제를 허락하지 않았고, 원고 소프트웨어로 RAM에 남는 복제는 독립한 경제적 가치를 가져 제35조의2 면책 범위 밖이다. 원고 소프트웨어가 일시적 복제권을 침해하였다는 원심 결론을 정당하다고 하였다. -/
def «2016다20916-1» : Facts := { criminal := false }

/-- 2016다208600-1 (선고 20191227). 기획안은 창작성이 있고 체험전은 제5조 제1항의 2차적저작물로 보호된다는 원심 판단을 수긍하였다. -/
def «2016다208600-1» : Facts := { criminal := false }

/-- 2016다208600-2 (선고 20191227). 피고들 체험전이 원고 체험전의 창작적 표현형식을 그대로 포함하여 실질적으로 유사하므로 복제권 등 저작재산권 침해라는 원심 판단을 수긍하였다. 다만 선택적 병합 처리와 지연손해금 이율의 잘못으로 파기하고 25,000,000원 지급을 명하는 자판을 하였다. -/
def «2016다208600-2» : Facts := { criminal := false }

/-- 2019다268061-1 (선고 20210630). 원고 저작물 중 교감한 문자와 표점부호로 나타난 표현은 특별한 사정이 없는 한 창작성이 없다고 본 원심 판단을 옳다고 하였다. -/
def «2019다268061-1» : Facts := { original := some false }

/-- 2019다268061-2 (선고 20210630). 의거관계는 인정되나 실질적 유사성이 없어 저작권 침해가 아니라는 원심 판단에 법리오해가 없다고 하였다. 다만 저작권 침해 손해배상청구는 예비적 불법행위 청구와 성질상 선택적 관계여서 함께 파기되었다. -/
def «2019다268061-2» : Facts := { actDate := some 20111120, similar := some false }

/-- 2020다240304-1 (선고 20220512). 원고가 설계계약에 따라 설계도서 이용을 허락하였고 약 95% 공사가 진행된 이상 계약이 파기되어도 이용권이 건축주에게 유보되므로 원고 동의 없이 설계자·감리자를 바꿔 공사를 마무리해도 침해가 아니라는 원심을 유지하였다. -/
def «2020다240304-1» : Facts := { licensed := some true }

/-- 2020다240304-2 (선고 20220512). 원심 이유에 미흡한 부분이 있으나 저작인격권 침해를 부정한 결론은 정당하다고 하였다. 어떤 저작인격권(성명표시·동일성유지·공표)인지와 구체적 근거는 판결문에 설시되지 않았다. -/
def «2020다240304-2» : Facts := { criminal := false, act := .moral }

/-- 2021다272001-1 (선고 20240711). 게시행위가 시험 목적에 필요한 정당한 범위를 벗어나 제32조가 적용되지 않는다는 원심 판단에 법리오해가 없다고 하였다. -/
def «2021다272001-1» : Facts := { act := .transmit }

/-- 2021다272001-2 (선고 20240711). 제28조의 인용 요건(부종적 관계와 정당한 범위·공정한 관행)을 충족하지 못한다는 원심 판단을 유지하였다. -/
def «2021다272001-2» : Facts := { act := .transmit }

/-- 2021다272001-3 (선고 20240711). 공익적·비영리적 측면을 감안해도 제35조의3 제2항 각호 요소를 종합하면 통상적 이용 방법과 충돌하고 저작자의 정당한 이익을 부당하게 해치므로 공정이용이 아니라는 원심을 유지하였다. -/
def «2021다272001-3» : Facts := { act := .transmit, fairUse := some false }

/-- 2021다272001-4 (선고 20240711). 피고에게 원고의 전송권 침해에 관하여 적어도 과실이 있다고 본 원심 판단에 손해배상책임 성립요건에 관한 법리오해가 없다고 하였다. -/
def «2021다272001-4» : Facts := { act := .transmit }

/-- 2023다247450-1 (선고 20250814). 원고 곡이 구전가요에 다소의 수정·증감을 가한 데 불과하여 2차적저작물로 보호받기 어렵다는 원심 판단을 수긍하였고, 의거관계에 관한 상고이유는 가정적 판단에 대한 것이어서 판단하지 않았다. -/
def «2023다247450-1» : Facts := { original := some false }

theorem «2012도13748-1_ok» : calibrated «2012도13748-1» = noInfringe := by decide
theorem «2015도11550-1_ok» : calibrated «2015도11550-1» = infringe := by decide
theorem «2014도1196-1_ok» : calibrated «2014도1196-1» = noInfringe := by decide
theorem «2017도10838-1_ok» : calibrated «2017도10838-1» = infringe := by decide
theorem «2016도15974-1_ok» : calibrated «2016도15974-1» = infringe := by decide
theorem «2017도9459-1_fail» : calibrated «2017도9459-1» ≠ noInfringe := by decide
theorem «2017도9459-2_ok» : calibrated «2017도9459-2» = infringe := by decide
theorem «2020도6425-1_ok» : calibrated «2020도6425-1» = noInfringe := by decide
theorem «2020도13556-1_ok» : calibrated «2020도13556-1» = infringe := by decide
theorem «2021도10903-1_ok» : calibrated «2021도10903-1» = infringe := by decide
theorem «2021도10903-2_ok» : calibrated «2021도10903-2» = infringe := by decide
theorem «2023도17354-1_ok» : calibrated «2023도17354-1» = infringe := by decide
theorem «2011다101148-1_ok» : calibrated «2011다101148-1» = infringe := by decide
theorem «2011다101148-2_ok» : calibrated «2011다101148-2» = noInfringe := by decide
theorem «2011다101148-3_ok» : calibrated «2011다101148-3» = infringe := by decide
theorem «2011다101148-4_ok» : calibrated «2011다101148-4» = infringe := by decide
theorem «2011다101148-5_ok» : calibrated «2011다101148-5» = noInfringe := by decide
theorem «2011다101148-6_ok» : calibrated «2011다101148-6» = infringe := by decide
theorem «2013다14828-1_ok» : calibrated «2013다14828-1» = noInfringe := by decide
theorem «2015다1017-1_ok» : calibrated «2015다1017-1» = noInfringe := by decide
theorem «2015다1017-2_ok» : calibrated «2015다1017-2» = noInfringe := by decide
theorem «2016다271608-1_ok» : calibrated «2016다271608-1» = infringe := by decide
theorem «2016다271608-2_ok» : calibrated «2016다271608-2» = noInfringe := by decide
theorem «2020다244672-1_ok» : calibrated «2020다244672-1» = infringe := by decide
theorem «2021다236111-1_ok» : calibrated «2021다236111-1» = infringe := by decide
theorem «2019다283725-2_fail» : calibrated «2019다283725-2» ≠ noInfringe := by decide
theorem «2023다290386-1_ok» : calibrated «2023다290386-1» = infringe := by decide
theorem «2023다297400-1_ok» : calibrated «2023다297400-1» = noInfringe := by decide
theorem «2011도10872-1_ok» : calibrated «2011도10872-1» = infringe := by decide
theorem «2015도16701-1_ok» : calibrated «2015도16701-1» = noInfringe := by decide
theorem «2015도1877-1_ok» : calibrated «2015도1877-1» = noInfringe := by decide
theorem «2015도1877-2_ok» : calibrated «2015도1877-2» = infringe := by decide
theorem «2017도18230-1_ok» : calibrated «2017도18230-1» = noInfringe := by decide
theorem «2017도18230-2_ok» : calibrated «2017도18230-2» = noInfringe := by decide
theorem «2019도9601-1_ok» : calibrated «2019도9601-1» = infringe := by decide
theorem «2018도525-1_ok» : calibrated «2018도525-1» = infringe := by decide
theorem «2017도19025-1_ok» : calibrated «2017도19025-1» = noInfringe := by decide
theorem «2017도19025-2_ok» : calibrated «2017도19025-2» = infringe := by decide
theorem «2020도10180-1_ok» : calibrated «2020도10180-1» = infringe := by decide
theorem «2020도10180-2_ok» : calibrated «2020도10180-2» = infringe := by decide
theorem «2022도2827-1_ok» : calibrated «2022도2827-1» = undetermined := by decide
theorem «2012다109798-1_ok» : calibrated «2012다109798-1» = infringe := by decide
theorem «2012다109798-2_ok» : calibrated «2012다109798-2» = noInfringe := by decide
theorem «2012다109798-3_ok» : calibrated «2012다109798-3» = infringe := by decide
theorem «2012다109798-4_ok» : calibrated «2012다109798-4» = noInfringe := by decide
theorem «2012다109798-5_ok» : calibrated «2012다109798-5» = noInfringe := by decide
theorem «2012다109798-6_ok» : calibrated «2012다109798-6» = infringe := by decide
theorem «2014다5333-1_ok» : calibrated «2014다5333-1» = noInfringe := by decide
theorem «2014다5333-2_ok» : calibrated «2014다5333-2» = noInfringe := by decide
theorem «2017다222757-1_ok» : calibrated «2017다222757-1» = noInfringe := by decide
theorem «2016다227625-1_ok» : calibrated «2016다227625-1» = infringe := by decide
theorem «2017다212095-1_ok» : calibrated «2017다212095-1» = infringe := by decide
theorem «2017다261981-1_ok» : calibrated «2017다261981-1» = infringe := by decide
theorem «2021다303134-1_ok» : calibrated «2021다303134-1» = infringe := by decide
theorem «2021다216872-1_ok» : calibrated «2021다216872-1» = infringe := by decide
theorem «2021다216872-2_ok» : calibrated «2021다216872-2» = infringe := by decide
theorem «2021다216872-3_ok» : calibrated «2021다216872-3» = noInfringe := by decide
theorem «2021다216872-4_ok» : calibrated «2021다216872-4» = noInfringe := by decide
theorem «2021다216872-5_ok» : calibrated «2021다216872-5» = noInfringe := by decide
theorem «2023다300443-1_ok» : calibrated «2023다300443-1» = infringe := by decide
theorem «2024다228661-1_ok» : calibrated «2024다228661-1» = infringe := by decide
theorem «2015도3352-2_ok» : calibrated «2015도3352-2» = infringe := by decide
theorem «2014도16517-1_ok» : calibrated «2014도16517-1» = infringe := by decide
theorem «2014도16517-2_ok» : calibrated «2014도16517-2» = infringe := by decide
theorem «2016도16031-1_ok» : calibrated «2016도16031-1» = infringe := by decide
theorem «2017도18746-2_ok» : calibrated «2017도18746-2» = noInfringe := by decide
theorem «2018도144-1_ok» : calibrated «2018도144-1» = infringe := by decide
theorem «2016도8040-1_fail» : calibrated «2016도8040-1» ≠ infringe := by decide
theorem «2020도17863-1_ok» : calibrated «2020도17863-1» = infringe := by decide
theorem «2020도17863-2_ok» : calibrated «2020도17863-2» = infringe := by decide
theorem «2013다14378-1_ok» : calibrated «2013다14378-1» = infringe := by decide
theorem «2013다14378-2_ok» : calibrated «2013다14378-2» = infringe := by decide
theorem «2016다204653-2_ok» : calibrated «2016다204653-2» = infringe := by decide
theorem «2014다49180-1_ok» : calibrated «2014다49180-1» = infringe := by decide
theorem «2014다49180-2_ok» : calibrated «2014다49180-2» = noInfringe := by decide
theorem «2014다49180-3_ok» : calibrated «2014다49180-3» = undetermined := by decide
theorem «2016다20916-1_ok» : calibrated «2016다20916-1» = infringe := by decide
theorem «2016다208600-1_ok» : calibrated «2016다208600-1» = infringe := by decide
theorem «2016다208600-2_ok» : calibrated «2016다208600-2» = infringe := by decide
theorem «2019다268061-1_ok» : calibrated «2019다268061-1» = noInfringe := by decide
theorem «2019다268061-2_ok» : calibrated «2019다268061-2» = noInfringe := by decide
theorem «2020다240304-1_ok» : calibrated «2020다240304-1» = noInfringe := by decide
theorem «2020다240304-2_fail» : calibrated «2020다240304-2» ≠ noInfringe := by decide
theorem «2021다272001-1_ok» : calibrated «2021다272001-1» = infringe := by decide
theorem «2021다272001-2_ok» : calibrated «2021다272001-2» = infringe := by decide
theorem «2021다272001-3_ok» : calibrated «2021다272001-3» = infringe := by decide
theorem «2021다272001-4_ok» : calibrated «2021다272001-4» = infringe := by decide
theorem «2023다247450-1_ok» : calibrated «2023다247450-1» = noInfringe := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «2012도13748-1_literal» : literal «2012도13748-1» = noInfringe := by decide
theorem «2015도11550-1_literal» : literal «2015도11550-1» = infringe := by decide
theorem «2014도1196-1_literal» : literal «2014도1196-1» = noInfringe := by decide
theorem «2017도10838-1_literal» : literal «2017도10838-1» = infringe := by decide
theorem «2016도15974-1_literal» : literal «2016도15974-1» = infringe := by decide
theorem «2017도9459-1_literal_fails» : literal «2017도9459-1» ≠ noInfringe := by decide
theorem «2017도9459-2_literal» : literal «2017도9459-2» = infringe := by decide
theorem «2020도6425-1_literal» : literal «2020도6425-1» = noInfringe := by decide
theorem «2020도13556-1_literal» : literal «2020도13556-1» = infringe := by decide
theorem «2021도10903-1_literal» : literal «2021도10903-1» = infringe := by decide
theorem «2021도10903-2_literal» : literal «2021도10903-2» = infringe := by decide
theorem «2023도17354-1_literal» : literal «2023도17354-1» = infringe := by decide
theorem «2011다101148-1_literal» : literal «2011다101148-1» = infringe := by decide
theorem «2011다101148-2_literal» : literal «2011다101148-2» = noInfringe := by decide
theorem «2011다101148-3_literal» : literal «2011다101148-3» = infringe := by decide
theorem «2011다101148-4_literal» : literal «2011다101148-4» = infringe := by decide
theorem «2011다101148-5_literal» : literal «2011다101148-5» = noInfringe := by decide
theorem «2011다101148-6_literal» : literal «2011다101148-6» = infringe := by decide
theorem «2013다14828-1_literal» : literal «2013다14828-1» = noInfringe := by decide
theorem «2015다1017-1_literal» : literal «2015다1017-1» = noInfringe := by decide
theorem «2015다1017-2_literal» : literal «2015다1017-2» = noInfringe := by decide
theorem «2016다271608-1_literal» : literal «2016다271608-1» = infringe := by decide
theorem «2016다271608-2_literal» : literal «2016다271608-2» = noInfringe := by decide
theorem «2020다244672-1_literal» : literal «2020다244672-1» = infringe := by decide
theorem «2021다236111-1_literal» : literal «2021다236111-1» = infringe := by decide
theorem «2019다283725-2_literal_fails» : literal «2019다283725-2» ≠ noInfringe := by decide
theorem «2023다290386-1_literal» : literal «2023다290386-1» = infringe := by decide
theorem «2023다297400-1_literal» : literal «2023다297400-1» = noInfringe := by decide
theorem «2011도10872-1_literal» : literal «2011도10872-1» = infringe := by decide
theorem «2015도16701-1_literal_fails» : literal «2015도16701-1» ≠ noInfringe := by decide
theorem «2015도1877-1_literal» : literal «2015도1877-1» = noInfringe := by decide
theorem «2015도1877-2_literal» : literal «2015도1877-2» = infringe := by decide
theorem «2017도18230-1_literal» : literal «2017도18230-1» = noInfringe := by decide
theorem «2017도18230-2_literal» : literal «2017도18230-2» = noInfringe := by decide
theorem «2019도9601-1_literal» : literal «2019도9601-1» = infringe := by decide
theorem «2018도525-1_literal» : literal «2018도525-1» = infringe := by decide
theorem «2017도19025-1_literal_fails» : literal «2017도19025-1» ≠ noInfringe := by decide
theorem «2017도19025-2_literal» : literal «2017도19025-2» = infringe := by decide
theorem «2020도10180-1_literal» : literal «2020도10180-1» = infringe := by decide
theorem «2020도10180-2_literal» : literal «2020도10180-2» = infringe := by decide
theorem «2022도2827-1_literal» : literal «2022도2827-1» = undetermined := by decide
theorem «2012다109798-1_literal» : literal «2012다109798-1» = infringe := by decide
theorem «2012다109798-2_literal» : literal «2012다109798-2» = noInfringe := by decide
theorem «2012다109798-3_literal» : literal «2012다109798-3» = infringe := by decide
theorem «2012다109798-4_literal» : literal «2012다109798-4» = noInfringe := by decide
theorem «2012다109798-5_literal» : literal «2012다109798-5» = noInfringe := by decide
theorem «2012다109798-6_literal» : literal «2012다109798-6» = infringe := by decide
theorem «2014다5333-1_literal» : literal «2014다5333-1» = noInfringe := by decide
theorem «2014다5333-2_literal» : literal «2014다5333-2» = noInfringe := by decide
theorem «2017다222757-1_literal_fails» : literal «2017다222757-1» ≠ noInfringe := by decide
theorem «2016다227625-1_literal» : literal «2016다227625-1» = infringe := by decide
theorem «2017다212095-1_literal» : literal «2017다212095-1» = infringe := by decide
theorem «2017다261981-1_literal» : literal «2017다261981-1» = infringe := by decide
theorem «2021다303134-1_literal» : literal «2021다303134-1» = infringe := by decide
theorem «2021다216872-1_literal» : literal «2021다216872-1» = infringe := by decide
theorem «2021다216872-2_literal» : literal «2021다216872-2» = infringe := by decide
theorem «2021다216872-3_literal» : literal «2021다216872-3» = noInfringe := by decide
theorem «2021다216872-4_literal» : literal «2021다216872-4» = noInfringe := by decide
theorem «2021다216872-5_literal» : literal «2021다216872-5» = noInfringe := by decide
theorem «2023다300443-1_literal» : literal «2023다300443-1» = infringe := by decide
theorem «2024다228661-1_literal» : literal «2024다228661-1» = infringe := by decide
theorem «2015도3352-2_literal» : literal «2015도3352-2» = infringe := by decide
theorem «2014도16517-1_literal» : literal «2014도16517-1» = infringe := by decide
theorem «2014도16517-2_literal» : literal «2014도16517-2» = infringe := by decide
theorem «2016도16031-1_literal» : literal «2016도16031-1» = infringe := by decide
theorem «2017도18746-2_literal» : literal «2017도18746-2» = noInfringe := by decide
theorem «2018도144-1_literal» : literal «2018도144-1» = infringe := by decide
theorem «2016도8040-1_literal» : literal «2016도8040-1» = infringe := by decide
theorem «2020도17863-1_literal» : literal «2020도17863-1» = infringe := by decide
theorem «2020도17863-2_literal» : literal «2020도17863-2» = infringe := by decide
theorem «2013다14378-1_literal» : literal «2013다14378-1» = infringe := by decide
theorem «2013다14378-2_literal» : literal «2013다14378-2» = infringe := by decide
theorem «2016다204653-2_literal» : literal «2016다204653-2» = infringe := by decide
theorem «2014다49180-1_literal» : literal «2014다49180-1» = infringe := by decide
theorem «2014다49180-2_literal» : literal «2014다49180-2» = noInfringe := by decide
theorem «2014다49180-3_literal» : literal «2014다49180-3» = undetermined := by decide
theorem «2016다20916-1_literal» : literal «2016다20916-1» = infringe := by decide
theorem «2016다208600-1_literal» : literal «2016다208600-1» = infringe := by decide
theorem «2016다208600-2_literal» : literal «2016다208600-2» = infringe := by decide
theorem «2019다268061-1_literal» : literal «2019다268061-1» = noInfringe := by decide
theorem «2019다268061-2_literal» : literal «2019다268061-2» = noInfringe := by decide
theorem «2020다240304-1_literal» : literal «2020다240304-1» = noInfringe := by decide
theorem «2020다240304-2_literal_fails» : literal «2020다240304-2» ≠ noInfringe := by decide
theorem «2021다272001-1_literal» : literal «2021다272001-1» = infringe := by decide
theorem «2021다272001-2_literal» : literal «2021다272001-2» = infringe := by decide
theorem «2021다272001-3_literal» : literal «2021다272001-3» = infringe := by decide
theorem «2021다272001-4_literal» : literal «2021다272001-4» = infringe := by decide
theorem «2023다247450-1_literal» : literal «2023다247450-1» = noInfringe := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("2012도13748-1", «2012도13748-1», noInfringe),
  ("2015도11550-1", «2015도11550-1», infringe),
  ("2014도1196-1", «2014도1196-1», noInfringe),
  ("2017도10838-1", «2017도10838-1», infringe),
  ("2016도15974-1", «2016도15974-1», infringe),
  ("2017도9459-1", «2017도9459-1», noInfringe),
  ("2017도9459-2", «2017도9459-2», infringe),
  ("2020도6425-1", «2020도6425-1», noInfringe),
  ("2020도13556-1", «2020도13556-1», infringe),
  ("2021도10903-1", «2021도10903-1», infringe),
  ("2021도10903-2", «2021도10903-2», infringe),
  ("2023도17354-1", «2023도17354-1», infringe),
  ("2011다101148-1", «2011다101148-1», infringe),
  ("2011다101148-2", «2011다101148-2», noInfringe),
  ("2011다101148-3", «2011다101148-3», infringe),
  ("2011다101148-4", «2011다101148-4», infringe),
  ("2011다101148-5", «2011다101148-5», noInfringe),
  ("2011다101148-6", «2011다101148-6», infringe),
  ("2013다14828-1", «2013다14828-1», noInfringe),
  ("2015다1017-1", «2015다1017-1», noInfringe),
  ("2015다1017-2", «2015다1017-2», noInfringe),
  ("2016다271608-1", «2016다271608-1», infringe),
  ("2016다271608-2", «2016다271608-2», noInfringe),
  ("2020다244672-1", «2020다244672-1», infringe),
  ("2021다236111-1", «2021다236111-1», infringe),
  ("2019다283725-2", «2019다283725-2», noInfringe),
  ("2023다290386-1", «2023다290386-1», infringe),
  ("2023다297400-1", «2023다297400-1», noInfringe),
  ("2011도10872-1", «2011도10872-1», infringe),
  ("2015도16701-1", «2015도16701-1», noInfringe),
  ("2015도1877-1", «2015도1877-1», noInfringe),
  ("2015도1877-2", «2015도1877-2», infringe),
  ("2017도18230-1", «2017도18230-1», noInfringe),
  ("2017도18230-2", «2017도18230-2», noInfringe),
  ("2019도9601-1", «2019도9601-1», infringe),
  ("2018도525-1", «2018도525-1», infringe),
  ("2017도19025-1", «2017도19025-1», noInfringe),
  ("2017도19025-2", «2017도19025-2», infringe),
  ("2020도10180-1", «2020도10180-1», infringe),
  ("2020도10180-2", «2020도10180-2», infringe),
  ("2022도2827-1", «2022도2827-1», undetermined),
  ("2012다109798-1", «2012다109798-1», infringe),
  ("2012다109798-2", «2012다109798-2», noInfringe),
  ("2012다109798-3", «2012다109798-3», infringe),
  ("2012다109798-4", «2012다109798-4», noInfringe),
  ("2012다109798-5", «2012다109798-5», noInfringe),
  ("2012다109798-6", «2012다109798-6», infringe),
  ("2014다5333-1", «2014다5333-1», noInfringe),
  ("2014다5333-2", «2014다5333-2», noInfringe),
  ("2017다222757-1", «2017다222757-1», noInfringe),
  ("2016다227625-1", «2016다227625-1», infringe),
  ("2017다212095-1", «2017다212095-1», infringe),
  ("2017다261981-1", «2017다261981-1», infringe),
  ("2021다303134-1", «2021다303134-1», infringe),
  ("2021다216872-1", «2021다216872-1», infringe),
  ("2021다216872-2", «2021다216872-2», infringe),
  ("2021다216872-3", «2021다216872-3», noInfringe),
  ("2021다216872-4", «2021다216872-4», noInfringe),
  ("2021다216872-5", «2021다216872-5», noInfringe),
  ("2023다300443-1", «2023다300443-1», infringe),
  ("2024다228661-1", «2024다228661-1», infringe),
  ("2015도3352-2", «2015도3352-2», infringe),
  ("2014도16517-1", «2014도16517-1», infringe),
  ("2014도16517-2", «2014도16517-2», infringe),
  ("2016도16031-1", «2016도16031-1», infringe),
  ("2017도18746-2", «2017도18746-2», noInfringe),
  ("2018도144-1", «2018도144-1», infringe),
  ("2016도8040-1", «2016도8040-1», infringe),
  ("2020도17863-1", «2020도17863-1», infringe),
  ("2020도17863-2", «2020도17863-2», infringe),
  ("2013다14378-1", «2013다14378-1», infringe),
  ("2013다14378-2", «2013다14378-2», infringe),
  ("2016다204653-2", «2016다204653-2», infringe),
  ("2014다49180-1", «2014다49180-1», infringe),
  ("2014다49180-2", «2014다49180-2», noInfringe),
  ("2014다49180-3", «2014다49180-3», undetermined),
  ("2016다20916-1", «2016다20916-1», infringe),
  ("2016다208600-1", «2016다208600-1», infringe),
  ("2016다208600-2", «2016다208600-2», infringe),
  ("2019다268061-1", «2019다268061-1», noInfringe),
  ("2019다268061-2", «2019다268061-2», noInfringe),
  ("2020다240304-1", «2020다240304-1», noInfringe),
  ("2020다240304-2", «2020다240304-2», noInfringe),
  ("2021다272001-1", «2021다272001-1», infringe),
  ("2021다272001-2", «2021다272001-2», infringe),
  ("2021다272001-3", «2021다272001-3», infringe),
  ("2021다272001-4", «2021다272001-4», infringe),
  ("2023다247450-1", «2023다247450-1», noInfringe)
]

end VJK.Copyright.Validation
