import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 인천지방법원 1986-02-14 선고 85고합444 (특정경제범죄가중처벌등에관한법률위반피고사건)

원문: precedent-kr `형사/하급심/인천지방법원_1986-02-14_85고합444.md` (sha256 `e953660e5b25b80c…`).
문장 대장: `docs/agg3/ledger/85고합444.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C85GoHap444

namespace I1

/-!
## 쟁점 85고합444-1 — hold-out(사후 검증)

법원의 결론: 가중처벌 조항에 해당한다
[s49] 원문: "특정경제범죄가중처벌등에 관한 법률 제3조 제1항 제2호"

**미증명** (no_facts): 이 판결이 사실심의 마지막 판결이라 원심 선고일(lowerOn)이 없고 이 판결의 선고일도 문장에 없다. 1990. 12. 31. 개정법이 이 액수에 더 가벼워서, 재판이 그 전에 끝났다는 사실 없이는 적용할 시행본(Applies)이 서지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s49] 원문: "특정경제범죄가중처벌등에 관한 법률 제3조 제1항" -/
  f1 : w.law = .property
  /-- [m1] 원문: "형법 제355조 제2항" -/
  f2 : w.base = some .breach
  /-- [s36] 원문: "그 차액 금 3,731,824,200원의 손해를 가하고" -/
  f3 : w.acts = [⟨.cash 3731824200, .self, none, none, none⟩]
  /-- [s36] 원문: "위 학교법인에게 그 차액 금 3,731,824,200원의 손해를 가하고" -/
  f4 : w.exhaustive = true
  /-- [s29] 원문: "본건 부동산에 대하여 총 대금 1,464,335,800원에 매매계약을 체결하고" -/
  f5 : w.multi = some false
  /-- [s34] 원문: "매매계약을 체결한 후 같은해 4.1.까지" -/
  f6 : w.endedOn = some 19850401
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.lowerOn = none
  /-- [s36] 원문: "위 학교법인에게 그 차액 금 3,731,824,200원의 손해를 가하고" -/
  f8 : w.victimsDiffer = some false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s46] 원문: "판시 사실은 모두 그 증명이 있다" -/
  a1 : w.baseCrime

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.baseCrime ∧ Covered w ∧ AmountIs w 3731824200 ∧ ∃ e b, w.endedOn = some e ∧ lightest w.law e e 3731824200 = some b ∧ b.num = 2 := by
  refine ⟨ha.a1, by simp [Covered, hf.f1, hf.f2], ⟨hf.f4, ?_⟩, 19850401, ?_⟩
  · simp only [hf.f1]
    exact ⟨Or.inl ⟨hf.f5, by rw [hf.f8]; intro _ h; cases h⟩, Or.inr (Or.inl hf.f5), by simp [countedActs, hf.f1, hf.f3, sumActs, Gain.value]⟩
  · rw [hf.f1]
    exact ⟨_, hf.f6, rfl, rfl⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .breach
    acts := [⟨.cash 3731824200, .self, none, none, none⟩]
    exhaustive := true
    multi := some false
    endedOn := some 19850401
    baseCrime := True
    victimsDiffer := some false }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.AmountTier.Cases.C85GoHap444
