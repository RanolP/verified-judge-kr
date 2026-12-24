import VerifiedJudgeKr.Gift.CapitalDeal.Rules

/-!
# 대법원 2019-04-11 선고 2017두52030 (증여세경정거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2019-04-11_2017두52030.md` (sha256 `05051c02bbe5e365…`).
문장 대장: `docs/gift38/ledger/2017두52030.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.CapitalDeal.Cases.C2017Du52030

namespace I1

/-!
## 쟁점 2017두52030-1 — 검증용(사후 검증)

법원의 결론: 그 과세(또는 다툼 있는 부분)는 위법하다
[s23] 원문: "(나)목과 같은 항 제3호에 관한 법리를 오해하는 등의 잘못이 없다"

**미증명** (rule_gap): 인수인 해당 여부(구 증권거래법·자본시장법의 정의)가 쟁점인데 그 정의를 규칙에 담지 않았다. ‘인수인이 아니다’를 판단 전제로 받으면 법원의 결론을 반복하는 것이다. 발행법인으로부터 직접 취득하지 않은 사실만 사실인정에 남긴다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "구 상증세법 제40조 제1항 제2호 (나)목에 따라 증여세를 부과할 수 없다" -/
  f1 : w.basis = some .convertible
  /-- [s10] 원문: "구 상증세법 제40조 제1항 제2호 (나)목에 따라 증여세를 부과할 수 없다" -/
  f2 : w.cbItemNa = true
  /-- [s9] 원문: "십칠차유동화도 이 사건 사채의 발행 당일에 이 사건 신주인수권을 분리하여 원고에게 매도" -/
  f3 : w.acquiredFromIssuer = some false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .convertible
    cbItemNa := true
    acquiredFromIssuer := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.CapitalDeal.Cases.C2017Du52030
