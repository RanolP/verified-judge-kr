import VerifiedJudgeKr.CIT.Timing

/-!
# 소득세법 귀속연도 판례 (cit40 규칙 고정 후 전부 추출, 이전 시험)

`scripts/pit39/transfer.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.CIT.Timing.TransferPIT39

open Verdict

/-- 96누11105-1 (선고 19961210). 원고가 처를 통해 소외 2에게 4억 5천만 원을 대여하여 사채이자소득이 발생한 사실을 인정하고, 채무자가 도산하는 등 회수불능을 인정할 자료가 없으므로 과세가 적법하다고 본 원심을 지지했다. 근저당권 설정만으로 소득이 확정되지 않는다는 등 주장은 원심을 오해한 것이라 배척했다. -/
def «96누11105-1» : Facts := { date := 19961210, claimedYear := false, item := some .interest, fixed := some true, laterEvent := some false }

/-- 96누2200-2 (선고 19970408). 분양대행수수료 잔금채권의 존부·범위에 다툼이 있어 소송으로 나아가 1992년 판결로 확정되었고 그 분쟁이 명백히 부당하지 않으므로, 사무 종료일(1990. 5. 31.)에 권리가 확정되었다고 볼 수 없다. 1990년 귀속 처분을 적법하다고 본 원심을 법리오해로 파기했다. -/
def «96누2200-2» : Facts := { date := 19901231, claimedYear := false, item := some .service, fixed := some false }

/-- 96누19154-1 (선고 19970613). 종중 승소판결은 1993. 5. 11. 확정되었으나 보수금 채권 존부에 관하여 소송이 벌어져 1995. 2. 19. 판결이 확정되었고 그 분쟁이 원고에게 책임을 돌릴 명백히 부당한 것이 아니므로 보수금 판결 확정 시에 권리가 확정된다. 이렇게 본 원심을 지지하고 피고 상고를 기각했다(과세관청이 귀속시킨 연도는 판결문에 명시되지 않음). -/
def «96누19154-1» : Facts := { date := 19970613, claimedYear := false, item := some .service, fixed := some false }

/-- 97누19144-1 (선고 19980609). 신용장 개설일부터 선적일까지 2~3개월, 실제 수령까지 9개월 이상 걸리는 사정과 용역의 일반적 성격을 고려하면 수수료채권은 물품 선적일에 확정된다. 선적일 기준 귀속을 인정한 원심을 지지하고 원고 상고를 기각했다. -/
def «97누19144-1» : Facts := { date := 19980609, claimedYear := false, item := some .service, fixed := some true }

/-- 97누10369-1 (선고 19980724). 원고가 1992. 2. 10. 9억 5천만 원을 대여한 후 1993. 12. 16. 경매 배당으로 원리금 일부만 회수하고 채무자가 행방불명되어 잔여채권 회수가능성이 없으므로, 배당금은 원금에 먼저 충당하고 남는 금액만 이자소득으로 보아야 한다. 민법상 변제충당 순서에 따라 이자소득을 과세한 처분을 위법하다고 본 원심을 지지하고 피고 상고를 기각했다(귀속연도 -/
def «97누10369-1» : Facts := { date := 19931231, claimedYear := false, item := some .interest, fixed := some false, laterEvent := some false }

/-- 98두9387-1 (선고 20000225). 원고가 1991. 9. 17. 대지 매매계약을 체결하고 계약금 중 2억 7천만 원을 위약 전 매수인에게 반환하였는데, 매수인 위약으로 1991. 12. 5. 계약을 해제했으나 매수인 도산으로 위약금 채권이 회수불능이 되었다. 위약금 기타소득은 위약·해약 전에는 확정되지 않고, 회수불능이 객관적으로 명백한 반환금 부분은 기타소득에 포함할 수 없다는 원심을 지 -/
def «98두9387-1» : Facts := { date := 20000225, claimedYear := false, item := some .loss, fixed := some false, laterEvent := some false }

/-- 2001두809-1 (선고 20020709). 수임약정은 소송사건 판결이 확정되어 사건이 종국적으로 완결된 때에 용역 제공이 완료되어 보수금 소득이 실현되는 내용이고, 사건이 아직 법원에 계속 중이며 가집행선고에 따른 가지급금은 해제조건부 잠정적 지급이므로 원고가 1992년 수령·보관한 415,347,600원은 가수금에 불과하다. 이를 확정적 사업소득으로 과세한 처분이 위법하다는 원심을 지지하고 피고  -/
def «2001두809-1» : Facts := { date := 20020709, claimedYear := false, item := some .service, fixed := some false }

/-- 2002두1953-1 (선고 20021011). 원고가 1993. 1. 25. 토지·건물 지분을 매도하고 잔대금 7억 2천만 원을 수표·어음으로 받았으나 매수인이 출국·행방불명되고 재산이 없어 결손처분까지 된 사안에서, 그 대금채권은 회수불능이 객관적으로 명백하므로 건물 양도가액에 포함시킬 수 없고 결국 양도소득이 없다는 원심(환송 후)을 지지하고 피고 상고를 기각했다. 원심은 회수불능액을 필요경비로 공 -/
def «2002두1953-1» : Facts := { date := 19931231, claimedYear := false, item := some .realEstate, fixed := some false, laterEvent := some false }

/-- 2001두1536-1 (선고 20021025). 원고 등이 1992. 10. 31. 토지를 매도하고 1993. 2. 2. 잔금 미수령 상태로 소유권이전등기를 넘겨준 뒤 강제경매로 일부만 회수하고 다른 재산에 계속 강제집행을 시도하는 사정만으로는 잔대금채권이 회수불능이 되어 양도소득 실현가능성이 전혀 없게 되었다고 볼 수 없다. 회수불능 주장을 배척한 원심을 지지하고 원고들 상고를 기각했다. -/
def «2001두1536-1» : Facts := { date := 19931231, claimedYear := false, item := some .realEstate, fixed := some true, laterEvent := some false }

/-- 2001두7176-1 (선고 20031226). 월 800만 원 차임 약정으로 차임채권이 상당히 높은 정도로 성숙·확정되어 약정 지급일에 수입이 귀속되며, 임차인 무재산·결손처분 등 사정만으로 수입시기(1993. 12.~1995. 2.) 당시 실현 가능성이 전혀 없게 된 것이 객관적으로 명백하다고 할 수 없다. 그 이후의 사정이나 시효소멸은 그 발생 연도의 대손금 필요경비 산입 문제일 뿐이라는 원심을 지 -/
def «2001두7176-1» : Facts := { date := 20031226, claimedYear := false, item := some .rent, fixed := some true, statutory := some true, laterEvent := some true }

/-- 2004두4604-4 (선고 20060713). 상여로 처분된 금액은 법인에 대한 소득금액변동통지 송달 여부와 무관하게 근로소득이 되고 근로를 제공한 날(당해 사업연도)이 수입시기이므로 해당 과세기간 종료 시 납세의무가 성립한다. 원고 2에게 소득자통지용 소득금액변동통지서가 적법하게 송달된 이상 종합소득세 부과처분이 정당하다는 원심 결론을 지지했다. -/
def «2004두4604-4» : Facts := { date := 20060713, claimedYear := false, item := some .other, fixed := some true, statutory := some true }

/-- 2004두9944-2 (선고 20060727). 상여 처분 금액은 근로를 제공한 당해 사업연도가 수입시기이고 귀속 과세기간 종료 시 납세의무가 성립하며, 법인통지용 변동통지서가 송달되지 않았어도 원고에게 소득자통지용 변동통지서가 적법 송달된 이상 종합소득세 부과처분은 정당하다는 원심 결론을 지지했다. -/
def «2004두9944-2» : Facts := { date := 20060727, claimedYear := false, item := some .other, fixed := some true, statutory := some true }

/-- 2006두16137-2 (선고 20071026). 소득세법 시행령 제48조 제10호에 따라 어음할인 사업소득의 수입시기는 어음 만기일(만기 전 양도 시 양도일)이므로 귀속시기는 만기일이 속하는 연도이다. 어음이 공사기성금으로 지급된 날을 귀속시기로 본 처분이 적법하다는 원심을 법리오해로 파기했다. -/
def «2006두16137-2» : Facts := { date := 20071026, claimedYear := false, item := some .interest, statutory := some false }

/-- 2007두5172-2 (선고 20071115). 주식매수선택권은 행사 여부가 임직원의 선택에 맡겨져 있어 부여만으로는 소득이 발생하지 않고, 행사하여 주식을 취득함으로써 시가와 행사가액의 차액이 확정·현실화되므로 1996~2000년 각 행사시기가 속한 과세기간의 근로소득으로 본 원심을 지지했다. -/
def «2007두5172-2» : Facts := { date := 20071115, claimedYear := false, item := some .other, fixed := some true }

/-- 2006두187-2 (선고 20080424). 상여 처분 금액은 근로를 제공한 당해 사업연도가 수입시기이고 귀속 과세기간 종료 시 납세의무가 성립하며, 법인에 변동통지서가 송달되지 않았더라도 귀속자인 원고에게 적법 송달된 이상 종합소득세 부과처분은 정당하다는 원심을 지지했다. -/
def «2006두187-2» : Facts := { date := 20080424, claimedYear := false, item := some .other, fixed := some true, statutory := some true }

/-- 2007두337-1 (선고 20090423). 모텔 건물을 신축하여 집기·비품과 함께 영업 가능한 상태로 일괄 양도하는 계약이고 토지·건물 일괄 양도가 거래관행에 부합하므로 하나의 거래이다. 토지 대금을 먼저 받고 2001. 12. 31. 토지 이전등기를 마쳤더라도 양도 사업소득 전부는 건물 준공으로 양수인이 일괄 사용·수익할 수 있었던 2002. 3. 30.이 속한 2002년에 귀속된다. 같은 결론의 -/
def «2007두337-1» : Facts := { date := 20021231, claimedYear := false, item := some .realEstate, fixed := some true, statutory := some true }

/-- 2009두11874-1 (선고 20100114). 2005. 10.부터 매월 25일 임료 지급 약정으로 임료채권이 성숙·확정되어 매월 약정 지급일에 수입이 귀속되고, 임차인이 2007. 9. 30. 폐업했다는 사정만으로 수입시기(2006. 1.~6.)에 실현가능성이 전혀 없게 된 것이 객관적으로 명백하다고 할 수 없다는 원심을 지지했다. -/
def «2009두11874-1» : Facts := { date := 20061231, claimedYear := false, item := some .rent, fixed := some true, statutory := some true, laterEvent := some false }

/-- 2010두27622-3 (선고 20110428). 양도청구권 취득이 제1차 합의로 문서화되었고 3자 합의로 전매할 수 있을 만큼 실현가능성이 높고 가액의 객관적 평가가 가능했으며 7개월 후 양도대금을 받아 2003년에 납세자금이 확보되었으므로, 사업대행계약 해지와 무관하게 2003년에 소득 5억 원이 귀속되었다는 원심을 지지했다. -/
def «2010두27622-3» : Facts := { date := 20031231, claimedYear := false, item := some .service, fixed := some true }

/-- 2008두20871-1 (선고 20110624). 원고가 2004. 11. 19. 가집행선고부 승소판결에 기한 강제집행에서 배당받은 금액 중 이자 충당분 406,992,900원은 배당일에 원고 소유로 귀속되어 임의 처분할 수 있고, 상소심에서 판결이 취소되어도 부당이득반환의무만 생기며 경정청구로 구제받을 수 있으므로, 시행령 제45조 제9의2호 단서에 따라 배당일이 속한 2004년이 수입시기라는 원심을 지 -/
def «2008두20871-1» : Facts := { date := 20041231, claimedYear := false, item := some .interest, fixed := some true, statutory := some true, laterEvent := some true }

/-- 2009두13160-1 (선고 20110908). 비영업대금 이자는 약정 지급일 도래 시 확정되는 것이 원칙이나, 처분 전에 채무자 도산 등으로 회수불능이 객관적으로 명백하면 과세대상이 아니다. 채무자 알디에스 부도 후 흡수합병한 피에스타도 변제 자력이 없었던 사정 등에 비추어 처분 당시(2005. 11. 1.) 대여원리금 채권은 회수불능이 객관적으로 명백하다고 볼 여지가 많은데도 처분을 적법하다고 본 원 -/
def «2009두13160-1» : Facts := { date := 20041231, claimedYear := false, item := some .interest, fixed := some false, statutory := some false, laterEvent := some true }

/-- 2010두22597-1 (선고 20120509). 하위 종중의 가처분으로 사업시행자가 수용보상금을 공탁한 것은 과실 없이 보상금을 받을 자를 알 수 없어 한 공탁이고, 원고는 분쟁 판결 확정 전에는 공탁금 권리자로 인정받을 수 없었으므로 양도소득은 판결 확정일(2010. 5. 13.)에 비로소 성숙·확정되었다. 공탁일을 양도시기로 보아 2005. 5. 확정신고·납부의무 불이행을 이유로 한 가산세 처분을 적 -/
def «2010두22597-1» : Facts := { date := 20041231, claimedYear := false, item := some .realEstate, fixed := some false, statutory := some true }

/-- 2010두9433-1 (선고 20120628). 원심은 선이자 공제일(2004. 12. 13., 12. 23.)이 약정 및 실제 이자지급일이고 이미 실현된 이자소득은 이후 회수불능사유로 영향받지 않는다고 보았다. 대법원은 시행령 제51조 제7항이 결정·경정 전에 회수불능사유가 발생하여 회수액이 원금에 미달하면 그 전 과세연도에 실제 회수한 이자소득도 과세대상이 아니라는 취지라고 보아, 원고가 2005.  -/
def «2010두9433-1» : Facts := { date := 20041231, claimedYear := false, item := some .interest, fixed := some true, statutory := some true, laterEvent := some true }

/-- 2012두29172-1 (선고 20130524). 원고가 2008. 9. 10. 보상합의를 하고 2008년에 폐업보상금을 지급받았으며 2년 내 축산영업 시 환불한다는 이행각서를 썼더라도, 소득에 대한 관리·지배와 객관화 정도, 납세자금 확보시기 및 후발적 경정청구제도를 고려하면 수입금액이 확정되어 지급받은 2008년이 귀속시기라는 원심을 지지했다(이 쟁점에 관한 상고는 배척). -/
def «2012두29172-1» : Facts := { date := 20081231, claimedYear := false, item := some .loss, fixed := some true, laterEvent := some true }

/-- 2013두6718-2 (선고 20130913). 원심은 회수불능 여부를 이자 수입시기 기준으로 판단해야 하고 이미 실현된 이자소득은 이후 회수불능사유로 영향받지 않는다고 보았다. 대법원은 회수불능 여부는 과세표준확정신고 또는 결정·경정 시점을 기준으로 판단하며, 처분 당시(2009. 3. 19.) 채무자의 자력이 없어 전부 회수불능이 객관적으로 명백하다고 볼 여지가 많고 그때까지 회수한 이자 합계가 원금 -/
def «2013두6718-2» : Facts := { date := 20130913, claimedYear := false, item := some .interest, fixed := some true, statutory := some true, laterEvent := some true }

/-- 2010두1385-4 (선고 20150910). 대리인이 양도대금을 수령하면 원칙적으로 본인의 양도소득이 실현되지만, 대리인이 원고를 속여 차액을 횡령하고 미국으로 도피하는 등 손해배상채권이 회수불능이 되어 실현가능성이 전혀 없게 된 것이 객관적으로 명백하므로 차액은 원고의 과세소득으로 실현되었다고 할 수 없다. 대금수령 효과가 본인에게 귀속된다는 이유만으로 적법하다고 본 원심의 양도소득세 부분을 파기했 -/
def «2010두1385-4» : Facts := { date := 19991231, claimedYear := false, item := some .realEstate, fixed := some false, laterEvent := some false }

/-- 2017두56575-2 (선고 20180913). 2007. 10. 8. 약정 당시 회사 재정이 넉넉하지 않았고 이후 지급의무 전반에 관하여 명백히 부당하다고 할 수 없는 민사소송이 벌어져 2012. 4. 20. 조정으로 확정되었으므로, 약정만으로는 소득 실현가능성이 성숙·확정되었다고 보기 어렵고 2012년에 권리가 확정되었다. 원심 이유 설시에 미흡한 점이 있으나 2012년 귀속을 전제로 경정청구를 거부 -/
def «2017두56575-2» : Facts := { date := 20121231, claimedYear := false, item := some .other, fixed := some true, laterEvent := some false }

/-- 2016두49525-2 (선고 20190627). 의제배당소득은 일반 주식 양도소득과 달리 소득세법 시행령 제46조 제4호에 따라 주식 소각 결정일에 수입시기가 도래하므로 2012. 4. 5.이 양도주주들의 배당소득 수입시기이고, 그 이전(2011. 1. 12.) 지급된 주식대금은 업무무관가지급금에 불과하다는 원심을 지지했다. -/
def «2016두49525-2» : Facts := { date := 20121231, claimedYear := false, item := some .other, fixed := some true, statutory := some true }

theorem «96누11105-1_ok» : calibrated «96누11105-1» = lawful := by decide
theorem «96누2200-2_ok» : calibrated «96누2200-2» = unlawful := by decide
theorem «96누19154-1_ok» : calibrated «96누19154-1» = unlawful := by decide
theorem «97누19144-1_ok» : calibrated «97누19144-1» = lawful := by decide
theorem «97누10369-1_ok» : calibrated «97누10369-1» = unlawful := by decide
theorem «98두9387-1_ok» : calibrated «98두9387-1» = unlawful := by decide
theorem «2001두809-1_ok» : calibrated «2001두809-1» = unlawful := by decide
theorem «2002두1953-1_ok» : calibrated «2002두1953-1» = unlawful := by decide
theorem «2001두1536-1_ok» : calibrated «2001두1536-1» = lawful := by decide
theorem «2001두7176-1_ok» : calibrated «2001두7176-1» = lawful := by decide
theorem «2004두4604-4_ok» : calibrated «2004두4604-4» = lawful := by decide
theorem «2004두9944-2_ok» : calibrated «2004두9944-2» = lawful := by decide
theorem «2006두16137-2_ok» : calibrated «2006두16137-2» = unlawful := by decide
theorem «2007두5172-2_ok» : calibrated «2007두5172-2» = lawful := by decide
theorem «2006두187-2_ok» : calibrated «2006두187-2» = lawful := by decide
theorem «2007두337-1_ok» : calibrated «2007두337-1» = lawful := by decide
theorem «2009두11874-1_ok» : calibrated «2009두11874-1» = lawful := by decide
theorem «2010두27622-3_ok» : calibrated «2010두27622-3» = lawful := by decide
theorem «2008두20871-1_ok» : calibrated «2008두20871-1» = lawful := by decide
theorem «2009두13160-1_ok» : calibrated «2009두13160-1» = unlawful := by decide
theorem «2010두22597-1_ok» : calibrated «2010두22597-1» = unlawful := by decide
theorem «2010두9433-1_fail» : calibrated «2010두9433-1» ≠ unlawful := by decide
theorem «2012두29172-1_ok» : calibrated «2012두29172-1» = lawful := by decide
theorem «2013두6718-2_fail» : calibrated «2013두6718-2» ≠ unlawful := by decide
theorem «2010두1385-4_ok» : calibrated «2010두1385-4» = unlawful := by decide
theorem «2017두56575-2_ok» : calibrated «2017두56575-2» = lawful := by decide
theorem «2016두49525-2_ok» : calibrated «2016두49525-2» = lawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «96누11105-1_literal» : literal «96누11105-1» = lawful := by decide
theorem «96누2200-2_literal» : literal «96누2200-2» = unlawful := by decide
theorem «96누19154-1_literal» : literal «96누19154-1» = unlawful := by decide
theorem «97누19144-1_literal» : literal «97누19144-1» = lawful := by decide
theorem «97누10369-1_literal» : literal «97누10369-1» = unlawful := by decide
theorem «98두9387-1_literal» : literal «98두9387-1» = unlawful := by decide
theorem «2001두809-1_literal» : literal «2001두809-1» = unlawful := by decide
theorem «2002두1953-1_literal» : literal «2002두1953-1» = unlawful := by decide
theorem «2001두1536-1_literal» : literal «2001두1536-1» = lawful := by decide
theorem «2001두7176-1_literal» : literal «2001두7176-1» = lawful := by decide
theorem «2004두4604-4_literal» : literal «2004두4604-4» = lawful := by decide
theorem «2004두9944-2_literal» : literal «2004두9944-2» = lawful := by decide
theorem «2006두16137-2_literal» : literal «2006두16137-2» = unlawful := by decide
theorem «2007두5172-2_literal» : literal «2007두5172-2» = lawful := by decide
theorem «2006두187-2_literal» : literal «2006두187-2» = lawful := by decide
theorem «2007두337-1_literal» : literal «2007두337-1» = lawful := by decide
theorem «2009두11874-1_literal» : literal «2009두11874-1» = lawful := by decide
theorem «2010두27622-3_literal» : literal «2010두27622-3» = lawful := by decide
theorem «2008두20871-1_literal» : literal «2008두20871-1» = lawful := by decide
theorem «2009두13160-1_literal» : literal «2009두13160-1» = unlawful := by decide
theorem «2010두22597-1_literal» : literal «2010두22597-1» = unlawful := by decide
theorem «2010두9433-1_literal_fails» : literal «2010두9433-1» ≠ unlawful := by decide
theorem «2012두29172-1_literal» : literal «2012두29172-1» = lawful := by decide
theorem «2013두6718-2_literal_fails» : literal «2013두6718-2» ≠ unlawful := by decide
theorem «2010두1385-4_literal» : literal «2010두1385-4» = unlawful := by decide
theorem «2017두56575-2_literal» : literal «2017두56575-2» = lawful := by decide
theorem «2016두49525-2_literal» : literal «2016두49525-2» = lawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("96누11105-1", «96누11105-1», lawful),
  ("96누2200-2", «96누2200-2», unlawful),
  ("96누19154-1", «96누19154-1», unlawful),
  ("97누19144-1", «97누19144-1», lawful),
  ("97누10369-1", «97누10369-1», unlawful),
  ("98두9387-1", «98두9387-1», unlawful),
  ("2001두809-1", «2001두809-1», unlawful),
  ("2002두1953-1", «2002두1953-1», unlawful),
  ("2001두1536-1", «2001두1536-1», lawful),
  ("2001두7176-1", «2001두7176-1», lawful),
  ("2004두4604-4", «2004두4604-4», lawful),
  ("2004두9944-2", «2004두9944-2», lawful),
  ("2006두16137-2", «2006두16137-2», unlawful),
  ("2007두5172-2", «2007두5172-2», lawful),
  ("2006두187-2", «2006두187-2», lawful),
  ("2007두337-1", «2007두337-1», lawful),
  ("2009두11874-1", «2009두11874-1», lawful),
  ("2010두27622-3", «2010두27622-3», lawful),
  ("2008두20871-1", «2008두20871-1», lawful),
  ("2009두13160-1", «2009두13160-1», unlawful),
  ("2010두22597-1", «2010두22597-1», unlawful),
  ("2010두9433-1", «2010두9433-1», unlawful),
  ("2012두29172-1", «2012두29172-1», lawful),
  ("2013두6718-2", «2013두6718-2», unlawful),
  ("2010두1385-4", «2010두1385-4», unlawful),
  ("2017두56575-2", «2017두56575-2», lawful),
  ("2016두49525-2", «2016두49525-2», lawful)
]

end VJK.CIT.Timing.TransferPIT39
