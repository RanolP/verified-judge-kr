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

이 판결이 스스로 세운 법리로 증명함: transferee_asset_cap
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "구 국세기본법(1993. 12. 31. 법률 제4672호로 개정되기 전의 것) 제41조" -/
  f1 : w.lawBefore = some 4672
  /-- [s9] 원문: "양도인의 자진신고에 의하여 이미 확정된 것이어서" -/
  f2 : w.taxKind = .selfReturned
  /-- [s9] 원문: "사업의 양도·양수 전에 양도인의 자진신고에 의하여 이미 확정된 것이어서" -/
  f3 : ∃ d, w.returnDate = some d ∧ d < w.transferDate
  /-- [s7] 원문: "원고가 이 사건 사업의 양수로 인하여 취득한 재산의 가액이 금 74,992,436원이고" -/
  f4 : w.assetValue = some 74992436
  /-- [s7] 원문: "원고에게 납부고지된 세금이 금 43,838,110원이라면" -/
  f5 : w.noticedTax = some 43838110

theorem holding (w : World) (hf : Findings w) : WithinAssets41 w := by
  exact ⟨74992436, 43838110, hf.f4, hf.f5, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4672
    taxKind := .selfReturned
    returnDate := some 19930425
    transferDate := 19930601
    assetValue := some 74992436
    noticedTax := some 43838110 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.SecondaryLiability.Cases.C95Nu15704
