import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2025-02-13 선고 2022두55606 (증여세부과처분취소[증여받은 아파트의 가액을 비교대상 아파트의 가액에 의하여 평가하기 위한 요건이 문제된 사건])

원문: precedent-kr `세무/대법원/대법원_2025-02-13_2022두55606.md` (sha256 `abdcef06d78239dd…`).
문장 대장: `docs/inh60/ledger/2022두55606.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2022Du55606

namespace I1

/-!
## 쟁점 2022두55606-1 — 검증용(사후 검증)

법원의 결론: 과세관청의 평가방법이 적법하다
[s13] 원문: "원고의 주장을 배척한 것은 정당하고, 거기에 상고이유 주장과 같이 구 상증세법 시행규칙 제15조 제3항 제1호의 해석에 관한 법리를 오해하는 등으로 판결에 영향을 미친 잘못이 없다"

**미증명** (no_facts): 판례내용에 사실관계가 없다. 증여일, 과세관청이 쓴 가액 자료(비교대상 아파트의 매매일·가액), 같은 단지인지, 면적·공동주택가격 차이, 신고일을 말하는 문장이 하나도 없고, 법령 해석(시행규칙 제15조 제3항 제1호 괄호의 '직전의 공동주택가격'은 증여일 당시 이미 고시된 가격)과 원고 주장 배척만 있다. 과세관청의 평가방법이 무엇이었는지도 사건명 부제에만 나온다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2020. 12. 22. 법률 제17654호로 개정되기 전의 것) 제60조 제1항" -/
  f1 : w.act = some .ietga

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga }

theorem consistent : Findings model := by
  exact ⟨rfl⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C2022Du55606
