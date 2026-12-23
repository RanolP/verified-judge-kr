import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1998-03-24 선고 95누15704 (제2차납세의무자지정처분취소)

원문: precedent-kr `세무/대법원/대법원_1998-03-24_95누15704.md` (sha256 `94b3e73e789c50da…`).
문장 대장: `docs/nts39/ledger/95누15704.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C95Nu15704

namespace I1

/-!
## 쟁점 95누15704-1 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 진다
[s7] 원문: "원고가 부담한 제2차 납세의무는 양수한 재산 가액의 범위 내이므로, 원심이 이 사건 납부고지처분이 적법하다고 판단한 것은 결과에 있어 정당하고"

**미증명** (rule_gap): (1) 이 쟁점에서 법원이 판단한 것은 사업양수인의 책임이 양수한 재산의 가액(74,992,436원)을 한도로 하고 고지세액(43,838,110원)이 그 범위 안이라는 액수 문제인데, 규칙에는 한도가 없다. (2) 법률 제4672호 전 제41조에 대한 규칙(Timing41의 Pre1993 가지)은 양도·양수 당시 이미 양도인에게 '부과'된 국세(assessDate)만 인정하는데, 이 사건 본세는 양도·양수 전에 양도인의 자진신고로 확정된 것이라고만 인정되어(부과일 구절 없음) 시기 요건이 증명되지 않는다. (3) 포괄적 승계(comprehensive)와 그 사업에 관한 국세(taxOfBusiness)라는 판단 구절도 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "구 국세기본법(1993. 12. 31. 법률 제4672호로 개정되기 전의 것) 제41조" -/
  f1 : w.lawBefore = some 4672
  /-- [s9] 원문: "양도인의 자진신고에 의하여 이미 확정된 것이어서" -/
  f2 : w.taxKind = .selfReturned
  /-- [s9] 원문: "사업의 양도·양수 전에 양도인의 자진신고에 의하여 이미 확정된 것이어서" -/
  f3 : ∃ d, w.returnDate = some d ∧ d < w.transferDate

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4672
    taxKind := .selfReturned
    returnDate := some 19930425
    transferDate := 19930601 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.SecondaryLiability.Cases.C95Nu15704
