import VerifiedJudgeKr.Civil.RentalConversion.Rules

/-!
# 대법원 2005-06-09 선고 2005다11046 (건물명도)

원문: precedent-kr `민사/대법원/대법원_2005-06-09_2005다11046.md` (sha256 `7e1bde22998df971…`).
문장 대장: `docs/rent21/ledger/2005다11046.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RentalConversion.Cases.C2005Da11046

namespace I1

/-!
## 쟁점 2005다11046-1 — 보정용

법원의 결론: 결론을 내지 않았거나 규칙이 다루지 않는 결론이다
[s12] 원문: "이는 부가적·가정적 판단에 관한 것으로서 재판 결과에 영향을 미치지 않았다고 할 것이다"

**미증명** (court_undetermined): 대법원은 임대의무기간 경과 전의 매각이 사법상 무효라는 일반 법리를 밝혀 원심의 가정적 판단을 바로잡았지만, 이 사건 분양계약이 기간 경과 전에 이루어졌다고 인정하지도 그 계약이 무효라고 결론 내지도 않았다(원고의 소유권 포기를 이유로 상고기각). 기간 경과 전이라는 말은 원심의 "가사 … 위반한 것이라고 하더라도"에만 있어 soldWithinDuty로 받을 수 없고, 임대개시일·임대의무기간·계약일도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "국민주택기금 융자금을 대출받아 이 사건 각 아파트의 주된 건축자금을 제공함으로써" -/
  f1 : w.publicBuilt = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    publicBuilt := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.RentalConversion.Cases.C2005Da11046
