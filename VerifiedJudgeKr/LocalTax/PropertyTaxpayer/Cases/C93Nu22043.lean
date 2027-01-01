import VerifiedJudgeKr.LocalTax.PropertyTaxpayer.Rules

/-!
# 대법원 1994-11-11 선고 93누22043 (재산세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1994-11-11_93누22043.md` (sha256 `457ff5ee039d77fc…`).
문장 대장: `docs/prop107/ledger/93누22043.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.PropertyTaxpayer.Cases.C93Nu22043

namespace I1

/-!
## 쟁점 93누22043-1 — hold-out(사후 검증)

법원의 결론: 지목된 사람이 납세의무자다(파기환송은 그 방향)
[s12] 원문: "과세대장상 소유자인 원고가 재산세 납세의무를 부담하여야 하고"

이 판결이 스스로 세운 법리로 증명함: paid_means_transfer
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "1991.5.1. 현재" -/
  f1 : w.taxDate = 19910501
  /-- [s8] 원문: "아파트 5개동 530세대를 건설하여 1989.11. 1차분 470세대를, 1990.5. 2차분 60세대를 전부 분양한" -/
  f2 : w.holding = some .seller
  /-- [s8] 원문: "분양시 잔금은 입주예정일에 지급받되 주택구입자금 융자금을 잔금의 일부로 대체하기로 약정한" -/
  f3 : w.loanPartOfPrice = some true
  /-- [s8] 원문: "입주자들의 하자보수요구가 이행된 이후인 같은 해 5.29.부터 442세대가 원고에게 은행융자신청서류를 교부하여 주택건설자금 대출금이 주택구입자금 대출금으로 대환조치된" -/
  f4 : w.loanPartPaidFrom = some 19910529

theorem holding (w : World) (hf : Findings w) : Liable w := by
  exact Or.inl ⟨Or.inl (by rw [hf.f1]; decide), ActualOwner.unpaidSeller hf.f2 hf.f3 19910529 hf.f4 (by rw [hf.f1]; decide)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxDate := 19910501
    holding := some .seller
    loanPartOfPrice := some true
    loanPartPaidFrom := some 19910529 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.PropertyTaxpayer.Cases.C93Nu22043
