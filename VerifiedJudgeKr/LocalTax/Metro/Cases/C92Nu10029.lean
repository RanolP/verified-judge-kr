import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 1993-06-11 선고 92누10029 (등록세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1993-06-11_92누10029.md` (sha256 `a38c179e9febe1d0…`).
문장 대장: `docs/metro13/ledger/92누10029.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C92Nu10029

namespace I1

/-!
## 쟁점 92누10029-1 — hold-out(사후 검증)

법원의 결론: 중과하지 않는다
[s19] 원문: "위 전산실이 들어 있는 이 사건 부동산의 취득등기는 등록세 중과의 요건을 갖추지 못하였다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: branch_outward
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "지방세법 제138조 제1항 제3호" -/
  f1 : w.basis = .metroCorp
  /-- [s19] 원문: "이 사건 부동산의 취득등기는 등록세 중과의 요건을 갖추지 못하였다" -/
  f2 : w.tax = .registration
  /-- [s16] 원문: "이 사건 건물 내에 설치된 원고 회사의 전산실" -/
  f3 : w.eventKind = .branch
  /-- [s16] 원문: "본사와는 별도로 사업자등록도 하지 아니하였다면" -/
  f4 : w.branchRegistered = some false
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.decreeBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.decreeAsOf = none
  /-- [s16] 원문: "전산업무를 수행하고 있다고 하더라도 소속 직원의 급여, 시설관리비용을 본사가 직접 지출하는 등 독자적인 회계기능을 갖지 아니하고 대외적인 거래업무도 취급하지 아니할 뿐만 아니라" -/
  f8 : w.officeFacts = some .internalOnly

theorem holding (w : World) (hf : Findings w) : ¬ Heavy w := by
  apply not_heavy_of_not_trigger w hf.f1
  simp only [TriggerMet, hf.f3]
  intro h
  have hs := h.2.1.1
  simp [hf.f8] at hs

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    eventKind := .branch
    branchRegistered := some false
    officeFacts := some .internalOnly }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C92Nu10029
