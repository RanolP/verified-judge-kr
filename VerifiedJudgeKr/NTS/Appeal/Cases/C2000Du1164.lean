import VerifiedJudgeKr.NTS.Appeal.Rules

/-!
# 대법원 2000-07-04 선고 2000두1164 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2000-07-04_2000두1164.md` (sha256 `2fa56a126f1cd6b8…`).
문장 대장: `docs/nts55/ledger/2000두1164.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Appeal.Cases.C2000Du1164

namespace I1

/-!
## 쟁점 2000두1164-1 — 보정용

법원의 결론: 전심 요건의 흠 또는 기간 도과로 부적법하다
[s12] 원문: "이 사건 소 역시 적법한 전심절차를 거치지 아니한 것으로서 부적법하다고 하지 않을 수 없다"

이 판결이 스스로 세운 법리로 증명함: customary_receipt, delegated_receipt, late_claim, notice_basis
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "양도소득세를 부과하기로 하는 내용의 이 사건 처분을 하고" -/
  f1 : w.tax = .national
  /-- [s12] 원문: "아파트 경비원인 소외 2가 우편집배원으로부터 이 사건 처분의 납세고지서를 수령한 1997. 1. 23." -/
  f2 : w.dispHanded = some 19970123
  /-- [s12] 원문: "같은 해 3월 25일 제기된 원고의 이 사건 처분에 대한 이의신청" -/
  f3 : (w.claim .objection).made = true
  /-- [s12] 원문: "같은 해 3월 25일 제기된 원고의 이 사건 처분에 대한 이의신청" -/
  f4 : (w.claim .objection).filed = some 19970325
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.holidays = none
  /-- [s12] 원문: "일반우편물이나 등기우편물 등 특수우편물이 배달되는 경우 관례적으로 아파트 경비원이 이를 수령하여 거주자에게 전달하여 왔고" -/
  f6 : w.customaryReceipt = true
  /-- [s12] 원문: "원고를 비롯한 아파트 주민들이 평소 이러한 특수우편물 배달방법에 관하여 아무런 이의도 제기한 바 없었다" -/
  f7 : w.noObjection = true

theorem holding (w : World) (hf : Findings w) : Unlawful w := by
  refine unlawful_of_notExhausted w (notExhausted_of_late w .objection hf.f1 hf.f3
    ⟨19970123, 19970325, hf.f4, .disp _ rfl (noticed_custom w hf.f2 hf.f6 hf.f7), ?_⟩)
  simp only [ClaimWithin, World.hol, hf.f5]
  decide

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispHanded := some 19970123
    claim := fun s => match s with
      | .objection => { made := true, filed := some 19970325 }
      | _ => {}
    customaryReceipt := true
    noObjection := true }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Appeal.Cases.C2000Du1164
