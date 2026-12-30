import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 대법원 2017-05-30 선고 2016다34687 (대여금)

원문: precedent-kr `민사/대법원/대법원_2017-05-30_2016다34687.md` (sha256 `3e77a9e106b82ce1…`).
문장 대장: `docs/corpnull429/ledger/2016다34687.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C2016Da34687

namespace I1

/-!
## 쟁점 2016다34687-1 — 검증용(사후 검증)

법원의 결론: 소멸시효가 완성되었다
[s29] 원문: "원심의 판단은 위 법리에 비추어 정당하다."

**미증명** (no_facts): 피고에 대한 관계에서 시효의 중단·정지가 없었다고 인정한 구절이 없다(interrupted = some false). 판결문은 분할 전 회사에 대한 소의 중단 효과가 상대회사에 미치지 않는다는 법리만 말한다. 소를 냈을 때 시효기간이 이미 지났다는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s25] 원문: "이 사건 지급보증 대출은 2009. 1. 21. 변제기에 도달하였다" -/
  f1 : w.prescStart = some 20090121
  /-- [s27] 원문: "이 사건 소는 위 각 소멸시효 완성 이후인 2014. 6. 2. 제기되었음이 기록상 명백하므로" -/
  f2 : w.suitOn = some 20140602

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s26] 원문: "이 사건 각 채무는 상사채무로서 5년의 소멸시효 기간이 적용되므로" -/
  a1 : w.prescYears = some 5

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ∃ s p u, RunsFrom w s p ∧ w.suitOn = some u ∧ PastPeriod s u (12 * p) := by
  exact ⟨_, _, _, Or.inr ⟨hf.f1, ha.a1⟩, hf.f2, by decide⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    prescStart := some 20090121
    suitOn := some 20140602
    prescYears := some 5 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CorpNullity.Cases.C2016Da34687
