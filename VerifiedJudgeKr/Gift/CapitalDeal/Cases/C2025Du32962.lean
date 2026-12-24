import VerifiedJudgeKr.Gift.CapitalDeal.Rules

/-!
# 대법원 2025-11-06 선고 2025두32962 (증여세부과처분취소[기업구조조정 과정에서 제3자 배정방식 유상증자를 통해 신주를 저가 인수한 투자자가 증여세 부과처분의 취소를 청구한 사건])

원문: precedent-kr `세무/대법원/대법원_2025-11-06_2025두32962.md` (sha256 `192f23b176da788f…`).
문장 대장: `docs/gift38/ledger/2025두32962.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.CapitalDeal.Cases.C2025Du32962

namespace I1

/-!
## 쟁점 2025두32962-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s58] 원문: "원심판결을 파기하고 사건을 다시 심리·판단하도록 원심법원에 환송"

**미증명** (court_undetermined): 거래 관행상 정당한 사유는 고려하지 않는다고 하면서, 기업구조조정 과정의 유상증자에 기존 주주의 신주인수권이 미치지 않는지를 심리하라고 환송했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "제39조 제1항 제1호 (다)목(이하 ‘이 사건 규정’이라 한다)의 이익을 분여받았다고 보았고" -/
  f1 : w.basis = some .capIncrease
  /-- [s13] 원문: "제3자 배정방식의 유상증자" -/
  f2 : w.thirdPartyAllot = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .capIncrease
    thirdPartyAllot := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.CapitalDeal.Cases.C2025Du32962
