import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 2013-01-10 선고 2012도13999 (폭력행위등처벌에관한법률위반(집단·흉기등상해)·폭력행위등처벌에관한법률위반(공동상해)·폭력행위등처벌에관한법률위반(공동협박)·사행행위등규제및처벌특례법위반·범인도피교사·범인도피)

원문: precedent-kr `형사/대법원/대법원_2013-01-10_2012도13999.md` (sha256 `81aface586ec7773…`).
문장 대장: `docs/confisc48/ledger/2012도13999.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C2012Do13999

namespace I1

/-!
## 쟁점 2012도13999-1 — 검증용(사후 검증)

법원의 결론: 명한 추징액이 옳다
[s18] 원문: "원심의 위와 같은 조치는 정당한 것으로 수긍이 되고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "범죄수익은닉의 규제 및 처벌 등에 관한 법률 제2조, 제8조, 제9조, 제10조" -/
  f1 : w.basis = .poca
  /-- [s17] 원문: "피고인 1와 공소외 4 사이에 실제로 분배된 금원을 확정할 수 없다고 보아" -/
  f2 : w.split = some (.unknown 2)
  /-- [s17] 원문: "위 6억여 원을 평등하게 나눈 금액을 피고인 1에게 추징하였다" -/
  f3 : ∃ a t : Won, w.total = some t ∧ w.ordered = some a ∧ a * 2 = t
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.passed = none

theorem holding (w : World) (hf : Findings w) : AmountRight w := by
  obtain ⟨a, t, ht, ho, he⟩ := hf.f3
  exact ⟨a, ho, t, ht, by simp [hf.f1, hf.f2, hf.f4, he]⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .poca
    split := some (.unknown 2)
    total := some 600000000
    ordered := some 300000000 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.Confiscation.Cases.C2012Do13999
