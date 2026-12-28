import VerifiedJudgeKr.Admin.MilitaryService.Rules

/-!
# 대법원 2017-09-21 선고 2016도21545 (병역법위반)

원문: precedent-kr `형사/대법원/대법원_2017-09-21_2016도21545.md` (sha256 `a5b2b631e0c0fb66…`).
문장 대장: `docs/mil88/ledger/2016도21545.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MilitaryService.Cases.C2016Do21545

namespace I1

/-!
## 쟁점 2016도21545-1 — 보정용

법원의 결론: (그 부분) 죄가 성립하지 않거나 처벌할 수 없다
[s11] 원문: "소집에 응하지 못한 정당한 이유가 있었다고 봄이 상당하다"

이 판결이 스스로 세운 법리로 증명함: misled
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "사회복무요원 소집 통지서" -/
  f1 : w.service = some .social
  /-- [s10] 원문: "이 사건 소집 통지서를 송달받은 2014. 1. 11." -/
  f2 : w.noticeOn = some 20140111
  /-- [s10] 원문: "소집일시는 2일 뒤인 2014. 1. 13. 14:00 월요일" -/
  f3 : w.enlistOn = some 20140113
  /-- [s10] 원문: "지연입영이 가능한 마지막 날을 2014. 1. 15. 13:00경으로 안내하면서" -/
  f4 : w.toldLastDay = some 20140115
  /-- [s10] 원문: "소집기일 연기신청에 필요한 병사용 진단서를 발급받지 못한 사실" -/
  f5 : w.postponeImpossible = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "지연입영이 가능한 마지막 날을 2014. 1. 15. 13:00경으로 정하여 안내함으로써, 피고인이 병역법 제88조 제1항 제2호에 따라 2014. 1. 16.까지 지연입영이 가능함에도 입영을 포기하거나 소집기일 연기신청을 하지 못하게 되었다고 보이므로" -/
  a1 : w.gaveUpByTold = some true

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Evasion w := by
  refine not_evasion_of_cause w ?_
  refine Or.inr (Or.inr (Or.inl ⟨hf.f5, ha.a1, 20140115, dayNum 20140116, hf.f4, ?_, by decide⟩))
  simp [lastDay, graceDays, hf.f1, hf.f3, dayNum, weekday]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    service := some .social
    noticeOn := some 20140111
    enlistOn := some 20140113
    toldLastDay := some 20140115
    postponeImpossible := some true
    gaveUpByTold := some true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.MilitaryService.Cases.C2016Do21545
