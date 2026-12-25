import VerifiedJudgeKr.VAT.ZeroRate.Rules

/-!
# 대법원 1983-12-27 선고 83누409 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1983-12-27_83누409.md` (sha256 `a397b55df97197f4…`).
문장 대장: `docs/vat21/ledger/83누409.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.ZeroRate.Cases.C83Nu409

namespace I1

/-!
## 쟁점 83누409-1 — hold-out(사후 검증)

법원의 결론: 영세율을 적용하지 않는다
[s26] 원문: "영세율적용에 관한 법리를 오해하여 판결에 영향을 미쳤음이 분명하므로"

이 판결이 스스로 세운 법리로 증명함: strict_payment
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "이 사건 카페트의 공급이 모두 주한외국대사관을 상대로 이뤄진 것임을 자인하는" -/
  f1 : w.recipient = some .foreignGov
  /-- [s15] 원문: "그 대금을 외국환은행을 경유하지 아니한 채 해당 외국대사관으로부터 직접 수취하였지만" -/
  f2 : w.payment = some .cash
  /-- [m4] 원문: "1982.12.31 대통령령 제10979호로 개정되기 전의 것" -/
  f3 : w.decreeBefore = some 10979

theorem holding (w : World) (hf : Findings w) : ¬ GovSupply w := by
  intro h
  rcases h.2 with h2 | ⟨h2, _⟩
  · simp [hf.f2] at h2
  · simp [hf.f3] at h2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    recipient := some .foreignGov
    payment := some .cash
    decreeBefore := some 10979 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.ZeroRate.Cases.C83Nu409
