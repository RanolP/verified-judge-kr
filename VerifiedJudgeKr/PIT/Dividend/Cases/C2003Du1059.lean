import VerifiedJudgeKr.PIT.Dividend.Rules

/-!
# 대법원 2004-07-09 선고 2003두1059 (종합소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2004-07-09_2003두1059.md` (sha256 `34ffad90d23f6ed0…`).
문장 대장: `docs/pit17/ledger/2003두1059.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Dividend.Cases.C2003Du1059

namespace I2

/-!
## 쟁점 2003두1059-2 — 보정용

법원의 결론: 과세(쟁점에 관한 처분·원심)를 지지한다
[s51] 원문: "배당소득에 해당하는 것으로 추인할 수 있다고 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: attribution
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "원고 박성철은 원고 회사 발행주식 총수의 28%를 소유한 최대주주" -/
  f1 : w.holder = true
  /-- [s10] 원문: "원고 주식회사 신원월드" -/
  f2 : w.payer = some .domesticCorp

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s50] 원문: "원고 주주들에게 확정적으로 현실귀속된 것으로 인정되는" -/
  a1 : w.attributed

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : w.attributionSpecial ≠ some true → Dividend w := by
  intro h
  exact ⟨Or.inl hf.f2, Or.inr ⟨hf.f1, ha.a1, h⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    holder := true
    payer := some .domesticCorp
    attributed := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.Dividend.Cases.C2003Du1059
