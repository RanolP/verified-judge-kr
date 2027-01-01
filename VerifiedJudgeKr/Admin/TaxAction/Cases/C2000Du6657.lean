import VerifiedJudgeKr.Admin.TaxAction.Rules

/-!
# 대법원 2002-09-24 선고 2000두6657 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-09-24_2000두6657.md` (sha256 `73b964651c88ec90…`).
문장 대장: `docs/adm19/ledger/2000두6657.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.TaxAction.Ledger.Cases.C2000Du6657

namespace I1

/-!
## 쟁점 2000두6657-1 — 보정용

법원의 결론: 대상이 될 수 없어 소가 부적법하다
[s13] 원문: "감액경정처분에 의하여 감액된 부분에 대한 취소청구는 소의 이익이 없게 되고"

이 판결이 스스로 세운 법리로 증명함: reduction_pending
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "원고가 불복절차를 통하여 이를 다투고 있었던" -/
  f1 : w.disputePending = some true
  /-- [s7] 원문: "원고의 주장을 모두 받아들여" -/
  f2 : w.acceptsClaim = some true
  /-- [s7] 원문: "법인세 6,461,460원(가산세 포함)을 추가로 부과·고지" -/
  f3 : w.first.amount = some 6461460
  /-- [s7] 원문: "이 사건 법인세를 2,844,810원으로 감액경정" -/
  f4 : w.second.amount = some 2844810

theorem holding (w : World) (hf : Findings w) : ReducedPartBarred w := by
  exact ⟨hf.f1, hf.f2, 6461460, 2844810, hf.f3, hf.f4, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    disputePending := some true
    acceptsClaim := some true
    first := { amount := some 6461460 }
    second := { amount := some 2844810 } }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2000두6657-2 — 보정용

법원의 결론: 그 행위(부분)는 항고소송의 대상이 된다
[s13] 원문: "이 사건 취소소송의 대상이 되는 것은 당초처분 중 감액경정처분에 의하여 취소되지 않고 남은 부분"

이 판결이 스스로 세운 법리로 증명함: reduction_pending
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "원고는 이에 불복하여 이 사건 부과처분취소소송을 제기하였고" -/
  f1 : w.act = some (.determination .first)
  /-- [s7] 원문: "(가산세 포함)을 추가로 부과·고지" -/
  f2 : w.first.noticed = some true
  /-- [s7] 원문: "법인세 6,461,460원(가산세 포함)을 추가로 부과·고지" -/
  f3 : w.first.amount = some 6461460
  /-- [s7] 원문: "이 사건 법인세를 2,844,810원으로 감액경정" -/
  f4 : w.second.amount = some 2844810
  /-- [s13] 원문: "원고가 불복절차를 통하여 이를 다투고 있었던" -/
  f5 : w.disputePending = some true
  /-- [s7] 원문: "원고의 주장을 모두 받아들여" -/
  f6 : w.acceptsClaim = some true

theorem holding (w : World) (hf : Findings w) : RemainderReviewable w := by
  exact ⟨hf.f1, hf.f2, hf.f5, hf.f6, .amounts 6461460 2844810 hf.f3 hf.f4 (by decide), 2844810, hf.f4, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some (.determination .first)
    first := { noticed := some true, amount := some 6461460 }
    second := { amount := some 2844810 }
    disputePending := some true
    acceptsClaim := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Admin.TaxAction.Ledger.Cases.C2000Du6657
