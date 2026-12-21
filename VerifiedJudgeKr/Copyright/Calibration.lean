import VerifiedJudgeKr.Copyright.Infringement

/-!
# 저작권 침해 보정용 판례 (2000~2014년 선고)

`scripts/copyright/calibration.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.Copyright.Calibration

open Verdict

/-- 2000도79-1 (선고 20000328). 원심은 생활한복이 저작물에 해당하지 않는다고 보아 저작권법위반 부분을 무죄로 판단하였고, 대법원은 이를 정당하다고 하여 검사의 상고를 기각하였다. 업무방해 유죄 부분은 저작권과 무관하다. -/
def «2000도79-1» : Facts := { criminal := true, original := some false }

/-- 2002도446-1 (선고 20031023). 원심은 달마시안 캐릭터가 창작성 있는 저작물이고 피고인들이 실질적으로 유사한 개 모양을 원단에 복제·판매하였다며 유죄로 판단하였고, 대법원은 이를 수긍하여 피고인들의 상고를 배척하였다. -/
def «2002도446-1» : Facts := { criminal := true }

/-- 2002도446-2 (선고 20031023). 원심은 고소가 벅스 버니에 관한 것일 뿐이라며 뱁스 버니·버스터 버니 부분 공소를 기각하였으나, 대법원은 '버니 캐릭터'라는 총칭 기재에 위 저작물들에 대한 침해 취지가 포함되었다고 보아 원심을 파기환송하였다(유죄 부분은 경합범 관계로 함께 파기). -/
def «2002도446-2» : Facts := { criminal := true }

/-- 2005도7793-1 (선고 20060209). 원심은 썸네일 이미지 사용이 정당한 범위 안에서 공정한 관행에 합치되는 인용이라 보아 무죄를 선고하였고 대법원은 이를 수긍하였다. 고의가 없다는 원심 판단은 부가적·가정적 판단에 불과하다고 보았다. -/
def «2005도7793-1» : Facts := { criminal := true, exception := some true }

/-- 2005도872-1 (선고 20071214). 하드디스크 저장은 개정 저작권법(2000. 7. 1. 시행)상 '유형물에 고정하는 것'으로 복제에 해당한다고 보았다. 원심의 무죄 판단을 배척하는 전제가 되었다. -/
def «2005도872-1» : Facts := { criminal := true, actDate := some 20000701, digitalOnly := true }

/-- 2005도872-2 (선고 20071214). [구법(2000. 7. 1. 개정 전) 기간의 MP3 저장(디지털 저장만). 정확한 일자는 없어 그 기간 대표일 2000. 1. 1.로 입력] 구 저작권법(2000. 1. 12. 개정 전) 적용 기간에는 MP3 저장이 '유형물로 다시 제작하는 것'이 아니어서 복제가 아니므로, 2000. 7. 1. 이후 다운로드가 단정되지 않는 공소외 4, 5에 대해서는 방조범이 될 수 없다고 하여 이 부분 검사 상고를 기각하였다. -/
def «2005도872-2» : Facts := { criminal := true, digitalOnly := true, actDate := some 20000101, useAct := some true }

/-- 2005도872-3 (선고 20071214). 배포는 유형물의 형태로 일반 공중에게 양도·대여하는 것이므로 공유폴더에 담아 둔 행위는 배포가 아니라고 보았다. -/
def «2005도872-3» : Facts := { criminal := true, act := .distribute, useAct := some false }

/-- 2005도872-4 (선고 20071214). 피고인들이 이용자들의 무단 복제를 예견하면서 프로그램을 무료 배포하고 서버를 운영하며 경고에도 계속한 것은 미필적 고의에 의한 복제권 침해 방조에 해당한다. 이를 무죄로 본 원심을 파기환송하였다. -/
def «2005도872-4» : Facts := { criminal := true, actDate := some 20000701, digitalOnly := true }

/-- 2008도29-1 (선고 20090130). 원심은 평면도·배치도에 창작성이 없다고 보아 무죄를 선고하였고, 대법원은 이를 정당하다고 하여 검사의 상고를 기각하였다. -/
def «2008도29-1» : Facts := { criminal := true, actDate := some 20060701, original := some false }

/-- 2009도291-1 (선고 20110210). 이 부분은 창작성이 없어 실질적 유사성 판단의 대비대상에서 제외된다고 보았다. 원심의 무죄 판단을 수긍하였다. -/
def «2009도291-1» : Facts := { criminal := true, original := some false }

/-- 2009도291-2 (선고 20110210). 창작적 표현형식만을 대비하면 실질적 유사성이 없다고 보아 원심의 무죄 판단을 수긍하였다. -/
def «2009도291-2» : Facts := { criminal := true, similar := some false }

/-- 2009도291-3 (선고 20110210). 피해자 책자의 편집저작물성은 인정되나 피고인 책자와 실질적 유사성이 없다고 보아 원심의 무죄 판단을 수긍하였다. -/
def «2009도291-3» : Facts := { criminal := true, similar := some false }

/-- 2010도14475-1 (선고 20110908). [상습범이라 고소 불요] P2P 웹하드 사이트 대표자에게 반복적 저작권 침해 습벽이 있어 상습성이 인정되므로 고소가 소추조건이 아니라고 본 원심을 수긍하였다. 양벌규정 적용 시에도 행위자의 습벽으로 판단한다. -/
def «2010도14475-1» : Facts := { criminal := true, complaint := some true }

/-- 2010도14475-2 (선고 20110908). 회원들의 무단 공유로 복제·공중송신 침해를 조장·방조하고 기술적 조치는 형식적이었다는 사정 등을 근거로 저작권법위반방조 유죄를 유지한 원심을 수긍하였다(자유심증주의 위반 주장 배척). -/
def «2010도14475-2» : Facts := { criminal := true }

/-- 2011도5835-1 (선고 20130215). 원심은 작성 경위와 대리점계약 내용 등에 비추어 저작자들이 외국 법인에 저작권을 양도하거나 포괄적 이용허락을 하였다고 볼 수 없다고 판단하였고, 대법원은 이를 수긍하였다. -/
def «2011도5835-1» : Facts := { criminal := true }

/-- 2011도5835-2 (선고 20130215). [판결이 구 저작권법(공정이용 일반조항 신설 전) 적용 사안이라고 함. 행위일은 판결문에 없어 신설 전 대표일 2010. 1. 1.로 입력] 구법하에서 공정이용 법리가 일반조항으로 인정됨을 전제로 한 피고인의 상고이유를 배척하였다. -/
def «2011도5835-2» : Facts := { criminal := true, fairUse := some false, actDate := some 20100101 }

/-- 2011도5835-3 (선고 20130215). 원심이 저작권 침해를 인정한 것을 수긍하고, 구 제28조 해당 주장을 배척하였다. -/
def «2011도5835-3» : Facts := { criminal := true }

/-- 2011도5835-4 (선고 20130215). 원심이 사적 이용을 위한 복제가 아니라고 판단한 것을 정당하다고 하여 상고를 기각하였다. -/
def «2011도5835-4» : Facts := { criminal := true }

/-- 2012도12828-1 (선고 20140820). 창작적 표현형식만을 대비하여 실질적 유사성을 인정한 원심의 유죄 판단을 수긍하였다. 영업비밀 침해·업무상배임·절도 부분은 저작권과 무관하다. -/
def «2012도12828-1» : Facts := { criminal := true, act := .derivative }

/-- 99마7466-1 (선고 20000613). 설계도서가 교부되고 설계비 상당 부분이 지급되며 공사가 상당히 진척된 경우 계약관계가 해소되더라도 건축주에게 허여된 이용권은 유보된다고 하여, 신청인의 복제권 회복을 부정한 원심을 유지하였다(재항고 기각). -/
def «99마7466-1» : Facts := { owner := some false, licensed := some true }

/-- 99마7466-2 (선고 20000613). 복제권 양도로 공표에 동의한 것으로 추정되는 이상 설계도서가 완전히 공표되지 않았더라도 동의를 철회할 수 없다는 원심 취지를 정당하다고 보았다. -/
def «99마7466-2» : Facts := { act := .moral, licensed := some true }

/-- 2002다66946-1 (선고 20030325). 구 저작권법상 방송에는 서버까지 송신하고 이용자가 개별적으로 접속하는 인터넷방송과 같은 전송도 포함된다고 보아, 허락 없는 인터넷방송 송신을 침해로 본 원심을 수긍하였다. -/
def «2002다66946-1» : Facts := { act := .transmit }

/-- 2005다74894-1 (선고 20070222). 신보인세제 시행 전 관행상 최초 원반 제작 시 음반제작자가 저작자로부터 직접 이용허락을 받았고 원고도 이를 인정해 왔으므로, 원고는 신탁 후 체결된 이용허락계약의 효력을 다툴 수 없다는 원심을 수긍하였다. -/
def «2005다74894-1» : Facts := { licensed := some true }

/-- 2005다74894-2 (선고 20070222). [파기환송: 이용허락 범위 심리 필요 → 유보] 원심은 원반 제작자로서 복제·배포권을 가진 이상 편집음반 제작·판매가 당연히 허용된다고 보았으나, 대법원은 음반제작자의 저작인접권은 저작재산권과 별개이므로 이용허락의 구체적 범위를 심리하지 않고 비침해로 단정할 수 없다며 파기환송하였다(침해 가능성 방향). -/
def «2005다74894-2» : Facts := { licensed := none }

/-- 2005다74894-3 (선고 20070222). 저작자들이 음반제작자에게 복제·배포권 처분권한이나 제3자 이용허락 권한을 부여한 증거가 없으므로 원고의 저작재산권 침해라고 본 원심을 수긍하여 피고 도레미미디어의 상고를 기각하였다. -/
def «2005다74894-3» : Facts := { criminal := false }

/-- 2007다354-1 (선고 20090528). 원심이 나머지 기사들을 저작물로 보지 않은 것을 정당하다고 하여 원고의 상고이유를 배척하였다. -/
def «2007다354-1» : Facts := { actDate := some 20031001, original := some false }

/-- 2007다354-2 (선고 20090528). 창작적 표현형식만을 대비하여 실질적 유사성을 인정한 원심을 수긍하여 피고의 상고이유를 배척하였다. -/
def «2007다354-2» : Facts := { actDate := some 20031001 }

/-- 2009다4343-1 (선고 20100311). [링크] 인터넷 링크는 웹 위치 정보 내지 경로를 나타낸 것에 불과하여 복제·전송·전시에 해당하지 않는다고 보아 원심의 비침해 판단을 수긍하고 원고 상고를 기각하였다. -/
def «2009다4343-1» : Facts := { act := .other, useAct := some false, link := true }

/-- 2009다4343-2 (선고 20100311). [파기환송(채증법칙): 서버 직접 저장 여부 심리 필요 → 유보] 원심은 피고가 이미지를 복제·변환해 게시했다며 침해를 인정했으나, 대법원은 피고가 원래 이미지나 상세보기 이미지를 직접 관리하는 서버에 저장하였다는 입증이 없고 링크 방식으로도 구현 가능하므로 채증법칙 위반이라며 파기환송하였다. -/
def «2009다4343-2» : Facts := { useAct := none }

/-- 2009다4343-3 (선고 20100311). 성명표시권·출처명시의무의 전제인 '저작물 이용'은 복제·전송·전시 등의 방식의 이용을 뜻하는데 그러한 이용이 단정되지 않으므로, 이유는 다르나 침해를 부정한 원심 결론을 정당하다고 하였다. -/
def «2009다4343-3» : Facts := { act := .moral, useAct := some false }

/-- 2009다4343-4 (선고 20100311). [방조: 삭제·차단 의무 없음] 직접 저장 입증이 없어 직접 침해가 아니고, 침해 게시물임을 쉽게 알 수 없었고 걸러낼 기술적 수단도 없었으며 게시 사정을 인식할 수 있었음이 외관상 명백하지 않아 삭제·차단의무가 없으므로 방조책임도 없고, 회원과 사용관계도 없다는 원심을 수긍하였다. -/
def «2009다4343-4» : Facts := { accessoryDuty := some false }

/-- 2009다16742-1 (선고 20101111). 실질적 유사성이 없으므로 의거관계를 더 살필 필요 없이 침해가 아니라고 본 원심을 정당하다고 하여 원고 상고를 기각하였다. -/
def «2009다16742-1» : Facts := { similar := some false }

/-- 2010다50250-1 (선고 20120127). 원심은 고객사가 저작권 내지 개작권을 보유하였다는 전제에서 침해를 부정했으나, 대법원은 양도로 볼 수 없으므로 새로운 창작성 부가 여부에 따라 복제권 또는 개작권 침해가 된다며 파기환송하였다. -/
def «2010다50250-1» : Facts := { act := .derivative }

/-- 2010다50250-2 (선고 20120127). 원고 프로그램의 창작성과 피고 프로그램의 실질적 유사성을 인정하여 개작권 침해 및 피고 3의 공동불법행위책임을 인정한 원심을 수긍하고 피고들 상고를 기각하였다. -/
def «2010다50250-2» : Facts := { act := .derivative }

/-- 2012다41410-1 (선고 20130425). 원심은 표지·제호 디자인이 응용미술저작물이 아니라고 판단하였고, 대법원은 이를 정당하다고 하였다. 부정경쟁방지법상 영업표지·상품표지 주장도 배척되었으나 저작권과 무관하다. -/
def «2012다41410-1» : Facts := { original := some false }

/-- 2012다28745-2 (선고 20140227). 원고가 피고 회사 판매 대리점 대표자 등을 통해 동영상 복제·배포를 포괄적으로 허락하였다고 본 원심을 수긍하여, 저작권 침해를 부정한 원심 결론을 유지하였다. -/
def «2012다28745-2» : Facts := { licensed := some true }

/-- 2014다37491-1 (선고 20140925). [파기환송: 의거관계 심리 필요 → 유보] 피고가 제3자(소외 1)의 극본에 의거하여 그 허락을 받아 공연하였고 원고 극본은 미출판·미등록에 장기간 공연되지 않아 이를 몰랐을 여지가 있으므로, 의거관계, 제3자의 침해 여부, 피고의 인식 가능성을 심리하지 않은 채 손해배상을 명한 원심을 파기환송하였다. -/
def «2014다37491-1» : Facts := { act := .perform, actDate := some 20080101, access := none }

/-- 2001도4100-1 (선고 20010928). 한국음악저작권협회가 노래방 기기 제작업자에게 한 이용허락은 복제·수록·판매·배포 범위에 한정되고, 기기를 구입한 노래방 영업자의 공중 대상 재생에는 미치지 않는다. 이용허락계약 절차 규정이 없어도 계약 체결이 불가능하지 않다. 유죄를 유지한 원심을 지지. -/
def «2001도4100-1» : Facts := { criminal := true, act := .perform, actDate := some 20000212 }

/-- 2001도4100-2 (선고 20010928). 노래방은 요금만 내면 누구나 이용할 수 있는 공개된 장소이므로 각 방실이 소규모라도 일반 공중에게 공개한 공연에 해당한다. 공연법·음비게법의 별도 규정이나 유사 업종의 무단이용 사정은 결론에 영향이 없다. 원심 판단을 지지. -/
def «2001도4100-2» : Facts := { criminal := true, act := .perform, actDate := some 20000212 }

/-- 2003도7572-1 (선고 20040722). [파기환송: 응용미술 독자성 심리 필요 → 유보] 원심은 '독립적 예술적 특성·가치' 기준(구법 판례)으로 저작물성을 부정하여 무죄로 보았으나, 대법원은 2000. 7. 1. 시행 저작권법의 응용미술저작물 정의에 따라 물품과 구분되는 독자성 여부를 심리해야 한다며 파기환송. 저작물성 인정 가능성 쪽(침해 방향)의 환송이나 저작물성 자체는 확정하지 않음. -/
def «2003도7572-1» : Facts := { criminal := true, original := none }

/-- 2005도7673-2 (선고 20060224). 종업원이 저작권자가 누구인지 몰랐더라도 타인의 저작물을 영리 목적으로 임의 게시한다는 인식이 있었으므로 저작권 침해가 인정된다는 원심을 수긍. 저작권은 무방식주의로 저작한 때 발생한다. -/
def «2005도7673-2» : Facts := { criminal := true, act := .transmit }

/-- 2006도4126-1 (선고 20080626). 원심은 합의서로 저작인접권이 공유가 되었다고 보고 피고인 1이 부친 동의 없이 새 음반을 제작·판매한 것을 침해로 보았으나, 대법원은 처분문서 해석을 잘못했다며 파기환송. 저작인접권의 공유를 전제로 한 침해 판단을 배척. -/
def «2006도4126-1» : Facts := { criminal := true, owner := some false }

/-- 2008도11985-1 (선고 20090625). 피해자가 제작한 편집음악CD를 그대로 복제하여 판매한 것은 편집저작권 침해로 저작권법 제136조 제1항 위반이라는 원심을 지지. -/
def «2008도11985-1» : Facts := { criminal := true }

/-- 2009도6968-1 (선고 20100708). 피고인 1이 학교 업무용 컴퓨터에 프로그램저작물을 무단 복제하여 사용한 사실인정은 정당하고, 양형부당은 적법한 상고이유가 아니다. 피고인 1의 상고 기각. -/
def «2009도6968-1» : Facts := { criminal := true }

/-- 2009도6256-2 (선고 20110310). 침해복제물을 사정을 알고 취득하여 업무상 사용한 행위자는 직원들이고, 대표이사가 이를 지시·방치했다는 것만으로 단독정범이 될 수 없다(공동정범·방조범은 별론). 대표이사 행위를 특정하지 않고 유죄로 본 원심을 파기. -/
def «2009도6256-2» : Facts := { criminal := true, act := .other, actDate := some 20070329, useAct := some false }

/-- 2010도8467-1 (선고 20130328). 리습 파일 복제 여부는 파일별로 판단하며, 유사도가 매우 높은 파일의 복제·배포는 침해라는 원심 결론을 지지(이유 설시 부족은 있음). -/
def «2010도8467-1» : Facts := { criminal := true }

/-- 2010도8467-2 (선고 20130328). 원심은 심볼파일 전부와 라이브러리에 창작성이 있다고 전제하여 유죄로 보았으나, 대법원은 창작성 있는 부분을 가려 실질적 유사성을 판단해야 한다며 창작성·실질적 유사성 법리오해로 파기. -/
def «2010도8467-2» : Facts := { criminal := true, original := some false, similar := none }

/-- 2010도8467-3 (선고 20130328). 세 개의 폰트파일을 복제하여 배포한 이상 InerCAD에 이를 사용하는 기능이 없더라도 프로그램저작권 침해가 된다는 원심 판단을 지지. -/
def «2010도8467-3» : Facts := { criminal := true, act := .distribute }

/-- 2010도8467-4 (선고 20130328). [파기환송: 고소권 심리 필요 → 유보] 원심은 고소인이 저작권자임을 전제로 공소제기를 적법하다고 보았으나, 대법원은 고소인이 어떤 권원으로 고소했는지 심리해야 한다며 심리미진으로 파기. 고소 적법 여부 자체는 확정하지 않음. -/
def «2010도8467-4» : Facts := { criminal := true, complaint := none }

/-- 2012도10777-1 (선고 20140826). 원심은 간접적·부수적 이용으로 실질적 유사성이 없다고 보았으나, 대법원은 침해사진들에서 원저작물의 창작적 표현형식이 그대로 느껴지므로 실질적 유사성이 있다며 사진별 대비 없이 판단한 원심을 파기. -/
def «2012도10777-1» : Facts := { criminal := true, act := .distribute }

/-- 2012도10777-2 (선고 20140826). 원심은 정당한 인용으로 보았으나 대법원은 영리 목적, 비중, 수요 대체 등을 종합하면 정당한 범위 안에서 공정한 관행에 합치된 인용이 아니라고 판단하여 파기. -/
def «2012도10777-2» : Facts := { criminal := true, act := .distribute }

/-- 99다10813-1 (선고 20001024). 의거관계는 추정되나 창작적 표현형식만 대비하면 실질적 유사성이 없어 저작권 침해가 아니라는 원심을 지지. -/
def «99다10813-1» : Facts := { act := .derivative, similar := some false }

/-- 2001다50586-1 (선고 20031009). 지도책의 표현방식과 취사선택에 창작성이 없어 침해 전제 청구를 배척한 원심을 지지. -/
def «2001다50586-1» : Facts := { original := some false }

/-- 2004다10756-1 (선고 20060713). 저작권자가 음반제작자에게 제3자 이용허락권한이나 이용권 양도권한을 부여했다는 원고 주장은 증거 부족으로 배척되었고, 음반제작자로부터만 허락받아 편집음반을 복제·배포한 것은 피고의 저작권 침해라는 원심을 지지. -/
def «2004다10756-1» : Facts := { criminal := false }

/-- 2004다10756-2 (선고 20060713). 저작재산권 양도등록은 대항요건에 불과하고 침해자는 제52조의 '제3자'가 아니므로 미등록 수탁자도 손해배상을 구할 수 있다는 원심을 지지. -/
def «2004다10756-2» : Facts := { criminal := false }

/-- 2005다44138-1 (선고 20070329). 이유 설시에 미흡함은 있으나 실질적 유사성이 없어 번역저작권 침해가 아니라는 원심 결론을 지지. -/
def «2005다44138-1» : Facts := { similar := some false }

/-- 2008다77405-1 (선고 20091126). [링크] 피고들 서버의 음악저작물이 이용자에 의해 링크되었거나 피고가 URL·태그 정보를 제공했더라도 별도의 복제권·전송권 침해는 아니고 링크 사전방지 의무도 인정되지 않는다는 원심을 지지(피고들의 송신에 의한 복제·전송권 침해는 원심에서 인정됨). -/
def «2008다77405-1» : Facts := { useAct := some false, link := true }

/-- 2009다5643-1 (선고 20100311). [링크] 썸네일 이미지를 원래 이미지 저장 주소에 링크하는 방법으로 상세보기를 제공한 것만으로는 복제권·전송권·전시권 침해가 아니라는 원심을 지지. -/
def «2009다5643-1» : Facts := { act := .display, useAct := some false, link := true }

/-- 2009다5643-2 (선고 20100311). 피고가 사진을 복제·전송·전시 등의 방식으로 이용했다는 증거가 없어 성명표시권 침해가 아니라는 원심을 지지. -/
def «2009다5643-2» : Facts := { act := .moral, useAct := some false }

/-- 2009다5643-3 (선고 20100311). [방조: 삭제·차단 의무 없음] 저작권 표시 없는 사진의 침해 여부를 쉽게 알 수 없었고 자동 필터링 수단도 없었으며 게시 사정을 구체적으로 인식했거나 외관상 명백했다는 사정도 없어 삭제·차단 의무가 없다는 원심을 지지. 사용자책임도 지휘·감독관계가 없어 부정. -/
def «2009다5643-3» : Facts := { accessoryDuty := some false }

/-- 2008다44542-1 (선고 20101223). 사진저작물로 보호될 정도의 창작성이 없다는 원심을 지지하여 원고들 상고 기각. -/
def «2008다44542-1» : Facts := { original := some false }

/-- 2008다44542-2 (선고 20101223). 그림과 설명기재가 저작물이 아니라는 원심을 지지. -/
def «2008다44542-2» : Facts := { original := some false }

/-- 2010다66637-1 (선고 20120223). 원심은 해당 이야기들도 독창적 저작물로 보았으나 대법원은 2차적 저작물 창작성 법리오해라며 피고 위즈덤 패소 부분 중 손해배상청구 부분을 파기환송. -/
def «2010다66637-1» : Facts := { act := .derivative, original := some false }

/-- 2010다66637-2 (선고 20120223). 나머지 이야기들의 저작물성을 다투는 피고 위즈덤의 상고를 배척하고, 49개 이야기 중 대부분이 무단 번역이므로 번역 서적 전체에 대한 침해정지 등을 인정한 원심을 지지. -/
def «2010다66637-2» : Facts := { act := .derivative }

/-- 2010다79923-1 (선고 20130426). 출판계약 제6항과 검정신청 시 제출한 동의서, 교과용도서 규정상 수정명령 불응 시 검정취소·발행정지 가능성 등에 비추어 원고들은 장관 수정지시 이행 범위 내 변경에 동의했다고 보고, 수정지시가 당연무효가 아닌 이상 동일성유지권 침해가 아니라는 원심을 지지. (act_date는 수정권고일) -/
def «2010다79923-1» : Facts := { act := .moral, actDate := some 20081030, licensed := some true }

/-- 2012다55068-1 (선고 20140516). 현저한 유사성도 접근가능성도 인정되지 않아 의거관계가 없다는 원심을 지지. -/
def «2012다55068-1» : Facts := { access := some false }

/-- 2012다76829-1 (선고 20141211). 도안 자체를 일반 미술저작물로서 창작성 판단하면 충분하고 창작성이 인정된다는 원심을 지지. -/
def «2012다76829-1» : Facts := { criminal := false }

/-- 2012다76829-2 (선고 20141211). 원고의 업무상저작물이라고 본 원심 판단을 지지. -/
def «2012다76829-2» : Facts := { criminal := false }

/-- 2012다76829-3 (선고 20141211). 피고들 제품의 형상과 침해 표장이 원고 도안에 의거하여 작성되었다고 본 원심을 지지하고, 도안 사용금지 및 제품·카탈로그 등의 폐기, 인터넷 게재물 삭제 의무를 인정한 원심도 정당하다. -/
def «2012다76829-3» : Facts := { criminal := false }

/-- 99도863-1 (선고 20020125). 원심은 피해자의 편곡을 2차적 저작물로 보고 이를 복제·판매한 피고인에게 유죄를 선고한 1심을 유지했다. 대법원은 2차적 저작물에 관한 법리오해·채증법칙 위반이 없다며 상고를 기각했다. -/
def «99도863-1» : Facts := { criminal := true }

/-- 2002도965-1 (선고 20050127). 원심은 공소외 3을 피해 회사의 도면 작성 보조자로 보아 피해 회사의 저작권을 인정했으나, 대법원은 도면 작성 경위와 내용에 비추어 위 도면들은 공소외 3이 작성한 것이므로 피해 회사가 저작권자가 아니라고 보았다. 원심의 저작권 귀속 판단을 배척하고 파기환송했다. -/
def «2002도965-1» : Facts := { criminal := true, owner := some false, actDate := some 19990526 }

/-- 2002도965-2 (선고 20050127). 대법원은 위 도면들이 시방서 그림과 동일하거나 통상적 도시에 불과해 창작성이 없다고 보아, 저작물성을 인정한 원심을 배척하고 파기환송했다. -/
def «2002도965-2» : Facts := { criminal := true, original := some false, actDate := some 19990526 }

/-- 2002도965-3 (선고 20050127). 원심은 기능 구현 방식과 표현방법이 다양하고 합체의 원칙이 적용되지 않는다며 도면의 저작물성을 인정해 유죄로 판단했다. 대법원은 기술 구성 차이에 따른 표현 차이만으로 창작성을 인정할 수 없고 일반적 도면 작성방법에 따른 것이라며 원심을 파기환송했다. -/
def «2002도965-3» : Facts := { criminal := true, original := some false, actDate := some 19990526 }

/-- 2005도3130-1 (선고 20061208). 사진저작물성을 부정한 원심의 판단을 정당하다고 보아 검사의 이 부분 상고이유를 배척했다. -/
def «2005도3130-1» : Facts := { criminal := true, original := some false }

/-- 2005도3130-2 (선고 20061208). 원심은 손님들이 시설을 이용하는 장면을 충실히 촬영한 것일 뿐이라며 저작물성을 부정했다. 대법원은 촬영자의 개성과 창조성이 있다고 보아 사진저작물 창작성에 관한 법리오해·심리미진을 이유로 원심판결을 파기환송했다(포괄일죄 관계인 부분도 함께 파기). 창작성 외의 요건은 대법원이 따로 판단하지 않았다. -/
def «2005도3130-2» : Facts := { criminal := true }

/-- 2007도10735-2 (선고 20091029). 원심은 패치프로그램 장착과 컨트롤워드 추출·실시간 전송이 불법적 복제·전송·방송 등을 가능하게 하는 기술적 보호조치 무력화 행위라고 보아 유죄로 판단했고, 대법원은 이를 수긍했다. 정보통신망법 위반 부분 무죄에 대한 검사 상고도 기각되었다(저작권 쟁점 아님). -/
def «2007도10735-2» : Facts := { criminal := true, act := .other }

/-- 2008도9066-1 (선고 20100715). 피고인들은 재직 중 업무 일환으로 제한 없이 파일을 복제할 수 있었고 인수인계·자료정리 차원의 관행적 복제로 볼 여지도 있어 정당한 권원이 없었다고 단정할 수 없다. 이를 이유로 무죄로 본 원심을 수긍하고 검사 상고를 기각했다(영업비밀·업무상배임 부분은 저작권 쟁점 아님). -/
def «2008도9066-1» : Facts := { criminal := true, licensed := some true }

/-- 2010도9498-1 (선고 20110428). 원심은 DVD가 공소외 1 회사의 2차적저작물이고 협회가 적법한 고소권자라며 허락 없이 손님에게 공연한 피고인을 유죄로 판단했다. 대법원은 2차적저작물·공연권에 관한 법리오해가 없다며 상고를 기각했다. -/
def «2010도9498-1» : Facts := { criminal := true, act := .perform }

/-- 2010도9524-1 (선고 20120223). 피해자가 경찰청 인터넷 홈페이지에 조사를 촉구하는 민원을 접수한 것은 서면·구술로 한정된 형사소송법상 적법한 고소가 아니므로, 공소제기 절차가 무효라며 공소기각한 원심을 정당하다고 보았다. 무죄가 아닌 공소기각이다. -/
def «2010도9524-1» : Facts := { criminal := true, complaint := some false }

/-- 2011도3599-1 (선고 20130822). 원심은 피고인 1이 작성한 번역요약물이 원저작물과 실질적으로 유사하여 2차적저작물작성권을 침해했다고 보았다. 대법원은 요약물의 실질적 유사성 판단 기준을 제시하고 원심 판단에 법리오해가 없다며 상고를 기각했다. -/
def «2011도3599-1» : Facts := { criminal := true, act := .derivative }

/-- 2011도3599-2 (선고 20130822). 영문요약물 제공 회사와 법무법인으로부터 침해가 아니라는 취지의 의견을 받았다는 사유만으로는 고의가 없거나 침해가 아니라고 믿은 데 정당한 이유가 있다고 볼 수 없다며 원심의 유죄 판단을 유지했다. -/
def «2011도3599-2» : Facts := { criminal := true, act := .derivative }

/-- 2012도10786-1 (선고 20140826). 원심은 도안이 사진에 간접적·부수적으로 이용되어 창작적 표현형식을 직접 감득하기 곤란하다며 실질적 유사성을 부정했다. 대법원은 침해사진들에서 원저작물의 창작적 표현형식이 그대로 느껴진다며 원심을 파기환송했다(포괄일죄 관계로 전부 파기). -/
def «2012도10786-1» : Facts := { criminal := true }

/-- 2012도10786-2 (선고 20140826). 원심은 중개업의 긍정적 기능과 게시 단계의 경제적 이득이 거의 없음을 들어 제28조 인용에 해당한다고 보았다. 대법원은 정당한 범위 안에서 공정한 관행에 합치되게 인용한 것이 아니라며 원심을 파기환송했다. -/
def «2012도10786-2» : Facts := { criminal := true }

/-- 98다43366-1 (선고 20010508). 원심은 제품사진에 보호할 만한 창작적 노력 내지 개성이 없다며 이 부분 청구를 배척했고, 대법원은 이를 정당하다고 보았다. -/
def «98다43366-1» : Facts := { original := some false }

/-- 2004다18736-1 (선고 20040708). 원심은 '여자야'를 2차적 저작물로 인정하면서도 대상 가요와 실질적 유사성이 없다고 보았고, 대법원은 이를 정당하다고 보아 원고들의 상고를 기각했다. -/
def «2004다18736-1» : Facts := { similar := some false }

/-- 2006다21002-1 (선고 20061222). 원고는 신탁 후 저작자들과 피고 1 사이에 체결된 이용허락계약의 효력을 다툴 수 없다고 본 원심을 정당하다고 보았다. -/
def «2006다21002-1» : Facts := { licensed := some true }

/-- 2006다21002-2 (선고 20061222). 음반제작자가 기획·제작·비용을 부담했고 저작자들이 별다른 제한 없이 이용을 허락했으며 편집음반 수록을 예견할 수 있었던 점 등에 비추어 편집음반 제작·판매도 이용허락 범위에 포함된다는 원심을 수긍했다. 이용허락 범위와 무관하게 음반제작자의 복제·배포권으로 가능하다는 원심의 부가적 판단은 잘못이 있더라도 결과에 영향이 없다고 했다. -/
def «2006다21002-2» : Facts := { licensed := some true }

/-- 2006다21002-3 (선고 20061222). 생략된 부분은 저작자들의 창작 부분이 아니라 편곡 과정에서 프로듀서 등의 창작으로 형성된 부분이고, 수록곡이 모두 저작자들이 허락한 가수에 의해 실연되어 음악적 영감이 변질되었다고 보기 어려우므로 이용허락 범위 내라는 원심을 수긍했다. -/
def «2006다21002-3» : Facts := { licensed := some true }

/-- 2006다21002-4 (선고 20061222). 편집음반이 편집저작물인지는 별론으로 하고, 편집저작물 작성권을 신탁받지 않은 원고는 그 침해를 이유로 손해배상을 구할 수 없다고 했다. -/
def «2006다21002-4» : Facts := { owner := some false }

/-- 2005다35707-1 (선고 20071213). [파기환송: 의거관계 심리 필요 → 유보] 접근가능성과 실질적 유사성으로 의거가 사실상 추정될 여지는 있으나, 피신청인 1의 연구 경력, 서적의 전문성, 침해 주장 부분이 이미 널리 알려진 내용의 요약인 점, 방대한 참고문헌 등 독립 창작을 볼 여지가 있다. 원심이 의거관계를 심리하지 않고 실질적 유사성만으로 복제권 침해를 인정한 것은 법리오해·심리미진이라며 피신청인 1 패소 부분을 파기환송했다(의거관계 부정을 확정한 것은 아님).  -/
def «2005다35707-1» : Facts := { access := none }

/-- 2007다63409-1 (선고 20100211). 원심이 캐릭터의 독자적 저작물성을 부정한 것은 잘못이나, 신야구 캐릭터는 실황야구 캐릭터의 복제물도 2차적저작물도 아니어서 청구를 기각한 결론은 정당하다며 상고를 기각했다. -/
def «2007다63409-1» : Facts := { similar := some false }

/-- 2009다76256-1 (선고 20100311). [파기환송(채증법칙): 서버 직접 저장 여부 심리 필요 → 유보] 직접 침해가 되려면 피고가 원래 이미지나 상세보기 크기로 축소·변환한 이미지를 회원 할당 공간과 별도로 자신이 관리하는 서버에 저장했음을 원고가 입증해야 하는데 증거가 없다. 링크는 웹 위치 정보에 불과하여 썸네일 저장·링크 표시 사정만으로 저장을 단정할 수 없으므로, 직접 침해를 인정한 원심을 채증법칙 위반으로 파기환송했다(복제·전시·공중송신 모두 해당). -/
def «2009다76256-1» : Facts := { useAct := none }

/-- 2009다52304-1 (선고 20110609). 원고 FNS의 허락 없이 Bancs의 2차적 프로그램을 사용하여 ProBank·ProFrame 상당부분을 제작·판매해 개작권을 침해했다는 원심을 수긍하고 피고 상고를 기각했다. -/
def «2009다52304-1» : Facts := { act := .derivative }

/-- 2009다52304-3 (선고 20110609). 피고는 Bancs의 개작물을 이용해 작성했을 뿐 Bancs 자체를 복제하여 ProBank·ProFrame을 작성한 것이 아니므로 Bancs의 복제·배포나 그 우려가 없다며 청구를 기각한 원심을 수긍했다. -/
def «2009다52304-3» : Facts := { useAct := some false }

/-- 2009다52304-4 (선고 20110609). 배타적발행권 설정을 부정하고, 영업권 침해 및 제3자 채권침해의 위법성도 인정하지 않은 원심을 수긍하여 원고 큐로컴의 상고를 기각했다. -/
def «2009다52304-4» : Facts := { owner := some false }

/-- 2010다87474-1 (선고 20120510). 원고에게 침해금지청구의 당사자적격이 없다고 본 원심을 수긍했다(본안 판단이 아닌 소송요건 판단). -/
def «2010다87474-1» : Facts := { act := .perform, owner := some false }

/-- 2010다87474-2 (선고 20120510). 소송신탁 및 판매용 음반 해당성에 관한 피고의 상고이유를 모두 배척하고 원심을 유지했다. -/
def «2010다87474-2» : Facts := { act := .perform }

/-- 2012다104137-1 (선고 20130627). 피고들은 2008. 4. 1.까지만 반제품을 제공받아 발행할 수 있고 그 후 반제품을 직접 제작하여 제작·배포하면 출판권 침해라는 원심을 수긍했다(사전 허락·대금 지급이 있어도 마찬가지). -/
def «2012다104137-1» : Facts := { actDate := some 20080402 }

/-- 2014다14375-1 (선고 20140612). 원심은 이 사건 소설이 서적의 복제권·2차적저작물작성권 등을 침해하지 않았다고 보았고, 대법원은 이를 정당하다고 보아 상고를 기각했다. -/
def «2014다14375-1» : Facts := { act := .derivative, similar := some false }

/-- 2001도3115-1 (선고 20030228). 원심은 원작 그대로가 아니라 일부만, 저자를 달리하여 복제·배포했으므로 출판권 침해가 아니라고 무죄를 유지했다. 대법원은 '원작 그대로'는 개작·번역 없이 출판한다는 뜻일 뿐 전부 출판을 뜻하지 않으므로 상당한 양을 복제하면 출판권 침해이고, 저자 표시를 달리해도 마찬가지라며 파기환송했다(상당한 양 여부는 환송심 심리). 구법 제98조 제1호상 배포는 따로 처벌대상이 아니라고 덧붙였다. -/
def «2001도3115-1» : Facts := { criminal := true, actDate := some 19980115, similar := none }

/-- 2005도70-1 (선고 20050429). 국내 배포 목적 수입(침해 간주행위, 제97조의5 참조)을 유죄로 본 원심을 수긍했다. 캐릭터의 주지성·고객흡인력은 저작권 보호 여부에서 고려할 사항이 아니라며 상고이유를 배척했다. 다만 상상적 경합 관계인 부정경쟁방지법위반 부분 파기로 원심판결 전부가 파기환송되었다. -/
def «2005도70-1» : Facts := { criminal := true, act := .other, actDate := some 20021230 }

/-- 2007도4848-1 (선고 20070824). 도면은 기능적 저작물로서 작성자의 창조적 개성이 드러나지 않아 구 저작권법의 보호대상이 아니라는 원심의 무죄 판단을 정당하다고 보아 검사의 상고를 기각했다. 동일 기계장치 설계도가 작성자마다 다소 다르다는 사정만으로 창작성을 인정할 수 없다고 했다. -/
def «2007도4848-1» : Facts := { criminal := true, act := .transmit, original := some false }

/-- 2006도4334-1 (선고 20081009). 피고인이 저작권자가 누구인지 몰랐어도 저작권자가 있다는 사실은 알았고 업체 웹페이지에 저작권 면책 문구가 있었으므로 미필적 고의가 인정되며, 회원 자격으로 받은 것이어서 죄가 되지 않는다고 오인했어도 정당한 이유가 없다고 하여 원심의 유죄를 유지했다. -/
def «2006도4334-1» : Facts := { criminal := true, act := .transmit }

/-- 2006도4334-2 (선고 20081009). 구법이 공연·방송·전송을 구분하고 있으므로 포토앨범에 사진을 올린 전송행위는 비영리 공연·방송 면책 대상이 아니라는 원심 판단을 정당하다고 했다. -/
def «2006도4334-2» : Facts := { criminal := true, act := .transmit }

/-- 2007도7181-1 (선고 20091210). 피고인이 창작적 표현 형식에 기여한 바 없어 공동저작자가 아니라는 원심 판단과, 피고인이 공동저작자로 인정될 수 없음을 미필적으로 인식하여 범의가 있었다는 판단을 모두 정당하다고 보아 상고를 기각했다(무고죄 범의도 인정). 구체적 저작권법위반 행위 태양은 판결문에 명시되지 않았다. -/
def «2007도7181-1» : Facts := { criminal := true, act := .other }

/-- 2010도4468-1 (선고 20100909). 전시권 보호대상은 미술·건축·사진저작물에 한정되므로 어문저작물인 번역본은 전시의 방법으로 저작재산권이 침해되지 않는다. 이를 유죄로 본 원심을 직권으로 파기환송했다. -/
def «2010도4468-1» : Facts := { criminal := true, act := .display, useAct := some false }

/-- 2010도4468-2 (선고 20100909). 피고인은 번역본 자체가 아니라 표지 사진과 저자·역자 등 표시 및 간략한 소개문만 게시했으므로, 소개문에 단독 번역으로 표시했더라도 저작자 아닌 자를 저작자로 표시하여 저작물을 공표한 행위가 아니라며 원심의 유죄 판단을 배척했다. -/
def «2010도4468-2» : Facts := { criminal := true, act := .moral, useAct := some false }

/-- 2010도7234-1 (선고 20110513). 원심의 저작재산권 침해 판단을 수긍했다. 다만 부정경쟁방지법위반 부분 파기로 경합범 관계상 원심판결 전부가 파기환송되었다. -/
def «2010도7234-1» : Facts := { criminal := true, act := .perform, actDate := some 20070202 }

/-- 2011도1957-1 (선고 20130823). 운영자들이 사이트 운영방식과 이용실태를 인식하면서 업로드·다운로드·분류·검색 서비스를 제공하고 수익을 얻어 이용자들의 침해행위를 용이하게 했다며 방조죄를 인정한 원심을 수긍했다(컴퓨터프로그램보호법위반 방조도 유죄). -/
def «2011도1957-1» : Facts := { criminal := true }

/-- 2011도1957-2 (선고 20130823). 기술적 보호조치 사실만으로는 침해 방지·중단에 필요한 노력을 다했다고 볼 수 없어 제102조에 따른 책임 감면이 안 된다는 원심 판단을 정당하다고 했다. -/
def «2011도1957-2» : Facts := { criminal := true }

/-- 2012도16066-1 (선고 20141211). [공동저작자의 이용은 저작재산권 침해 아님: licensed] 피고인과 고소인을 공동저작자로 본 원심을 수긍하고, 공동저작자가 다른 공동저작자 합의 없이 공동저작물을 이용해도 제48조 제1항의 행사방법 위반에 그칠 뿐 저작재산권 침해죄가 되지 않는다는 원심의 무죄 판단을 유지했다. 고의 관련 상고이유는 결론에 영향이 없다고 했다. -/
def «2012도16066-1» : Facts := { criminal := true, act := .other, licensed := some true }

/-- 2001다60682-1 (선고 20020924). 음반제작자에 대한 음악저작물 이용허락은 원반 제작 및 보통 음반 복제·판매 범위에 한정되므로, 편집앨범 제작자는 음반제작자의 허락 외에 저작권자의 허락도 받아야 한다. 이를 받지 않은 피고의 복제·배포가 원고 저작권 침해라는 원심을 유지했다. -/
def «2001다60682-1» : Facts := { criminal := false }

/-- 2004마639-1 (선고 20051004). 뮤지컬을 결합저작물로 보고, 창작적 기여가 없는 제작자나 실연자에 불과한 연출자는 저작권·저작인접권을 주장하여 공연금지를 구할 수 없다는 원심을 수긍해 재항고를 기각했다. -/
def «2004마639-1» : Facts := { act := .perform, owner := some false }

/-- 2005다11626-1 (선고 20070125). 서비스 제공자가 이용자들의 저작인접권 침해를 미필적으로 인식하거나 충분히 예견할 수 있었음에도 프로그램을 배포하고 서버를 운영하며 접속정보를 제공해 침해를 용이하게 했으므로 방조책임이 있다는 원심을 유지했다. 대상은 저작물이 아닌 음반(저작인접물)이다. -/
def «2005다11626-1» : Facts := { criminal := false }

/-- 2006다55593-1 (선고 20080424). 계약 동기·대가 구조·이용기간 무제한·CD 대중화·새 시장 창출 아님 등을 종합하면 제품 구성으로 사용하는 한 매체 제한 없이 이용을 허락한 것으로 보아 침해를 부정했다. 원심이 이용권원 부존재의 입증책임을 원고에게 지운 듯한 설시는 부적절하나 청구기각 결론은 정당하다고 했다. -/
def «2006다55593-1» : Facts := { licensed := some true }

/-- 2009다80637-1 (선고 20100311). [링크] 링크는 웹 위치 정보나 경로를 나타낸 것에 불과하여 유형물 고정(복제)이나 송신·이용제공(전송)에 해당하지 않으므로 직접 침해가 아니라는 원심을 수긍했다. 개정법상 복제·공중송신(전송)도 같다고 했다. -/
def «2009다80637-1» : Facts := { act := .transmit, useAct := some false, link := true }

/-- 2009다80637-2 (선고 20100311). 제12조 제2항의 '저작물 이용'은 복제·전송 등 저작자의 권리로 보호되는 방식의 이용을 뜻하는데, 피고 회사는 그런 방식으로 이용하지 않았으므로 성명표시권 침해가 아니다. 원심과 이유는 다르나 결론은 정당하다고 했다. -/
def «2009다80637-2» : Facts := { act := .moral, useAct := some false, link := true }

/-- 2009다80637-3 (선고 20100311). [방조: 삭제·차단 의무 없음] 저작권 표시 없는 이미지의 침해 여부를 쉽게 알 수 없었고 자동 필터링 기술도 없었으며 게시 사실을 구체적으로 인식했거나 외관상 명백히 인식할 수 있었던 사정도 없어 삭제·차단 의무가 없으므로 방조책임이 없다는 원심을 수긍했다. 사용자책임도 부정했다. -/
def «2009다80637-3» : Facts := { intent := some false, accessoryDuty := some false }

/-- 2010다57497-1 (선고 20120112). 이미 서비스를 구입한 이용자들도 범위는 한정되나 '특정 다수인'으로서 저작권법 제2조 제32호의 '공중'에 해당하므로 계속 이용하게 한 행위는 별도의 전송권(공중송신권) 침해다. 공중이 아니라고 본 원심을 파기환송했다. -/
def «2010다57497-1» : Facts := { act := .transmit }

/-- 2010다57497-2 (선고 20120112). 서버에 저장된 파일의 다운로드 서비스 제공은 유형물에 고정하는 것 등에 해당하지 않아 복제권 침해가 아니라는 원심을 유지했다. -/
def «2010다57497-2» : Facts := { useAct := some false }

/-- 2010다57497-3 (선고 20120112). 다른 서비스에서 작곡자를 원고로 표시해 전체적으로 원고가 작곡자로 인식되는 등의 특별한 사정이 없는 한 가사보기 서비스의 작곡자 오표시도 성명표시권 침해다. 원고가 가사 저작권자가 아니라는 이유로 가사보기 부분 침해를 부정한 원심을 파기했다. -/
def «2010다57497-3» : Facts := { act := .moral }

/-- 2010다57497-5 (선고 20120112). [링크] 단순 음원검색 서비스 제공이나, 이용자들이 블로그에 건 링크의 대상 사이트 운영자 지위에 있을 뿐인 경우는 별도의 저작재산권(복제권·전송권) 침해가 아니라는 원심을 수긍했다. -/
def «2010다57497-5» : Facts := { act := .transmit, useAct := some false }

/-- 2010다57497-6 (선고 20120112). [동일성 해할 변경 없음] 미디 반주곡이 원곡의 동일성을 해할 정도로 내용·형식이 변경되었다고 볼 증거가 부족하다는 원심을 수긍했다. -/
def «2010다57497-6» : Facts := { act := .moral, useAct := some false }

/-- 2010다70520-1 (선고 20120830). 원심은 원고 서적이 전체적으로 창작성이 있고 일부 내용이 유사하다는 이유로 복제권 침해를 인정했다. 대법원은 다투어진 부분별로 창작성, 의거, 실질적 유사성, 양적·질적 비중을 살펴야 하는데 이를 하지 않은 심리미진이 있다며 본소 피고 패소 부분을 파기환송했다(비침해 방향). -/
def «2010다70520-1» : Facts := { original := none, similar := none }

/-- 2010다70520-2 (선고 20120830). 학술적 내용을 이용했더라도 창작성이 드러난 구체적 표현까지 베끼지 않았으므로 복제권 침해가 아니라는 원심을 유지하고 반소 상고를 기각했다. -/
def «2010다70520-2» : Facts := { similar := some false }

/-- 2012다73493-1 (선고 20140129). 의거관계와 실질적 유사성을 인정하여 피고 공예품이 원고 복제권을 침해한다고 본 원심을 수긍해 상고를 기각했다. 피고의 명예훼손 반소 주장 배척도 정당하다고 했다(act_date는 피고가 원고 공예품을 처음 본 2007년 초경을 기준으로 한 추정). -/
def «2012다73493-1» : Facts := { actDate := some 20070101 }

/-- 2013다8984-1 (선고 20140724). 원심은 접근가능성과 우연으로 설명하기 어려운 유사성을 들어 의거관계를 인정하고 저작권 침해 및 민법상 불법행위를 인정했다. 대법원은 접근가능성이 인정되지 않고 독립 작성 가능성을 배제할 정도의 현저한 유사성도 없어 의거관계가 없다며 파기환송했다. -/
def «2013다8984-1» : Facts := { act := .derivative, actDate := some 20090525, access := some false }

theorem «2000도79-1_ok» : calibrated «2000도79-1» = noInfringe := by decide
theorem «2002도446-1_ok» : calibrated «2002도446-1» = infringe := by decide
theorem «2002도446-2_ok» : calibrated «2002도446-2» = infringe := by decide
theorem «2005도7793-1_ok» : calibrated «2005도7793-1» = noInfringe := by decide
theorem «2005도872-1_ok» : calibrated «2005도872-1» = infringe := by decide
theorem «2005도872-2_ok» : calibrated «2005도872-2» = noInfringe := by decide
theorem «2005도872-3_ok» : calibrated «2005도872-3» = noInfringe := by decide
theorem «2005도872-4_ok» : calibrated «2005도872-4» = infringe := by decide
theorem «2008도29-1_ok» : calibrated «2008도29-1» = noInfringe := by decide
theorem «2009도291-1_ok» : calibrated «2009도291-1» = noInfringe := by decide
theorem «2009도291-2_ok» : calibrated «2009도291-2» = noInfringe := by decide
theorem «2009도291-3_ok» : calibrated «2009도291-3» = noInfringe := by decide
theorem «2010도14475-1_ok» : calibrated «2010도14475-1» = infringe := by decide
theorem «2010도14475-2_ok» : calibrated «2010도14475-2» = infringe := by decide
theorem «2011도5835-1_ok» : calibrated «2011도5835-1» = infringe := by decide
theorem «2011도5835-2_ok» : calibrated «2011도5835-2» = infringe := by decide
theorem «2011도5835-3_ok» : calibrated «2011도5835-3» = infringe := by decide
theorem «2011도5835-4_ok» : calibrated «2011도5835-4» = infringe := by decide
theorem «2012도12828-1_ok» : calibrated «2012도12828-1» = infringe := by decide
theorem «99마7466-1_ok» : calibrated «99마7466-1» = noInfringe := by decide
theorem «99마7466-2_ok» : calibrated «99마7466-2» = noInfringe := by decide
theorem «2002다66946-1_ok» : calibrated «2002다66946-1» = infringe := by decide
theorem «2005다74894-1_ok» : calibrated «2005다74894-1» = noInfringe := by decide
theorem «2005다74894-2_ok» : calibrated «2005다74894-2» = undetermined := by decide
theorem «2005다74894-3_ok» : calibrated «2005다74894-3» = infringe := by decide
theorem «2007다354-1_ok» : calibrated «2007다354-1» = noInfringe := by decide
theorem «2007다354-2_ok» : calibrated «2007다354-2» = infringe := by decide
theorem «2009다4343-1_ok» : calibrated «2009다4343-1» = noInfringe := by decide
theorem «2009다4343-2_ok» : calibrated «2009다4343-2» = undetermined := by decide
theorem «2009다4343-3_ok» : calibrated «2009다4343-3» = noInfringe := by decide
theorem «2009다4343-4_ok» : calibrated «2009다4343-4» = noInfringe := by decide
theorem «2009다16742-1_ok» : calibrated «2009다16742-1» = noInfringe := by decide
theorem «2010다50250-1_ok» : calibrated «2010다50250-1» = infringe := by decide
theorem «2010다50250-2_ok» : calibrated «2010다50250-2» = infringe := by decide
theorem «2012다41410-1_ok» : calibrated «2012다41410-1» = noInfringe := by decide
theorem «2012다28745-2_ok» : calibrated «2012다28745-2» = noInfringe := by decide
theorem «2014다37491-1_ok» : calibrated «2014다37491-1» = undetermined := by decide
theorem «2001도4100-1_ok» : calibrated «2001도4100-1» = infringe := by decide
theorem «2001도4100-2_ok» : calibrated «2001도4100-2» = infringe := by decide
theorem «2003도7572-1_ok» : calibrated «2003도7572-1» = undetermined := by decide
theorem «2005도7673-2_ok» : calibrated «2005도7673-2» = infringe := by decide
theorem «2006도4126-1_ok» : calibrated «2006도4126-1» = noInfringe := by decide
theorem «2008도11985-1_ok» : calibrated «2008도11985-1» = infringe := by decide
theorem «2009도6968-1_ok» : calibrated «2009도6968-1» = infringe := by decide
theorem «2009도6256-2_ok» : calibrated «2009도6256-2» = noInfringe := by decide
theorem «2010도8467-1_ok» : calibrated «2010도8467-1» = infringe := by decide
theorem «2010도8467-2_fail» : calibrated «2010도8467-2» ≠ undetermined := by decide
theorem «2010도8467-3_ok» : calibrated «2010도8467-3» = infringe := by decide
theorem «2010도8467-4_ok» : calibrated «2010도8467-4» = undetermined := by decide
theorem «2012도10777-1_ok» : calibrated «2012도10777-1» = infringe := by decide
theorem «2012도10777-2_ok» : calibrated «2012도10777-2» = infringe := by decide
theorem «99다10813-1_ok» : calibrated «99다10813-1» = noInfringe := by decide
theorem «2001다50586-1_ok» : calibrated «2001다50586-1» = noInfringe := by decide
theorem «2004다10756-1_ok» : calibrated «2004다10756-1» = infringe := by decide
theorem «2004다10756-2_ok» : calibrated «2004다10756-2» = infringe := by decide
theorem «2005다44138-1_ok» : calibrated «2005다44138-1» = noInfringe := by decide
theorem «2008다77405-1_ok» : calibrated «2008다77405-1» = noInfringe := by decide
theorem «2009다5643-1_ok» : calibrated «2009다5643-1» = noInfringe := by decide
theorem «2009다5643-2_ok» : calibrated «2009다5643-2» = noInfringe := by decide
theorem «2009다5643-3_ok» : calibrated «2009다5643-3» = noInfringe := by decide
theorem «2008다44542-1_ok» : calibrated «2008다44542-1» = noInfringe := by decide
theorem «2008다44542-2_ok» : calibrated «2008다44542-2» = noInfringe := by decide
theorem «2010다66637-1_ok» : calibrated «2010다66637-1» = noInfringe := by decide
theorem «2010다66637-2_ok» : calibrated «2010다66637-2» = infringe := by decide
theorem «2010다79923-1_ok» : calibrated «2010다79923-1» = noInfringe := by decide
theorem «2012다55068-1_ok» : calibrated «2012다55068-1» = noInfringe := by decide
theorem «2012다76829-1_ok» : calibrated «2012다76829-1» = infringe := by decide
theorem «2012다76829-2_ok» : calibrated «2012다76829-2» = infringe := by decide
theorem «2012다76829-3_ok» : calibrated «2012다76829-3» = infringe := by decide
theorem «99도863-1_ok» : calibrated «99도863-1» = infringe := by decide
theorem «2002도965-1_ok» : calibrated «2002도965-1» = noInfringe := by decide
theorem «2002도965-2_ok» : calibrated «2002도965-2» = noInfringe := by decide
theorem «2002도965-3_ok» : calibrated «2002도965-3» = noInfringe := by decide
theorem «2005도3130-1_ok» : calibrated «2005도3130-1» = noInfringe := by decide
theorem «2005도3130-2_ok» : calibrated «2005도3130-2» = infringe := by decide
theorem «2007도10735-2_ok» : calibrated «2007도10735-2» = infringe := by decide
theorem «2008도9066-1_ok» : calibrated «2008도9066-1» = noInfringe := by decide
theorem «2010도9498-1_ok» : calibrated «2010도9498-1» = infringe := by decide
theorem «2010도9524-1_ok» : calibrated «2010도9524-1» = noInfringe := by decide
theorem «2011도3599-1_ok» : calibrated «2011도3599-1» = infringe := by decide
theorem «2011도3599-2_ok» : calibrated «2011도3599-2» = infringe := by decide
theorem «2012도10786-1_ok» : calibrated «2012도10786-1» = infringe := by decide
theorem «2012도10786-2_ok» : calibrated «2012도10786-2» = infringe := by decide
theorem «98다43366-1_ok» : calibrated «98다43366-1» = noInfringe := by decide
theorem «2004다18736-1_ok» : calibrated «2004다18736-1» = noInfringe := by decide
theorem «2006다21002-1_ok» : calibrated «2006다21002-1» = noInfringe := by decide
theorem «2006다21002-2_ok» : calibrated «2006다21002-2» = noInfringe := by decide
theorem «2006다21002-3_ok» : calibrated «2006다21002-3» = noInfringe := by decide
theorem «2006다21002-4_ok» : calibrated «2006다21002-4» = noInfringe := by decide
theorem «2005다35707-1_ok» : calibrated «2005다35707-1» = undetermined := by decide
theorem «2007다63409-1_ok» : calibrated «2007다63409-1» = noInfringe := by decide
theorem «2009다76256-1_ok» : calibrated «2009다76256-1» = undetermined := by decide
theorem «2009다52304-1_ok» : calibrated «2009다52304-1» = infringe := by decide
theorem «2009다52304-3_ok» : calibrated «2009다52304-3» = noInfringe := by decide
theorem «2009다52304-4_ok» : calibrated «2009다52304-4» = noInfringe := by decide
theorem «2010다87474-1_ok» : calibrated «2010다87474-1» = noInfringe := by decide
theorem «2010다87474-2_ok» : calibrated «2010다87474-2» = infringe := by decide
theorem «2012다104137-1_ok» : calibrated «2012다104137-1» = infringe := by decide
theorem «2014다14375-1_ok» : calibrated «2014다14375-1» = noInfringe := by decide
theorem «2001도3115-1_ok» : calibrated «2001도3115-1» = undetermined := by decide
theorem «2005도70-1_ok» : calibrated «2005도70-1» = infringe := by decide
theorem «2007도4848-1_ok» : calibrated «2007도4848-1» = noInfringe := by decide
theorem «2006도4334-1_ok» : calibrated «2006도4334-1» = infringe := by decide
theorem «2006도4334-2_ok» : calibrated «2006도4334-2» = infringe := by decide
theorem «2007도7181-1_ok» : calibrated «2007도7181-1» = infringe := by decide
theorem «2010도4468-1_ok» : calibrated «2010도4468-1» = noInfringe := by decide
theorem «2010도4468-2_ok» : calibrated «2010도4468-2» = noInfringe := by decide
theorem «2010도7234-1_ok» : calibrated «2010도7234-1» = infringe := by decide
theorem «2011도1957-1_ok» : calibrated «2011도1957-1» = infringe := by decide
theorem «2011도1957-2_ok» : calibrated «2011도1957-2» = infringe := by decide
theorem «2012도16066-1_ok» : calibrated «2012도16066-1» = noInfringe := by decide
theorem «2001다60682-1_ok» : calibrated «2001다60682-1» = infringe := by decide
theorem «2004마639-1_ok» : calibrated «2004마639-1» = noInfringe := by decide
theorem «2005다11626-1_ok» : calibrated «2005다11626-1» = infringe := by decide
theorem «2006다55593-1_ok» : calibrated «2006다55593-1» = noInfringe := by decide
theorem «2009다80637-1_ok» : calibrated «2009다80637-1» = noInfringe := by decide
theorem «2009다80637-2_ok» : calibrated «2009다80637-2» = noInfringe := by decide
theorem «2009다80637-3_ok» : calibrated «2009다80637-3» = noInfringe := by decide
theorem «2010다57497-1_ok» : calibrated «2010다57497-1» = infringe := by decide
theorem «2010다57497-2_ok» : calibrated «2010다57497-2» = noInfringe := by decide
theorem «2010다57497-3_ok» : calibrated «2010다57497-3» = infringe := by decide
theorem «2010다57497-5_ok» : calibrated «2010다57497-5» = noInfringe := by decide
theorem «2010다57497-6_ok» : calibrated «2010다57497-6» = noInfringe := by decide
theorem «2010다70520-1_ok» : calibrated «2010다70520-1» = undetermined := by decide
theorem «2010다70520-2_ok» : calibrated «2010다70520-2» = noInfringe := by decide
theorem «2012다73493-1_ok» : calibrated «2012다73493-1» = infringe := by decide
theorem «2013다8984-1_ok» : calibrated «2013다8984-1» = noInfringe := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «2000도79-1_literal» : literal «2000도79-1» = noInfringe := by decide
theorem «2002도446-1_literal» : literal «2002도446-1» = infringe := by decide
theorem «2002도446-2_literal» : literal «2002도446-2» = infringe := by decide
theorem «2005도7793-1_literal» : literal «2005도7793-1» = noInfringe := by decide
theorem «2005도872-1_literal» : literal «2005도872-1» = infringe := by decide
theorem «2005도872-2_literal» : literal «2005도872-2» = noInfringe := by decide
theorem «2005도872-3_literal» : literal «2005도872-3» = noInfringe := by decide
theorem «2005도872-4_literal» : literal «2005도872-4» = infringe := by decide
theorem «2008도29-1_literal» : literal «2008도29-1» = noInfringe := by decide
theorem «2009도291-1_literal» : literal «2009도291-1» = noInfringe := by decide
theorem «2009도291-2_literal» : literal «2009도291-2» = noInfringe := by decide
theorem «2009도291-3_literal» : literal «2009도291-3» = noInfringe := by decide
theorem «2010도14475-1_literal» : literal «2010도14475-1» = infringe := by decide
theorem «2010도14475-2_literal» : literal «2010도14475-2» = infringe := by decide
theorem «2011도5835-1_literal» : literal «2011도5835-1» = infringe := by decide
theorem «2011도5835-2_literal» : literal «2011도5835-2» = infringe := by decide
theorem «2011도5835-3_literal» : literal «2011도5835-3» = infringe := by decide
theorem «2011도5835-4_literal» : literal «2011도5835-4» = infringe := by decide
theorem «2012도12828-1_literal» : literal «2012도12828-1» = infringe := by decide
theorem «99마7466-1_literal» : literal «99마7466-1» = noInfringe := by decide
theorem «99마7466-2_literal» : literal «99마7466-2» = noInfringe := by decide
theorem «2002다66946-1_literal» : literal «2002다66946-1» = infringe := by decide
theorem «2005다74894-1_literal» : literal «2005다74894-1» = noInfringe := by decide
theorem «2005다74894-2_literal» : literal «2005다74894-2» = undetermined := by decide
theorem «2005다74894-3_literal» : literal «2005다74894-3» = infringe := by decide
theorem «2007다354-1_literal» : literal «2007다354-1» = noInfringe := by decide
theorem «2007다354-2_literal» : literal «2007다354-2» = infringe := by decide
theorem «2009다4343-1_literal_fails» : literal «2009다4343-1» ≠ noInfringe := by decide
theorem «2009다4343-2_literal» : literal «2009다4343-2» = undetermined := by decide
theorem «2009다4343-3_literal» : literal «2009다4343-3» = noInfringe := by decide
theorem «2009다4343-4_literal» : literal «2009다4343-4» = noInfringe := by decide
theorem «2009다16742-1_literal» : literal «2009다16742-1» = noInfringe := by decide
theorem «2010다50250-1_literal» : literal «2010다50250-1» = infringe := by decide
theorem «2010다50250-2_literal» : literal «2010다50250-2» = infringe := by decide
theorem «2012다41410-1_literal» : literal «2012다41410-1» = noInfringe := by decide
theorem «2012다28745-2_literal» : literal «2012다28745-2» = noInfringe := by decide
theorem «2014다37491-1_literal» : literal «2014다37491-1» = undetermined := by decide
theorem «2001도4100-1_literal» : literal «2001도4100-1» = infringe := by decide
theorem «2001도4100-2_literal» : literal «2001도4100-2» = infringe := by decide
theorem «2003도7572-1_literal» : literal «2003도7572-1» = undetermined := by decide
theorem «2005도7673-2_literal» : literal «2005도7673-2» = infringe := by decide
theorem «2006도4126-1_literal» : literal «2006도4126-1» = noInfringe := by decide
theorem «2008도11985-1_literal» : literal «2008도11985-1» = infringe := by decide
theorem «2009도6968-1_literal» : literal «2009도6968-1» = infringe := by decide
theorem «2009도6256-2_literal» : literal «2009도6256-2» = noInfringe := by decide
theorem «2010도8467-1_literal» : literal «2010도8467-1» = infringe := by decide
theorem «2010도8467-2_literal_fails» : literal «2010도8467-2» ≠ undetermined := by decide
theorem «2010도8467-3_literal» : literal «2010도8467-3» = infringe := by decide
theorem «2010도8467-4_literal» : literal «2010도8467-4» = undetermined := by decide
theorem «2012도10777-1_literal» : literal «2012도10777-1» = infringe := by decide
theorem «2012도10777-2_literal» : literal «2012도10777-2» = infringe := by decide
theorem «99다10813-1_literal» : literal «99다10813-1» = noInfringe := by decide
theorem «2001다50586-1_literal» : literal «2001다50586-1» = noInfringe := by decide
theorem «2004다10756-1_literal» : literal «2004다10756-1» = infringe := by decide
theorem «2004다10756-2_literal» : literal «2004다10756-2» = infringe := by decide
theorem «2005다44138-1_literal» : literal «2005다44138-1» = noInfringe := by decide
theorem «2008다77405-1_literal_fails» : literal «2008다77405-1» ≠ noInfringe := by decide
theorem «2009다5643-1_literal_fails» : literal «2009다5643-1» ≠ noInfringe := by decide
theorem «2009다5643-2_literal» : literal «2009다5643-2» = noInfringe := by decide
theorem «2009다5643-3_literal» : literal «2009다5643-3» = noInfringe := by decide
theorem «2008다44542-1_literal» : literal «2008다44542-1» = noInfringe := by decide
theorem «2008다44542-2_literal» : literal «2008다44542-2» = noInfringe := by decide
theorem «2010다66637-1_literal» : literal «2010다66637-1» = noInfringe := by decide
theorem «2010다66637-2_literal» : literal «2010다66637-2» = infringe := by decide
theorem «2010다79923-1_literal» : literal «2010다79923-1» = noInfringe := by decide
theorem «2012다55068-1_literal» : literal «2012다55068-1» = noInfringe := by decide
theorem «2012다76829-1_literal» : literal «2012다76829-1» = infringe := by decide
theorem «2012다76829-2_literal» : literal «2012다76829-2» = infringe := by decide
theorem «2012다76829-3_literal» : literal «2012다76829-3» = infringe := by decide
theorem «99도863-1_literal» : literal «99도863-1» = infringe := by decide
theorem «2002도965-1_literal» : literal «2002도965-1» = noInfringe := by decide
theorem «2002도965-2_literal» : literal «2002도965-2» = noInfringe := by decide
theorem «2002도965-3_literal» : literal «2002도965-3» = noInfringe := by decide
theorem «2005도3130-1_literal» : literal «2005도3130-1» = noInfringe := by decide
theorem «2005도3130-2_literal» : literal «2005도3130-2» = infringe := by decide
theorem «2007도10735-2_literal» : literal «2007도10735-2» = infringe := by decide
theorem «2008도9066-1_literal» : literal «2008도9066-1» = noInfringe := by decide
theorem «2010도9498-1_literal» : literal «2010도9498-1» = infringe := by decide
theorem «2010도9524-1_literal» : literal «2010도9524-1» = noInfringe := by decide
theorem «2011도3599-1_literal» : literal «2011도3599-1» = infringe := by decide
theorem «2011도3599-2_literal» : literal «2011도3599-2» = infringe := by decide
theorem «2012도10786-1_literal» : literal «2012도10786-1» = infringe := by decide
theorem «2012도10786-2_literal» : literal «2012도10786-2» = infringe := by decide
theorem «98다43366-1_literal» : literal «98다43366-1» = noInfringe := by decide
theorem «2004다18736-1_literal» : literal «2004다18736-1» = noInfringe := by decide
theorem «2006다21002-1_literal» : literal «2006다21002-1» = noInfringe := by decide
theorem «2006다21002-2_literal» : literal «2006다21002-2» = noInfringe := by decide
theorem «2006다21002-3_literal» : literal «2006다21002-3» = noInfringe := by decide
theorem «2006다21002-4_literal» : literal «2006다21002-4» = noInfringe := by decide
theorem «2005다35707-1_literal» : literal «2005다35707-1» = undetermined := by decide
theorem «2007다63409-1_literal» : literal «2007다63409-1» = noInfringe := by decide
theorem «2009다76256-1_literal» : literal «2009다76256-1» = undetermined := by decide
theorem «2009다52304-1_literal» : literal «2009다52304-1» = infringe := by decide
theorem «2009다52304-3_literal» : literal «2009다52304-3» = noInfringe := by decide
theorem «2009다52304-4_literal» : literal «2009다52304-4» = noInfringe := by decide
theorem «2010다87474-1_literal» : literal «2010다87474-1» = noInfringe := by decide
theorem «2010다87474-2_literal» : literal «2010다87474-2» = infringe := by decide
theorem «2012다104137-1_literal» : literal «2012다104137-1» = infringe := by decide
theorem «2014다14375-1_literal» : literal «2014다14375-1» = noInfringe := by decide
theorem «2001도3115-1_literal» : literal «2001도3115-1» = undetermined := by decide
theorem «2005도70-1_literal» : literal «2005도70-1» = infringe := by decide
theorem «2007도4848-1_literal» : literal «2007도4848-1» = noInfringe := by decide
theorem «2006도4334-1_literal» : literal «2006도4334-1» = infringe := by decide
theorem «2006도4334-2_literal» : literal «2006도4334-2» = infringe := by decide
theorem «2007도7181-1_literal» : literal «2007도7181-1» = infringe := by decide
theorem «2010도4468-1_literal» : literal «2010도4468-1» = noInfringe := by decide
theorem «2010도4468-2_literal» : literal «2010도4468-2» = noInfringe := by decide
theorem «2010도7234-1_literal» : literal «2010도7234-1» = infringe := by decide
theorem «2011도1957-1_literal» : literal «2011도1957-1» = infringe := by decide
theorem «2011도1957-2_literal» : literal «2011도1957-2» = infringe := by decide
theorem «2012도16066-1_literal» : literal «2012도16066-1» = noInfringe := by decide
theorem «2001다60682-1_literal» : literal «2001다60682-1» = infringe := by decide
theorem «2004마639-1_literal» : literal «2004마639-1» = noInfringe := by decide
theorem «2005다11626-1_literal» : literal «2005다11626-1» = infringe := by decide
theorem «2006다55593-1_literal» : literal «2006다55593-1» = noInfringe := by decide
theorem «2009다80637-1_literal_fails» : literal «2009다80637-1» ≠ noInfringe := by decide
theorem «2009다80637-2_literal_fails» : literal «2009다80637-2» ≠ noInfringe := by decide
theorem «2009다80637-3_literal» : literal «2009다80637-3» = noInfringe := by decide
theorem «2010다57497-1_literal» : literal «2010다57497-1» = infringe := by decide
theorem «2010다57497-2_literal» : literal «2010다57497-2» = noInfringe := by decide
theorem «2010다57497-3_literal» : literal «2010다57497-3» = infringe := by decide
theorem «2010다57497-5_literal» : literal «2010다57497-5» = noInfringe := by decide
theorem «2010다57497-6_literal» : literal «2010다57497-6» = noInfringe := by decide
theorem «2010다70520-1_literal» : literal «2010다70520-1» = undetermined := by decide
theorem «2010다70520-2_literal» : literal «2010다70520-2» = noInfringe := by decide
theorem «2012다73493-1_literal» : literal «2012다73493-1» = infringe := by decide
theorem «2013다8984-1_literal» : literal «2013다8984-1» = noInfringe := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("2000도79-1", «2000도79-1», noInfringe),
  ("2002도446-1", «2002도446-1», infringe),
  ("2002도446-2", «2002도446-2», infringe),
  ("2005도7793-1", «2005도7793-1», noInfringe),
  ("2005도872-1", «2005도872-1», infringe),
  ("2005도872-2", «2005도872-2», noInfringe),
  ("2005도872-3", «2005도872-3», noInfringe),
  ("2005도872-4", «2005도872-4», infringe),
  ("2008도29-1", «2008도29-1», noInfringe),
  ("2009도291-1", «2009도291-1», noInfringe),
  ("2009도291-2", «2009도291-2», noInfringe),
  ("2009도291-3", «2009도291-3», noInfringe),
  ("2010도14475-1", «2010도14475-1», infringe),
  ("2010도14475-2", «2010도14475-2», infringe),
  ("2011도5835-1", «2011도5835-1», infringe),
  ("2011도5835-2", «2011도5835-2», infringe),
  ("2011도5835-3", «2011도5835-3», infringe),
  ("2011도5835-4", «2011도5835-4», infringe),
  ("2012도12828-1", «2012도12828-1», infringe),
  ("99마7466-1", «99마7466-1», noInfringe),
  ("99마7466-2", «99마7466-2», noInfringe),
  ("2002다66946-1", «2002다66946-1», infringe),
  ("2005다74894-1", «2005다74894-1», noInfringe),
  ("2005다74894-2", «2005다74894-2», undetermined),
  ("2005다74894-3", «2005다74894-3», infringe),
  ("2007다354-1", «2007다354-1», noInfringe),
  ("2007다354-2", «2007다354-2», infringe),
  ("2009다4343-1", «2009다4343-1», noInfringe),
  ("2009다4343-2", «2009다4343-2», undetermined),
  ("2009다4343-3", «2009다4343-3», noInfringe),
  ("2009다4343-4", «2009다4343-4», noInfringe),
  ("2009다16742-1", «2009다16742-1», noInfringe),
  ("2010다50250-1", «2010다50250-1», infringe),
  ("2010다50250-2", «2010다50250-2», infringe),
  ("2012다41410-1", «2012다41410-1», noInfringe),
  ("2012다28745-2", «2012다28745-2», noInfringe),
  ("2014다37491-1", «2014다37491-1», undetermined),
  ("2001도4100-1", «2001도4100-1», infringe),
  ("2001도4100-2", «2001도4100-2», infringe),
  ("2003도7572-1", «2003도7572-1», undetermined),
  ("2005도7673-2", «2005도7673-2», infringe),
  ("2006도4126-1", «2006도4126-1», noInfringe),
  ("2008도11985-1", «2008도11985-1», infringe),
  ("2009도6968-1", «2009도6968-1», infringe),
  ("2009도6256-2", «2009도6256-2», noInfringe),
  ("2010도8467-1", «2010도8467-1», infringe),
  ("2010도8467-2", «2010도8467-2», undetermined),
  ("2010도8467-3", «2010도8467-3», infringe),
  ("2010도8467-4", «2010도8467-4», undetermined),
  ("2012도10777-1", «2012도10777-1», infringe),
  ("2012도10777-2", «2012도10777-2», infringe),
  ("99다10813-1", «99다10813-1», noInfringe),
  ("2001다50586-1", «2001다50586-1», noInfringe),
  ("2004다10756-1", «2004다10756-1», infringe),
  ("2004다10756-2", «2004다10756-2», infringe),
  ("2005다44138-1", «2005다44138-1», noInfringe),
  ("2008다77405-1", «2008다77405-1», noInfringe),
  ("2009다5643-1", «2009다5643-1», noInfringe),
  ("2009다5643-2", «2009다5643-2», noInfringe),
  ("2009다5643-3", «2009다5643-3», noInfringe),
  ("2008다44542-1", «2008다44542-1», noInfringe),
  ("2008다44542-2", «2008다44542-2», noInfringe),
  ("2010다66637-1", «2010다66637-1», noInfringe),
  ("2010다66637-2", «2010다66637-2», infringe),
  ("2010다79923-1", «2010다79923-1», noInfringe),
  ("2012다55068-1", «2012다55068-1», noInfringe),
  ("2012다76829-1", «2012다76829-1», infringe),
  ("2012다76829-2", «2012다76829-2», infringe),
  ("2012다76829-3", «2012다76829-3», infringe),
  ("99도863-1", «99도863-1», infringe),
  ("2002도965-1", «2002도965-1», noInfringe),
  ("2002도965-2", «2002도965-2», noInfringe),
  ("2002도965-3", «2002도965-3», noInfringe),
  ("2005도3130-1", «2005도3130-1», noInfringe),
  ("2005도3130-2", «2005도3130-2», infringe),
  ("2007도10735-2", «2007도10735-2», infringe),
  ("2008도9066-1", «2008도9066-1», noInfringe),
  ("2010도9498-1", «2010도9498-1», infringe),
  ("2010도9524-1", «2010도9524-1», noInfringe),
  ("2011도3599-1", «2011도3599-1», infringe),
  ("2011도3599-2", «2011도3599-2», infringe),
  ("2012도10786-1", «2012도10786-1», infringe),
  ("2012도10786-2", «2012도10786-2», infringe),
  ("98다43366-1", «98다43366-1», noInfringe),
  ("2004다18736-1", «2004다18736-1», noInfringe),
  ("2006다21002-1", «2006다21002-1», noInfringe),
  ("2006다21002-2", «2006다21002-2», noInfringe),
  ("2006다21002-3", «2006다21002-3», noInfringe),
  ("2006다21002-4", «2006다21002-4», noInfringe),
  ("2005다35707-1", «2005다35707-1», undetermined),
  ("2007다63409-1", «2007다63409-1», noInfringe),
  ("2009다76256-1", «2009다76256-1», undetermined),
  ("2009다52304-1", «2009다52304-1», infringe),
  ("2009다52304-3", «2009다52304-3», noInfringe),
  ("2009다52304-4", «2009다52304-4», noInfringe),
  ("2010다87474-1", «2010다87474-1», noInfringe),
  ("2010다87474-2", «2010다87474-2», infringe),
  ("2012다104137-1", «2012다104137-1», infringe),
  ("2014다14375-1", «2014다14375-1», noInfringe),
  ("2001도3115-1", «2001도3115-1», undetermined),
  ("2005도70-1", «2005도70-1», infringe),
  ("2007도4848-1", «2007도4848-1», noInfringe),
  ("2006도4334-1", «2006도4334-1», infringe),
  ("2006도4334-2", «2006도4334-2», infringe),
  ("2007도7181-1", «2007도7181-1», infringe),
  ("2010도4468-1", «2010도4468-1», noInfringe),
  ("2010도4468-2", «2010도4468-2», noInfringe),
  ("2010도7234-1", «2010도7234-1», infringe),
  ("2011도1957-1", «2011도1957-1», infringe),
  ("2011도1957-2", «2011도1957-2», infringe),
  ("2012도16066-1", «2012도16066-1», noInfringe),
  ("2001다60682-1", «2001다60682-1», infringe),
  ("2004마639-1", «2004마639-1», noInfringe),
  ("2005다11626-1", «2005다11626-1», infringe),
  ("2006다55593-1", «2006다55593-1», noInfringe),
  ("2009다80637-1", «2009다80637-1», noInfringe),
  ("2009다80637-2", «2009다80637-2», noInfringe),
  ("2009다80637-3", «2009다80637-3», noInfringe),
  ("2010다57497-1", «2010다57497-1», infringe),
  ("2010다57497-2", «2010다57497-2», noInfringe),
  ("2010다57497-3", «2010다57497-3», infringe),
  ("2010다57497-5", «2010다57497-5», noInfringe),
  ("2010다57497-6", «2010다57497-6», noInfringe),
  ("2010다70520-1", «2010다70520-1», undetermined),
  ("2010다70520-2", «2010다70520-2», noInfringe),
  ("2012다73493-1", «2012다73493-1», infringe),
  ("2013다8984-1", «2013다8984-1», noInfringe)
]

end VJK.Copyright.Calibration
