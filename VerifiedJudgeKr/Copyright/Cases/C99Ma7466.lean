import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2000-06-13 선고 99마7466 (저작권침해금지가처분)

원문: precedent-kr `민사/대법원/대법원_2000-06-13_99마7466.md` (sha256 `b61f2df2872d6856…`).
문장 대장: `docs/copyright/ledger/99마7466.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C99Ma7466

namespace I1

/-!
## 쟁점 99마7466-1 — 보정용

법원의 결론: 침해 아님(무죄·책임 부정 방향)
[s9] 원문: "저작재산권(복제권)자로서의 지위를 회복하는 것은 아니라고 판단하여 원결정을 유지한 원심의 조치는 정당하고"

**미증명** (no_facts): 이용권 유보의 요건(s8) 가운데 공사 중단 시의 중대한 사회적·경제적 손실과 완성 부분이 건축주에게 이익이라는 점이 없다. 지급액(약 2억 5,835만 원/4억 5,459만 원)과 골조공사 진행은 적혀 있으나 "상당 부분"·"상당한 정도"라는 평가는 판결문에 없다. 빠진 사실: 공사 중단 시의 중대한 사회적·경제적 손실과 완성 부분이 건축주에게 이익이라는 사정.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "1997. 12. 1.까지 위 아파트의 신축공사에 필요한 설계도서를 작성하여 피신청인에게 교부하였고" -/
  f1 : w.designsDelivered

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    designsDelivered := True }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 99마7466-2 — 보정용

법원의 결론: 공표 동의 철회 불가
[s13] 원문: "그 동의를 철회할 수 없다는 취지로 보여지고"

이 판결이 스스로 세운 법리로 증명함: publish_consent_irrevocable
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "신청인이 작성한 모든 설계도와 참고서류에 대한 소유권 및 모든 권리는 피신청인에게 귀속시키기로 하는" -/
  f1 : w.rightsAssignedBeforePublication

theorem holding (w : World) (hf : Findings w) : ConsentNotRevocable w := by
  exact .assignedUnpublished hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    rightsAssignedBeforePublication := True }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Copyright.Ledger.Cases.C99Ma7466
