import VerifiedJudgeKr.Admin.Procedure.Rules

/-!
# 대법원 2013-05-23 선고 2011두25555 (위반 건축물 시정명령 등 취소)

원문: precedent-kr `일반행정/대법원/대법원_2013-05-23_2011두25555.md` (sha256 `84afecb2567ffbfe…`).
문장 대장: `docs/admproc21/ledger/2011두25555.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.Procedure.Cases.C2011Du25555

namespace I1

/-!
## 쟁점 2011두25555-1 — 검증용(사후 검증)

법원의 결론: 사전통지와 의견제출 기회 부여를 모두 어겼다
[s11] 원문: "원심의 위와 같은 판단은 정당한 것으로 수긍할 수 있고"

**미증명** (no_facts): 처분일이 판결문에 없다. 예외 사유에 해당하지 않는다는 원심 판단은 피고가 제21조·제22조의 해석으로 다툰 점에 대한 결론이어서 grounds = []로 받으면 순환이고, 피고가 어떤 사정을 들었는지도 적혀 있지 않다. 청문을 하지 않았다는 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "이 사건 건물을 본래의 용도인 운동시설로 원상복구할 의무를 부과하는 ‘위반건축물 1차 시정명령 및 계고처분’" -/
  f1 : w.act = .command
  /-- [s10] 원문: "피고가 원고에게" -/
  f2 : w.person = .addressee
  /-- [s10] 원문: "위반건축물 1차 시정명령" -/
  f3 : w.subject = .general
  /-- [s10] 원문: "사전통지를 하지 아니하고" -/
  f4 : w.noticed = false
  /-- [s10] 원문: "의견제출의 기회를 주지 아니하였는데" -/
  f5 : w.opinionChance = false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : NoticeLacking w ∧ (w.hearingHeld = false → OpinionLacking w) := by
  have ha : Adverse w := by simp [Adverse, hf.f1]
  refine ⟨⟨ha, Or.inl hf.f2, ?_⟩, fun hh => ⟨ha, Or.inl hf.f2, hf.f5, hh⟩⟩
  intro h; simp [NoticeDone, hf.f4] at h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.Procedure.Cases.C2011Du25555
