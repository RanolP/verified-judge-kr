import VerifiedJudgeKr.Civil.RehabFiling.Rules

/-!
# 대법원 2000-02-11 선고 99다52312 (물품대금)

원문: precedent-kr `민사/대법원/대법원_2000-02-11_99다52312.md` (sha256 `0e81aa2141f1bc54…`).
문장 대장: `docs/rehab152/ledger/99다52312.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RehabFiling.Cases.C99Da52312

namespace I1

/-!
## 쟁점 99다52312-1 — 검증용(사후 검증)

법원의 결론: 채권 확정 절차(소·수계)가 부적법하거나 이익이 없다
[s15] 원문: "원심의 그와 같은 처리는 정당하고"

**미증명** (vocab_gap): 순환을 피하려고 미증명으로 두었다. 상고이유는 개시 전인 1996. 10. 7. 보전관리인을 상대로 한 수계신청을 적법한 수계신청으로 볼지였고(s17), routeOn을 1997. 8. 29.로 적는 것은 그 신청을 버린다는 판단을 이미 받는 것이다. 수계의 상대방 자격을 나타낼 어휘가 없다. 1997. 8. 29. 신청만 보면 조사기일부터 1월이 지났고 치유도 되지 않는다는 것은 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (11개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "회사정리법" -/
  f1 : w.act = .cra
  /-- [s13] 원문: "1997. 5. 19. 주식회사 건영에 대하여 회사정리절차개시결정이 내려지고" -/
  f2 : w.commence = some 19970519
  /-- [s13] 원문: "소송을 진행해 왔고, 그 후 1997. 5. 19. 주식회사 건영에 대하여 회사정리절차개시결정이 내려지고" -/
  f3 : w.suitPending = some true
  /-- [s9] 원문: "정리회사 관리인 소외 2가 이의를 제기하였다고" -/
  f4 : w.objected = some true
  /-- [s9] 원문: "1997. 7. 16. 실시된 정리회사 주식회사 건영의 정리채권조사기일" -/
  f5 : w.examEnd = some 19970716
  /-- [s13] 원문: "1997. 5. 19. 주식회사 건영에 대하여 회사정리절차개시결정이 내려지고 종전의 보전관리인이던 소외 2가 다시 관리인으로 선임됨에 따라 원고가 이 사건 소로써 청구하고 있던 공사잔대금채권(금 303,431,885원)을 정리채권으로 신고하였다가 같은 해 7월 16일 실시된 정리채권 등의 조사기일에서 관리인 소외 2로부터 이의를 당하자 그로부터 1개월이 경과한 같은 해 8월 29일 이 사건 소송의 상대방을 정리회사 관리인 소외 2로 하는 피고경정신청을 하였으며" -/
  f6 : w.routeOn = some 19970829
  /-- [s13] 원문: "공사잔대금채권" -/
  f7 : w.cause = some .contract
  /-- [s13] 원문: "이 사건 공사잔대금 청구의 소가 법원에 계속중인 1996. 8. 26." -/
  f8 : w.causeBefore = some true
  /-- [판결문 전체] 해당 표기가 없다. -/
  f9 : w.causeOn = none
  /-- [s13] 원문: "공사잔대금채권" -/
  f10 : w.tax = false
  /-- [s9] 원문: "원고가 정리채권으로 신고한 이 사건 공사잔대금채권" -/
  f11 : w.filed = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ InWindow w ∧ ¬ Cured w := by
  refine ⟨?_, ?_⟩
  · simp only [InWindow, hf.f5, hf.f6, WithinMonth]
    rintro ⟨_, h | ⟨h, _⟩⟩ <;> revert h <;> decide
  · simp only [Cured, hf.f5, hf.f6]
    rintro ⟨h, _⟩
    revert h
    decide

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .cra
    commence := some 19970519
    suitPending := some true
    objected := some true
    examEnd := some 19970716
    routeOn := some 19970829
    cause := some .contract
    causeBefore := some true
    causeOn := none
    tax := false
    filed := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.RehabFiling.Cases.C99Da52312
