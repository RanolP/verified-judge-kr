import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 부산고등법원 2020-09-07 선고 2020노52 (특정경제범죄가중처벌등에관한법률위반(배임)(피고인1에대하여예비적죄명:배임수재)·특정경제범죄가중처벌등에관한법률위반(횡령)·공갈미수·조세범처벌법위반)

원문: precedent-kr `형사/하급심/부산고등법원_2020-09-07_2020노52.md` (sha256 `ec81b81f8ec33b4e…`).
문장 대장: `docs/agg3/ledger/2020노52.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C2020No52

namespace I1

/-!
## 쟁점 2020노52-1 — 검증용(사후 검증)

법원의 결론: 가중처벌 조항에 해당한다
[s204] 원문: "제3조 제1항 제2호, 형법 제355조 제2항, 제30조(피해자 공소외 1, 공소외 5에 대한 각 5억 원 이상 50억 원 미만 배임의 점)"

**미증명** (no_facts): 두 피해자에 대한 배임죄를 각각 제2호로 처단했는데 피해자별 이득액을 말한 구절이 없고 합계 22억 1,100만 원만 있다. "각 5억 원 이상 50억 원 미만"(s204)은 결론 자체라 전제로 받지 않는다. 피해법익이 같다고 볼 사정이 없다는 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s204] 원문: "각 구 특정경제범죄 가중처벌 등에 관한 법률(2016. 1. 6. 법률 제13719호로 개정되기 전의 것) 제3조 제1항 제2호" -/
  f1 : w.law = .property
  /-- [s204] 원문: "형법 제355조 제2항, 제30조" -/
  f2 : w.base = some .breach
  /-- [s227] 원문: "22억 1,100만 원을 가로채었다" -/
  f3 : w.acts = [⟨.cash 2211000000, .self, none, none, none⟩]
  /-- [s227] 원문: "피해자 공소외 1, 공소외 5의 수임자로서" -/
  f4 : w.victimsDiffer = some true
  /-- [s206] 원문: "형법 제40조, 제50조[피해자 공소외 1, 공소외 5에 대한 각 특정경제범죄 가중처벌 등에 관한 법률 위반(배임)죄 상호 간]" -/
  f5 : w.multi = some false
  /-- [s204] 원문: "구 특정경제범죄 가중처벌 등에 관한 법률(2016. 1. 6. 법률 제13719호로 개정되기 전의 것)" -/
  f6 : w.citedOldBefore = some 20160106
  /-- [s5] 원문: "부산지법 2020. 1. 10. 선고" -/
  f7 : w.lowerOn = some 20200110

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s80] 원문: "원심의 판단은 정당하고" -/
  a1 : w.baseCrime

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.baseCrime ∧ Covered w ∧ (¬ w.sharedInterest → Separate w) ∧ (lightest w.law 20160105 20160105 (sumActs w.acts)).map (·.num) = some 2 := by
  refine ⟨ha.a1, by simp [Covered, hf.f1, hf.f2], ?_, by rw [hf.f1, hf.f3]; decide⟩
  intro h
  exact Or.inl ⟨hf.f1, ⟨.breach, hf.f2, by decide⟩, hf.f4, Or.inr hf.f5, h⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    base := some .breach
    acts := [⟨.cash 2211000000, .self, none, none, none⟩]
    victimsDiffer := some true
    multi := some false
    citedOldBefore := some 20160106
    lowerOn := some 20200110
    baseCrime := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.AmountTier.Cases.C2020No52
