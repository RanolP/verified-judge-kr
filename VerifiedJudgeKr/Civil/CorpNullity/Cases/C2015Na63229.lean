import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 서울중앙지방법원 2016-06-29 선고 2015나63229 (대여금)

원문: precedent-kr `민사/하급심/서울중앙지방법원_2016-06-29_2015나63229.md` (sha256 `0ccbe7ead3846400…`).
문장 대장: `docs/corpnull429/ledger/2015나63229.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C2015Na63229

namespace I1

/-!
## 쟁점 2015나63229-1 — hold-out(사후 검증)

법원의 결론: 소멸시효가 완성되었다
[s42] 원문: "이 사건 각 채권은 모두 시효로 소멸하였다"

**미증명** (no_facts): 순환: Prescribed에는 중단·정지가 없었다는 전제(interrupted = some false)가 필요하다. 원고는 2014. 3. 10.경의 최고로 중단되었다고 다투었고 법원은 시효가 이미 완성된 뒤라 효력이 없다고 배척했다(s45). 다툰 점에 대한 결론이고, 그 밖에 중단이 없었다는 구절도 없다. 기산점부터 기간이 지난 뒤에 소를 냈다는 것까지만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s42] 원문: "이 사건 지급보증 대출은 2009. 1. 21. 변제기에 도달하였는바" -/
  f1 : w.prescStart = some 20090121
  /-- [s42] 원문: "2014. 6. 2. 제기되었음이 기록상 명백하므로" -/
  f3 : w.suitOn = some 20140602
  /-- [s33] 원문: "피고는 2009. 12. 30. 분할합병 등기를 마쳤다" -/
  f4 : w.splitOn = some 20091230

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s42] 원문: "이 사건 지급보증 대출은 2009. 1. 21. 변제기에 도달하였는바, 이 사건 대출 채권의 소멸시효는 2013. 12. 29., 이 사건 지급보증 대출 채권의 소멸시효는 2014. 1. 21." -/
  a1 : w.prescYears = some 5

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ∃ s p u, RunsFrom w s p ∧ w.suitOn = some u ∧ PastPeriod s u (12 * p) := by
  exact ⟨_, _, _, Or.inr ⟨hf.f1, ha.a1⟩, hf.f3, by decide⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    prescStart := some 20090121
    suitOn := some 20140602
    splitOn := some 20091230
    prescYears := some 5 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CorpNullity.Cases.C2015Na63229
