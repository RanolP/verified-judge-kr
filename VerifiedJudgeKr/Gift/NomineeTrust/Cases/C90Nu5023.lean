import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 1990-10-10 선고 90누5023 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-10-10_90누5023.md` (sha256 `b6fd770cc95d61c9…`).
문장 대장: `docs/gift45/ledger/90누5023.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C90Nu5023

namespace I1

/-!
## 쟁점 90누5023-1 — hold-out(사후 검증)

법원의 결론: 증여의제가 성립한다(과세 적법)
[s8] 원문: "원심의 위와 같은 사실인정이나 판단과정에 소론의 심리미진, 채증법칙위반이나 법리오해의 위법이 있다고는 할 수 없다"

**미증명** (no_facts): 판결문은 일방적 등기라는 원고 주장의 배척만 다루었다. 실질소유자가 명의자와 다르다고 법원이 판단한 구절이 없고(s8 앞부분은 일반 법리이고 소외인이 실질소유자라는 것은 주장 소개 안에만 있다), 소유권이전등기를 한 날이나 적용 법률의 공포번호 표기도 없다. 그래서 NameLent w의 ownerDiffers와 버전 요건(Has w 3474), 1997년 전 부동산이라는 Target w를 끌어낼 수 없어 Deemed w가 증명되지 않는다. 법원이 실제로 판단한 '일방적 등기가 아니다(증명되지 않았다)'는 허용 목표에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.lawAs = none
  /-- [s8] 원문: "이 사건 부동산에 대한 소유권이전등기" -/
  f3 : w.asset = .land ∨ w.asset = .building
  /-- [s8] 원문: "소외인으로부터 원고에로의 이 사건 부동산에 대한 소유권이전등기" -/
  f4 : w.record = .landRegistry
  /-- [s8] 원문: "일방적으로 이루어진 것이라는 증거들을 믿지 아니하고 달리 이를 입증할 증거없다 하여 원고의 주장을 배척하였는 바" -/
  f5 : w.consent = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Recorded w ∧ ¬ Unilateral w := by
  refine ⟨?_, ?_⟩
  · simp [Recorded, hf.f4]
  · simp [Unilateral, hf.f5]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := .land
    record := .landRegistry }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.NomineeTrust.Cases.C90Nu5023
