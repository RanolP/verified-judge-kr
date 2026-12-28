import VerifiedJudgeKr.Civil.Mortgage.Rules

/-!
# 대법원 2001-12-11 선고 2001두7329 (배분처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2001-12-11_2001두7329.md` (sha256 `362f1de75a037c9c…`).
문장 대장: `docs/mort360/ledger/2001두7329.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Mortgage.Cases.C2001Du7329

namespace I1

/-!
## 쟁점 2001두7329-1 — 보정용

법원의 결론: 그 채권은 (판결이 든 확정 시점을 기준으로) 근저당권으로 담보된다
[s14] 원문: "이 사건 근저당권에 의하여 담보된다고 하는 점에는 변함이 없다"

**미증명** (no_facts): 매수대금 완납 때 확정되고 대출이 그 전에 있었던 점은 증명된다. 그러나 이 대출금이 설정계약의 피담보채무 범위에 든다는 근거 구절이 없고, 예금 질권 대출이어도 담보된다는 판단은 다툰 결론 자체여서 covered로 받으면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "대금완납 이전에 이루어진 원고의 이 사건 대출금" -/
  f1 : w.arisenAfter .publicSalePaid = some false
  /-- [s14] 원문: "이 사건 근저당권의 피담보채권이 매수대금 완납시에 특정되는 이상" -/
  f2 : w.happened .publicSalePaid = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Fixes w .publicSalePaid ∧ AroseBefore w .publicSalePaid := by
  exact ⟨Or.inr hf.f2, Or.inl hf.f1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    happened := fun c => if c = .publicSalePaid then some true else none
    arisenAfter := fun c => if c = .publicSalePaid then some false else none }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Mortgage.Cases.C2001Du7329
