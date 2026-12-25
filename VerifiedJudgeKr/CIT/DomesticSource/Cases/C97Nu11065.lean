import VerifiedJudgeKr.CIT.DomesticSource.Rules

/-!
# 대법원 2000-01-21 선고 97누11065 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2000-01-21_97누11065.md` (sha256 `b4d24ff54a5eaa14…`).
문장 대장: `docs/cit93/ledger/97누11065.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.DomesticSource.Cases.C97Nu11065

namespace I1

/-!
## 쟁점 97누11065-1 — 보정용

법원의 결론: 과세(원천징수 포함)가 적법하다
[s11] 원문: "원심의 위와 같은 인정·판단은 정당한 것으로"

**미증명** (rule_gap): 법원의 판단 하나가 곧 결론이라 전제로 받으면 순환이 된다. 소프트웨어 도입이 노하우 도입인지가 쟁점이고, 법원은 가격·비밀유지 약정·기술 수준·설치와 훈련 등 사정을 종합해 판단했다. 그 사정에서 비공개 기술정보를 끌어내는 법리는 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "사용료소득에 해당한다는 이유로" -/
  f1 : w.asserted = .royalty
  /-- [s10] 원문: "소프트웨어를 도입하면서" -/
  f2 : w.object = .software

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asserted := .royalty
    object := .software }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 97누11065-2 — 보정용

법원의 결론: 과세(원천징수 포함)가 적법하지 않다
[s13] 원문: "단순히 상품을 수입한 것에 불과하다고 보아야"

**미증명** (no_facts): 상품 수입 기준(MerchandiseSoftware)에 필요한 사실 중 언로드플러스의 원시코드 제공 여부(swSourceCode)와 대가가 사용 기준으로 정해졌는지(swUsageBasedFee)가 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "사용료소득에 해당한다는 이유로" -/
  f1 : w.asserted = .royalty
  /-- [s13] 원문: "소프트웨어" -/
  f2 : w.object = .software
  /-- [s13] 원문: "별도 주문에 의한 특별한 개작없이" -/
  f3 : w.swCustomMade = some false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asserted := .royalty
    object := .software
    swCustomMade := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.DomesticSource.Cases.C97Nu11065
