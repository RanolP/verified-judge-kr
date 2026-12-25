import VerifiedJudgeKr.VAT.Taxpayer.Rules

/-!
# 대법원 2000-12-26 선고 99두6071 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2000-12-26_99두6071.md` (sha256 `ae800596ea1a5776…`).
문장 대장: `docs/vat3/ledger/99두6071.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Taxpayer.Cases.C99Du6071

namespace I1

/-!
## 쟁점 99두6071-1 — 보정용

법원의 결론: 납세의무자(사업자) 해당 여부에 관한 처분의 전제가 맞다
[s7] 원문: "원고가 단기간에 11회에 걸쳐 위 각 부동산을 매도한 것은 전체적으로 보아 부동산매매업을 영위한 사업자로서 재화를 공급한 것으로 보기에 충분하고"

**미증명** (rule_gap): 11회 매도는 있으나 사업상의 목적 인정이 없고(슈퍼마켓 경영 목적 취득), 두 과세기간 중 어느 쪽에 취득과 2회 이상 판매가 함께 있는지 판결이 적지 않았다(취득은 1992. 7. 31.). 법원은 시행규칙이 아니라 제반 사정에 따른 계속·반복성으로 판단했고 그 판단이 곧 결론이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "1992. 8. 24.부터 1993. 5. 21.까지 약 9개월 동안 11회에 걸쳐 각 타인에게 매도하였다" -/
  f1 : w.supplier = some .subject
  /-- [s7] 원문: "아파트 단지 내의 이 사건 상가 404.65㎡를 금 407,000,000원에 분양받아" -/
  f2 : w.realEstate = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    supplier := some .subject
    realEstate := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Taxpayer.Cases.C99Du6071
