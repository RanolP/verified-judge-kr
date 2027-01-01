import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 2017-06-08 선고 2014두43554 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-06-08_2014두43554.md` (sha256 `399c206e03e484ec…`).
문장 대장: `docs/acq7/ledger/2014두43554.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C2014Du43554

namespace I1

/-!
## 쟁점 2014두43554-1 — 검증용(사후 검증)

법원의 결론: 성립하지 않는다
[s14] 원문: "이 사건 각 처분이 위법하다고 본 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: trust_refund
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "이 사건 각 토지를 취득한 후에" -/
  f1 : w.subject = .property
  /-- [s14] 원문: "원고인 주택도시보증공사가 주택분양신탁계약을 원인으로 이 사건 각 토지를 취득한" -/
  f2 : w.trustTransferred = some true
  /-- [s14] 원문: "수분양자들에게 분양대금을 환급해 줌으로써 이 사건 각 토지를 실질적으로 새로이 취득하였다고 보아 취득세 등을 부과한" -/
  f3 : w.guaranteeRefund = some true

theorem holding (w : World) (hf : Findings w) : ¬ Liable w := by
  intro h
  simp only [Liable, hf.f1] at h
  exact h.1 (Or.inr (Or.inr ⟨hf.f2, hf.f3⟩))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .property
    trustTransferred := some true
    guaranteeRefund := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C2014Du43554
