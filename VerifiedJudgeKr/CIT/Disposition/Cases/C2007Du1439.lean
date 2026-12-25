import VerifiedJudgeKr.CIT.Disposition.Rules

/-!
# 대법원 2009-08-20 선고 2007두1439 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2009-08-20_2007두1439.md` (sha256 `c4537dd279e794f0…`).
문장 대장: `docs/cit67/ledger/2007두1439.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Disposition.Cases.C2007Du1439

namespace I2

/-!
## 쟁점 2007두1439-2 — 보정용

법원의 결론: 처분(과세)을 적법하다고 보았다
[s22] 원문: "원심의 위와 같은 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: fake_input_vat
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "실물거래가 있다고 본 위 201,280,454원을 공제한 나머지 1,287,294,183원뿐만 아니라 이에 대한 부가가치세액인 128,729,418원" -/
  f1 : w.booking = some .fakeInputVat

theorem holding (w : World) (hf : Findings w) : Outflowed w := by
  simp [Outflowed, hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    booking := some .fakeInputVat }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.Disposition.Cases.C2007Du1439
