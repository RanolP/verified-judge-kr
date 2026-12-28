import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2011-05-13 선고 2011다15414 (구상금)

원문: precedent-kr `민사/대법원/대법원_2011-05-13_2011다15414.md` (sha256 `1a66b94238f1a1ff…`).
문장 대장: `docs/broker33/ledger/2011다15414.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2011Da15414

namespace I1

/-!
## 쟁점 2011다15414-1 — 보정용

법원의 결론: 제30조에 따른 손해배상책임(공제금 지급책임)이 없다. 민법상 책임은 따로 본다
[s13] 원문: "‘중대한 과실(중개대상물의 확인·설명의무 미이행)’이 중개대상물의 확인·설명의무 미이행을 중대한 과실로 의제하는 규정이라고 볼 수는 없다고 판단하였다"

**미증명** (rule_gap): 협회가 공제가입자에게 구상할 요건을 정한 공제약관의 해석이 쟁점이다. 규칙에는 협회의 구상권과 공제약관의 해석이 없다
-/

end I1

namespace I2

/-!
## 쟁점 2011다15414-2 — 보정용

법원의 결론: 제30조에 따른 손해배상책임(공제금 지급책임)이 없다. 민법상 책임은 따로 본다
[s27] 원문: "피고들에게 이 사건 임대차계약에 관한 중개행위를 함에 있어 중대한 과실이 있다고 볼 수 없다고 판단하였다"

**미증명** (rule_gap): 협회의 구상권은 공제가입자에게 고의나 중대한 과실이 있을 때에만 생기는데, 규칙에는 협회의 구상권도 중대한 과실과 보통 과실의 구별도 없다
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "이 사건 아파트를 임차하려던" -/
  f1 : w.object = some .building
  /-- [s16] 원문: "피고들이 이 사건 임대차계약을 중개하면서" -/
  f2 : w.dealRole = some .intermediary
  /-- [s16] 원문: "피고들이 이 사건 임대차계약을 중개하면서" -/
  f3 : w.stage = some .forming

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .building
    dealRole := some .intermediary
    stage := some .forming }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.Brokerage.Cases.C2011Da15414
