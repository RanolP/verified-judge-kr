import VerifiedJudgeKr.NTS.Limitation.Rules

/-!
# 대법원 2013-10-11 선고 2013두10519 (양도소득세 부과처분 취소)

원문: precedent-kr `세무/대법원/대법원_2013-10-11_2013두10519.md` (sha256 `44da7f9ebc2af912…`).
문장 대장: `docs/nts26/ledger/2013두10519.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Limitation.Cases.C2013Du10519

namespace I1

/-!
## 쟁점 2013두10519-1 — 보정용

법원의 결론: 부과제척기간 안의 처분이다(쟁송 특례에 따른 처분 포함)
[s25] 원문: "그 양도소득세의 부과제척기간을 10년으로 보아야 한다는 이유로 원고의 주장을 배척한 조치는 그 결론에 있어서 정당하고"

**미증명** (no_facts): 기산일과 처분일을 정할 구절이 없다. 양도소득세 확정신고기한(filingDue)과 이 사건 처분일(assessed)을 날짜로 적은 문장이 없고, 법원이 기산일을 밝힌 문장도 없다(양도 관련 날짜 2002. 8. 2.만 있다). 포탈(evaded)을 따로 말한 구절도 없다(부정한 행위에 해당하여 10년이라고만 했다). 원고가 신고하지 않았다는 것도 일반 법리 문장(s24)에만 나오고 원고에 관한 인정사실 문장에는 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s25] 원문: "그 양도소득세의 부과제척기간" -/
  f1 : w.tax = .income
  /-- [s15] 원문: "이 사건 처분의 양도소득세 본세에 관한 부분" -/
  f2 : w.levy = .principal
  /-- [s14] 원문: "원고 명의의 소유권이전등기를 하지 아니한 채 곧바로 소외 3에게 소유권이전등기를 마쳐 주었으므로" -/
  f3 : w.liable = .taxpayer
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.regime = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.startShift = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s25] 원문: "원고의 행위가 ‘사기 기타 부정한 행위’에 해당하여" -/
  a1 : w.fraudAct

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    fraudAct := True }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl, rfl, rfl⟩, ⟨trivial⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Limitation.Cases.C2013Du10519
