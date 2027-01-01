import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 1992-10-13 선고 92누114 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-10-13_92누114.md` (sha256 `2479b959102a20ce…`).
문장 대장: `docs/cit52/ledger/92누114.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C92Nu114

namespace I1

/-!
## 쟁점 92누114-1 — hold-out(사후 검증)

법원의 결론: 부당행위계산으로 부인한다
[s14] 원문: "조세의 부담을 부당히 감소시킨 경우에 해당한다 할 것이고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s13] 원문: "소외 회사가 원고 회사에 차용금을 변제할 경우 이를원금에 우선 변제충당하기로 약정하여 변제금원을 원금에 먼저 충당하여 왔다면" -/
  f3 : w.form = .other
  /-- [s13] 원문: "원고 회사의 출자자로서" -/
  f4 : ∃ h : Holding, Tie.shareholder h ∈ w.tiesFromTaxpayer

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "원고 회사의 출자자로서 위 법령 소정의 특수관계자의 지위에 있는 소외 주식회사 화성사" -/
  a1 : Related w
  /-- [s13] 원문: "이자 상당액만큼 소외 회사에 이익을 주는 반면 원고 회사로서는 그에 상응하는 손실을 입게 됨이 명백한 경우" -/
  a2 : w.benefitConferred
  /-- [s13] 원문: "원고 회사가 그와 같은 손실을 입을 경제적 합리성을 인정할 수 없으므로" -/
  a3 : ¬ w.rational

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Denied w := by
  refine ⟨ha.a1, ?_, ha.a3⟩
  simp only [TypeMet, hf.f3]
  exact Or.inl ha.a2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    form := .other
    tiesFromTaxpayer := [.shareholder {}]
    benefitConferred := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, ⟨{}, by simp [model]⟩⟩, ⟨Or.inl ⟨.shareholder {}, by simp [model], ?_⟩, ?_, ?_⟩⟩
  · simp [TieQualifies, NotSmall, UnlistedSmallOff, Art2Off, decreeLacks, model, World.base]
  · simp [model]
  · simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C92Nu114
