import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 2004-07-09 선고 2003두1615 (제2차납세의무자지정처분취소등)

원문: precedent-kr `세무/대법원/대법원_2004-07-09_2003두1615.md` (sha256 `d6318d412a557e68…`).
문장 대장: `docs/nts39/ledger/2003두1615.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C2003Du1615

namespace I1

/-!
## 쟁점 2003두1615-1 — 보정용

법원의 결론: 제2차 납세의무를 진다
[s10] 원문: "원심의 위와 같은 사실인정과 판단은 정당하고"

**미증명** (no_facts): 판결문에 조문 버전을 정할 구절이 없다. '개정되기 전의 것' 표기가 없고, 주된 납세의무의 납부기한·성립일·납부고지일 등 날짜가 하나도 없어 1999~2011년 조문(Y1999, 다목)이 적용된다는 것이 증명되지 않는다(선고일은 쓰지 않는다). 버전을 뺀 나머지 다목 요건은 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [s9] 원문: "주주명부상 소외 회사의 주식 6,000주(12%)를 소유하고 있는" -/
  f2 : w.role = .shareholder
  /-- [s9] 원문: "주주명부상 소외 회사의 주식 6,000주(12%)를 소유하고 있는" -/
  f3 : ({ rel := .self, bp := 1200, status := .registered } : Holder) ∈ w.holders
  /-- [s9] 원문: "원고는 위 소외 1의 배우자로서" -/
  f4 : w.kinOfPrincipal = .spouse

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "그 실질에 있어서도 위 주식에 관한 권리를 실질적으로 행사할 수 있는 과점주주집단의 일원이면서" -/
  a1 : Majority w
  /-- [s9] 원문: "원고의 남편인 소외 1은 소외 회사의 총 발행주식 50,000주 중 62%에 해당하는 32,000주에 관한 권리를 실질적으로 행사하는 자이고" -/
  a2 : w.principalCovered
  /-- [s9] 원문: "그 실질에 있어서도 위 주식에 관한 권리를 실질적으로 행사할 수 있는" -/
  a3 : ¬ w.nominal { rel := .self, bp := 1200, status := .registered }

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : 19981231 ≤ w.primaryDue → w.accrualDate < 20120101 → Obligor39 w := by
  intro h1 h2
  refine .family1999 ?_ ⟨Or.inl hf.f2, ha.a1⟩ (Or.inl hf.f4) ha.a2
  simp only [Y1999, hf.f1]
  exact ⟨h1, h2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    role := .shareholder
    holders := [{ rel := .self, bp := 1200, status := .registered }, { rel := .spouse, bp := 6200 }]
    kinOfPrincipal := .spouse
    principalCovered := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, by simp [model, World.base], rfl⟩, ⟨?_, by simp [model, World.base], by simp [model, World.base]⟩⟩
  refine ⟨model.holders, List.Sublist.refl _, ⟨_, List.mem_cons_self _ _, rfl⟩, ?_, ?_⟩
  · intro h hh
    simp [model, World.base] at hh
    rcases hh with rfl | rfl
    · exact ⟨Or.inr (Or.inl ⟨rfl, by simp [model, World.base]⟩), Or.inl trivial⟩
    · exact ⟨Or.inl rfl, Or.inl trivial⟩
  · exact Or.inl ⟨by simp [Thr51, model, World.base], by simp [model, World.base, bpSum]⟩

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.SecondaryLiability.Cases.C2003Du1615
