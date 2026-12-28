import VerifiedJudgeKr.Civil.RentalConversion.Rules

/-!
# 대법원 2017-11-09 선고 2015다44274 (약정금)

원문: precedent-kr `민사/대법원/대법원_2017-11-09_2015다44274.md` (sha256 `b6b34370a21abf8e…`).
문장 대장: `docs/rent21/ledger/2015다44274.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RentalConversion.Cases.C2015Da44274

namespace I1

/-!
## 쟁점 2015다44274-1 — 보정용

법원의 결론: 산정기준을 넘는 범위에서 분양계약이 무효다(초과분 반환)
[s47] 원문: "승인받은 분양전환가격을 초과하는 부분은 효력이 없다"

**미증명** (no_facts): 전용면적이 85제곱미터 이하라는 사실(over85)과 승인가격·추가분담금의 금액이 판결문에 없다. 산정기준 위반과 그 효력이 상고이유 제1점에서 다툰 점이라 "산정기준을 위반한 가격"이라는 판단을 exceedsJudged로 받으면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "국민주택기금의 지원을 받아" -/
  f1 : w.publicBuilt = some true
  /-- [s21] 원문: "임대의무기간을 5년으로 정하여" -/
  f2 : w.dutyYears = some 5
  /-- [s25] 원문: "2008. 4. 25. 파산선고를 받았고" -/
  f3 : w.landlordDefault = some true
  /-- [s25] 원문: "이 사건 아파트의 임차인대표회의가 2008. 7. 4. 울산 북구청장으로부터 직접 분양전환승인을 받았다" -/
  f4 : w.approvalByTenant = some true
  /-- [s25] 원문: "2008. 7. 4. 울산 북구청장으로부터 직접 분양전환승인을 받았다" -/
  f5 : w.approvalDate = some 20080704
  /-- [s25] 원문: "‘2008. 3. 21. 법률 제8966호로 전부 개정된 임대주택법’의 신설 규정에 따라" -/
  f6 : w.basis = some (.cited .act2008)

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    publicBuilt := some true
    dutyYears := some 5
    landlordDefault := some true
    approvalByTenant := some true
    approvalDate := some 20080704
    basis := some (.cited .act2008) }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.RentalConversion.Cases.C2015Da44274
