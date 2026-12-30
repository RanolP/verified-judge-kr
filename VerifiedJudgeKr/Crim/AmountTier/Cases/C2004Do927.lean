import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 대법원 2004-04-28 선고 2004도927 (특정경제범죄가중처벌등에관한법률위반(사기)·특정경제범죄가중처벌등에관한법률위반(배임)·유가증권위조·위조유가증권행사·사문서위조·위조사문서행사·상호신용금고법위반)

원문: precedent-kr `형사/대법원/대법원_2004-04-28_2004도927.md` (sha256 `cf9520362a289158…`).
문장 대장: `docs/agg3/ledger/2004도927.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C2004Do927

namespace I1

/-!
## 쟁점 2004도927-1 — 보정용

법원의 결론: 가중처벌 조항에 해당한다
[s8] 원문: "특정경제범죄가중처벌등에관한법률위반(배임)의 범죄사실을 유죄로 인정한 제1심판결을 그대로 유지한 조치는 옳고"

**미증명** (no_facts): 2001. 12. 31.자 7억 7,600만 원 말고 다른 배임적 대출의 액수·날짜와 합계, 그 대출들이 하나의 죄인지 여러 죄인지, 적용한 호를 말하는 구절이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "특정경제범죄가중처벌등에관한법률위반(배임)의 범죄사실" -/
  f1 : w.law = .property
  /-- [s9] 원문: "공소외 1, 공소외 2, 공소외 3, 공소외 4에 대한 배임적 대출행위" -/
  f2 : w.base = some .breach
  /-- [s8] 원문: "2001. 12. 31.자 7억 7,600만 원 대출행위를 포함한" -/
  f3 : ∃ a ∈ w.acts, a.gain = .cash 776000000 ∧ a.on = some 20011231
  /-- [s4] 원문: "서울고법 2004. 1. 27. 선고" -/
  f4 : w.lowerOn = some 20040127

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "범죄사실을 유죄로 인정한 제1심판결을 그대로 유지한 조치는 옳고" -/
  a1 : w.baseCrime

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.baseCrime ∧ Covered w ∧ ∃ a ∈ w.acts, a.on = some 20011231 ∧ (lightest w.law 20011231 20040127 a.gain.value).map (·.num) = some 2 := by
  obtain ⟨a, hm, hg, ho⟩ := hf.f3
  refine ⟨ha.a1, by simp [Covered, hf.f1, hf.f2], a, hm, ho, ?_⟩
  rw [hf.f1, hg]
  decide

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    base := some .breach
    acts := [⟨.cash 776000000, .self, some 20011231, none, none⟩]
    lowerOn := some 20040127
    baseCrime := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.AmountTier.Cases.C2004Do927
