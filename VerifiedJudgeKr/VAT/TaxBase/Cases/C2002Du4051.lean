import VerifiedJudgeKr.VAT.TaxBase.Rules

/-!
# 대법원 2003-09-05 선고 2002두4051 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2003-09-05_2002두4051.md` (sha256 `2d0c6119446710cd…`).
문장 대장: `docs/vat29/ledger/2002두4051.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.TaxBase.Cases.C2002Du4051

namespace I4

/-!
## 쟁점 2002두4051-4 — 보정용

법원의 결론: 그 산정 방법은 적법하다
[s21] 원문: "공사비 총액을 기준으로 하여 과세표준을 산정한 데에 어떠한 위법이 있다고도 할 수 없으므로"

이 판결이 스스로 세운 법리로 증명함: reclamationIsSupply
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "3회사가 사업면허를 받아 공동으로 매립공사를 시행한 것으로, 그 공사 준공 후 정리 회사 등 3회사는 각자 자신이 부담하고 정산한 공사비의 비율에 상응하여 이 사건 매립지 일부의 소유권을 각 취득한 사실" -/
  f1 : w.setting = .reclaimedLand
  /-- [s20] 원문: "매립지의 가액이 아니라 이 사건 매립공사에 소요된 공사비 총액을 기초로 하여 산정" -/
  f2 : w.basis = .constructionCostOfSupplied

theorem holding (w : World) (hf : Findings w) : MethodAllowed w := by
  simp [MethodAllowed, NonMoneyMethod, hf.f1, hf.f2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    setting := .reclaimedLand
    basis := .constructionCostOfSupplied }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.VAT.TaxBase.Cases.C2002Du4051
