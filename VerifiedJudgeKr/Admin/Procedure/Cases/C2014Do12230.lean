import VerifiedJudgeKr.Admin.Procedure.Rules

/-!
# 대법원 2017-09-21 선고 2014도12230 (개발제한구역의지정및관리에관한특별조치법위반)

원문: precedent-kr `형사/대법원/대법원_2017-09-21_2014도12230.md` (sha256 `6b3e40daf3b7cc63…`).
문장 대장: `docs/admproc21/ledger/2014도12230.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.Procedure.Cases.C2014Do12230

namespace I1

/-!
## 쟁점 2014도12230-1 — 검증용(사후 검증)

법원의 결론: 사전통지와 의견제출 기회 부여를 모두 어겼다
[s13] 원문: "원심의 판단은 앞에서 본 법리에 기초한 것으로 볼 수 있고"

**미증명** (no_facts): 예외 사유의 주장·증명이 있었는지 말하는 구절이 없고(원심의 이유는 "판시와 같은 이유로"로 줄여 적혔다) 청문을 하지 않았다는 구절도 없다. 그래서 grounds와 hearingHeld를 적지 않았고 적용 범위와 예외 부재를 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "무단 벌채한 죽목을 2013. 4. 24.까지 원상복구하라는 취지의 시정명령" -/
  f1 : w.act = .command
  /-- [s11] 원문: "피고인에게 무단 벌채한 죽목을 2013. 4. 24.까지 원상복구하라는 취지의 시정명령" -/
  f2 : w.person = .addressee
  /-- [s11] 원문: "무단 벌채한 죽목을 2013. 4. 24.까지 원상복구하라는 취지의 시정명령" -/
  f3 : w.subject = .general
  /-- [s11] 원문: "김해시장이 2013. 4. 10." -/
  f4 : w.dispDate = 20130410
  /-- [s11] 원문: "사전통지나 의견제출의 기회를 제공하였다는 증거가 없어" -/
  f5 : w.noticed = false
  /-- [s11] 원문: "사전통지나 의견제출의 기회를 제공하였다는 증거가 없어" -/
  f6 : w.opinionChance = false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : NoticeLacking w ∧ ¬ ExcludedSubject w := by
  refine ⟨⟨by simp [Adverse, hf.f1], Or.inl hf.f2, ?_⟩, by simp [ExcludedSubject, hf.f3]⟩
  intro h; simp [NoticeDone, hf.f5] at h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .command
    dispDate := 20130410 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.Procedure.Cases.C2014Do12230
