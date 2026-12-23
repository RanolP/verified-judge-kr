import VerifiedJudgeKr.Gift.LowHigh.Rules

/-!
# 대법원 2014-09-26 선고 2012두6797 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2014-09-26_2012두6797.md` (sha256 `acc77afcb757d98e…`).
문장 대장: `docs/gift35/ledger/2012두6797.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.LowHigh.Cases.C2012Du6797

namespace I1

/-!
## 쟁점 2012두6797-1 — 보정용

법원의 결론: 과세할 수 없다(처분이 위법하다)
[s12] 원문: "이러한 원심의 판단에는 주식의 포괄적 교환으로 인한 증여 이익에 대한 증여세 과세에 적용할 법령 및 계산방법 등에 관한 법리를 오해하여 판결에 영향을 미친 위법이 있다"

이 판결이 스스로 세운 법리로 증명함: share_swap
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2007. 12. 31. 법률 제8828호로 개정되기 전의 것) 제35조 제1항 제2호" -/
  f1 : w.article = .itgta35
  /-- [m1] 원문: "구 상속세 및 증여세법(2007. 12. 31. 법률 제8828호로 개정되기 전의 것) 제35조 제1항 제2호" -/
  f2 : w.lawBefore = some 8828
  /-- [s11] 원문: "비상장법인의 주주였던 원고가 상법 제360조의2 등의 규정에 따라 이루어진 이 사건 주식의 포괄적 교환과정에서 완전모회사가 되는 회사에게" -/
  f3 : w.shareSwap = true
  /-- [s11] 원문: "피고가 상증세법 제35조 제1항 제2호를 적용하여 이 사건 주식의 양도가액과 그 시가와의 차액을 증여 이익으로 계산하여 한 이 사건 증여세 부과처분" -/
  f4 : w.direction = .highSale

theorem holding (w : World) (hf : Findings w) : Excepted w := by
  exact Or.inr (Or.inr (Or.inr (Or.inl ⟨hf.f1, hf.f3⟩)))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 8828
    direction := .highSale
    shareSwap := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.LowHigh.Cases.C2012Du6797
