import VerifiedJudgeKr.CIT.Deduction.Rules

/-!
# 대법원 2003-12-12 선고 2003두6559 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2003-12-12_2003두6559.md` (sha256 `218a8357fad9eae0…`).
문장 대장: `docs/cit19/ledger/2003두6559.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Deduction.Cases.C2003Du6559

namespace I1

/-!
## 쟁점 2003두6559-1 — 보정용

법원의 결론: 손금에 산입한다
[s10] 원문: "원고가 거래처에 정품을 지원한 경위 등에 비추어 보면 그 비용상당액은 접대비가 아니라 제품 등의 판매에 직접 관련하여 소요된 비용으로서 시행령 제12조 제2항 제2호 소정의 판매부대비용에 해당한다 할 것이므로, 같은 취지에서 이 사건 처분이 위법하다고 본 원심의 결론은 정당하고, 위와 같은 원심의 잘못은 판결 결과에 아무런 영향이 없다"

**미증명** (rule_gap): 접대비인지 판매부대비용인지는 법리상 지출 경위·성질·액수를 사회통념과 상관행에 비추어 판단한다. 인정된 경위(예산 편성, 판매촉진 목적)를 판매부대비용으로 잇는 규칙이 없고, '판매에 직접 관련'이라는 판단을 받으면 결론을 되풀이한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "1993. 사업연도에 대리점 등 거래처에 화장지 등 정품(正品) 8억여 원 상당을 무상으로 교부하고" -/
  f1 : w.paid = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    paid := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Deduction.Cases.C2003Du6559
