import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 1993-08-24 선고 92누19354 (개발부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1993-08-24_92누19354.md` (sha256 `c74eed34b63f5603…`).
문장 대장: `docs/devcharge5/ledger/92누19354.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C92Nu19354

namespace I1

/-!
## 쟁점 92누19354-1 — 보정용

법원의 결론: 처분의 상대방은 납부 의무자가 아니다
[s15] 원문: "원고를 개발부담금 납부의무자 볼 수 없다 할 것이다"

이 판결이 스스로 세운 법리로 증명함: gain_accrues
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "원고 회사는 주택건설업자로 토지소유자인 소외 회사로부터 아파트건축공사를 도급받아" -/
  f1 : w.position = some .contractor

theorem holding (w : World) (hf : Findings w) : ¬ w.specialCircumstance → ¬ Liable w := by
  exact fun hs => not_liable_of_position w ⟨.contractor, hf.f1, rfl⟩ hs

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    position := some .contractor }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C92Nu19354
