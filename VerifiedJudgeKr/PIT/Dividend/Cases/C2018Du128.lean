import VerifiedJudgeKr.PIT.Dividend.Rules

/-!
# 대법원 2018-12-13 선고 2018두128 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2018-12-13_2018두128.md` (sha256 `5d1b8fc54025ab5f…`).
문장 대장: `docs/pit17/ledger/2018두128.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Dividend.Cases.C2018Du128

namespace I2

/-!
## 쟁점 2018두128-2 — 검증용(사후 검증)

법원의 결론: 과세(쟁점에 관한 처분·원심)를 지지한다
[s32] 원문: "원심의 위와 같은 판단에 상고이유 주장과 같이 배당소득의 과세대상에 관한"

이 판결이 스스로 세운 법리로 증명함: attribution
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s29] 원문: "원고는 홍콩법인의 모든 주식을 자기 또는 타인 명의로 실제 소유하여" -/
  f1 : w.holder = true
  /-- [s13] 원문: "홍콩에 설립된 Gundo Hong Kong Limited와 Gundo International Limited" -/
  f2 : w.payer = some .foreignCorp

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s24] 원문: "위 돈은 원고에게 실질적으로 귀속되었다고 보는 것이 타당하다" -/
  a1 : w.attributed

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : w.attributionSpecial ≠ some true → Dividend w := by
  intro h
  exact ⟨Or.inr hf.f2, Or.inr ⟨hf.f1, ha.a1, h⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    holder := true
    payer := some .foreignCorp
    attributed := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.Dividend.Cases.C2018Du128
