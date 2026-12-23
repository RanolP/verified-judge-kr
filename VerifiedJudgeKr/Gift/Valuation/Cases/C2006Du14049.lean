import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2009-01-30 선고 2006두14049 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2009-01-30_2006두14049.md` (sha256 `f0b519124e0289dc…`).
문장 대장: `docs/inh60/ledger/2006두14049.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2006Du14049

namespace I1

/-!
## 쟁점 2006두14049-1 — 보정용

법원의 결론: 과세관청의 평가방법이 위법하다
[s16] 원문: "소외 회사들의 순자산가액을 산정함에 있어서 상속세 및 증여세법상 보충적 평가방법에 따라 평가한 가액인 개별공시지가를 기준으로 이 사건 토지의 가액을 산정할 수 없다고 본 원심의 판단은 결론적으로 정당하고"

**미증명** (rule_gap): 쟁점은 비상장주식을 보충적 평가방법으로 평가할 때 그 기초인 순자산가액에 들어가는 임대주택 토지를, 지침상 최고 거래한도액인 택지비보다 높은 개별공시지가로 평가할 수 있는지다. 규칙은 평가대상 재산 하나의 시가·보충적 평가만 다루고, 순자산가액을 이루는 개별 자산의 평가(시행령 제55조 제1항)나 '법령·지침상 거래한도액을 넘는 보충적 평가액은 쓸 수 없다'는 법리를 담고 있지 않다. 택지비(공급가격에 이자를 더한 금액)는 매매·감정·수용·경매·공매 어느 것도 아니고 금액·날짜도 판결문에 없어 가액 자료로 옮길 수 없다. 과세관청이 실제로 개별공시지가로 평가해 처분했다는 사실 구절, 증여일의 날짜(연도만 있음)도 없다. 1996년 증여분과 1997년 증여분이 섞여 있어 적용 법률(구 상속세법, 상증세법)도 하나로 정할 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "원고들이 소외 회사들의 주식을 증여받은 당시인 1996년 및 1997년" -/
  f1 : w.cause = .gift

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    cause := .gift }

theorem consistent : Findings model := by
  exact ⟨rfl⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C2006Du14049
