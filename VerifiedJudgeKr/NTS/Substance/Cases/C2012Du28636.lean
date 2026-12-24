import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 2015-01-29 선고 2012두28636 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2015-01-29_2012두28636.md` (sha256 `8aaaceb364a36b9e…`).
문장 대장: `docs/nts14/ledger/2012두28636.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C2012Du28636

namespace I1

/-!
## 쟁점 2012두28636-1 — 검증용(사후 검증)

법원의 결론: 과세처분이 위법하다
[s15] 원문: "원심의 이러한 판단은 정당하고"

**미증명** (rule_gap): 정육 판매와 식당을 하나의 음식점 용역으로 볼지가 다툼이다. 원심은 증명 부족을 이유로 용역 제공을 부정했고, 별도 출입문·계산대·메뉴 구성 사실에서 이를 끌어내는 규칙도 어휘도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "1층에서는 쇠고기와 부산물들을 판매하는 정육매장을" -/
  f1 : .holder ∈ w.operated
  /-- [s13] 원문: "2009. 4.경부터" -/
  f2 : w.date = some 20090401

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    operated := [.holder],
    date := some 20090401 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Substance.Cases.C2012Du28636
