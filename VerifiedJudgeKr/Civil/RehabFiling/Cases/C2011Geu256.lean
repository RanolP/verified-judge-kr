import VerifiedJudgeKr.Civil.RehabFiling.Rules

/-!
# 대법원 2012-02-13 선고 2011그256 (회생)

원문: precedent-kr `민사/대법원/대법원_2012-02-13_2011그256.md` (sha256 `06b2b80044da3299…`).
문장 대장: `docs/rehab152/ledger/2011그256.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RehabFiling.Cases.C2011Geu256

namespace I1

/-!
## 쟁점 2011그256-1 — 보정용

법원의 결론: 실권되지 않았다
[s13] 원문: "특별항고인 주장의 회생채권은 위 회생계획 인가결정에 의하여 실권되었다고 볼 수 없고"

이 판결이 스스로 세운 법리로 증명함: due_process, knew_contested
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (10개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "채무자 회사는 2010. 7. 8. 서울중앙지방법원 2010회합81호로 회생절차 개시신청을 하였는데" -/
  f1 : w.act = .drba
  /-- [s10] 원문: "2010. 7. 8. 서울중앙지방법원 2010회합81호로 회생절차 개시신청을 하였는데" -/
  f2 : w.petition = some 20100708
  /-- [s10] 원문: "2010. 8. 6. 위 회생절차의 개시결정이 내려졌으나" -/
  f3 : w.commence = some 20100806
  /-- [s11] 원문: "회생채권자 목록을 원심법원에 제출하면서 특별항고인 및 그가 주장하는 채권은 그 목록에 기재하지 아니한 사실" -/
  f4 : w.listed = some false
  /-- [s11] 원문: "특별항고인은 2011. 6. 15. 회생계획안 심리를 위한 관계인집회의 종료에 이르기까지" -/
  f5 : w.hearingEnd = some 20110615
  /-- [s11] 원문: "같은 날 회생계획이 인가되었으나" -/
  f6 : w.confirmed = some true
  /-- [s11] 원문: "특별항고인은 2011. 8. 22.에야 위 회생채권을 원심법원에 신고하였으나" -/
  f7 : w.filedOn = some 20110822
  /-- [s12] 원문: "특별항고인은 위 공고 이외에 회생절차에 관한 개별적인 송달이나 통지를 받지 못하여 회생절차에 관하여 알지 못하였다고 할 것이고" -/
  f8 : w.unaware = some true
  /-- [s11] 원문: "채무자의 대표이사인 신청외인은 위 회생절차의 관리인으로 선임되었는데" -/
  f9 : w.managerSelf = some true
  /-- [s10] 원문: "당시 이미 특별항고인은 채무자에 대하여 제주지방법원 2009가합2473호로 공사계약과 관련한 4억 원 상당의 손해배상청구권을 주장하며 소를 제기하여 그 소송이 계속 중이었던 사실" -/
  f10 : w.claimContested = some true

theorem holding (w : World) (hf : Findings w) : ¬ Forfeited w := by
  exact not_forfeited_of_dueProcess w ⟨hf.f1, hf.f8, Or.inr ⟨hf.f9, hf.f10⟩, hf.f4⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .drba
    petition := some 20100708
    commence := some 20100806
    listed := some false
    hearingEnd := some 20110615
    confirmed := some true
    filedOn := some 20110822
    unaware := some true
    managerSelf := some true
    claimContested := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2011그256-2 — 보정용

법원의 결론: 추후 보완신고를 받아들여야 한다
[s13] 원문: "특별항고인은 회생계획안 심리를 위한 관계인집회 종료 여부와 관계없이 그에 관하여 적법하게 신고를 보완할 수 있다고 할 것이다"

**미증명** (no_facts): 절차를 안 날부터 1월 안에 신고했다는 요건의 구절이 없다. 판결은 신고일(2011. 8. 22.)만 적고 특별항고인이 절차를 안 날을 적지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "채무자 회사는 2010. 7. 8. 서울중앙지방법원 2010회합81호로 회생절차 개시신청을 하였는데" -/
  f1 : w.act = .drba
  /-- [s10] 원문: "2010. 7. 8. 서울중앙지방법원 2010회합81호로 회생절차 개시신청을 하였는데" -/
  f2 : w.petition = some 20100708
  /-- [s10] 원문: "2010. 8. 6. 위 회생절차의 개시결정이 내려졌으나" -/
  f3 : w.commence = some 20100806
  /-- [s11] 원문: "회생채권자 목록을 원심법원에 제출하면서 특별항고인 및 그가 주장하는 채권은 그 목록에 기재하지 아니한 사실" -/
  f4 : w.listed = some false
  /-- [s11] 원문: "특별항고인은 2011. 6. 15. 회생계획안 심리를 위한 관계인집회의 종료에 이르기까지" -/
  f5 : w.hearingEnd = some 20110615
  /-- [s11] 원문: "같은 날 회생계획이 인가되었으나" -/
  f6 : w.confirmed = some true
  /-- [s11] 원문: "특별항고인은 2011. 8. 22.에야 위 회생채권을 원심법원에 신고하였으나" -/
  f7 : w.filedOn = some 20110822
  /-- [s12] 원문: "특별항고인은 위 공고 이외에 회생절차에 관한 개별적인 송달이나 통지를 받지 못하여 회생절차에 관하여 알지 못하였다고 할 것이고" -/
  f8 : w.unaware = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "특별항고인 주장의 회생채권에 관하여 충분히 알았거나 이를 쉽게 알 수 있었다고 할 것임에도" -/
  a1 : w.trusteeKnew

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : DueProcess w := by
  exact ⟨hf.f1, hf.f8, Or.inl ha.a1, hf.f4⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .drba
    petition := some 20100708
    commence := some 20100806
    listed := some false
    hearingEnd := some 20110615
    confirmed := some true
    filedOn := some 20110822
    unaware := some true
    trusteeKnew := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.RehabFiling.Cases.C2011Geu256
