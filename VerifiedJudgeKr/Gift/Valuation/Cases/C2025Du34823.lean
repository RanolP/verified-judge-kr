import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2026-01-15 선고 2025두34823 (증여세부과처분취소[증여추정 또는 증여의제재산(이익)의 취득시기가 문제된 사건])

원문: precedent-kr `세무/대법원/대법원_2026-01-15_2025두34823.md` (sha256 `41659aaae1defd98…`).
문장 대장: `docs/inh60/ledger/2025두34823.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2025Du34823

namespace I2

/-!
## 쟁점 2025두34823-2 — 검증용(사후 검증)

법원의 결론: 과세관청의 평가방법이 적법하다
[s40] 원문: "이러한 원심의 판단은 정당하다"

**미증명** (rule_gap): 법원은 이 사건 토지의 시가를 법 제66조 제4호, 시행령 제63조 제1항 제6호·제2항(신탁계약을 체결한 재산의 평가 특례)에 따라 수익권증서 발행금액 324억 원과 임대보증금 1억 원의 합계 325억 원으로 보았다(s38). 규칙은 법 제66조의 평가 특례를 옮기지 않았고, Method에는 매매등 가액(market)과 법 제61조~제65조의 보충적 평가(supplementary)만 있어 과세관청의 평가방법을 옮길 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2019. 12. 31. 법률 제16846호로 개정되기 전의 것) 제32조, 제45조의5, 제60조 제1항" -/
  f1 : w.act = some .ietga
  /-- [s17] 원문: "2021. 6. 22. 원고들에게 각 증여세 및 가산세의 부과처분을 하였다" -/
  f2 : w.cause = .gift
  /-- [s38] 원문: "‘증여일’을 소외 1 회사가 소외 2에게 잔금을 지급하고 이 사건 토지에 관한 소유권이전등기까지 마친 2019. 5. 17.로 보아야 한다" -/
  f3 : w.baseDate = 20190517
  /-- [s12] 원문: "나대지 상태의 서울 강남구 □□동 (지번 1 생략) 대 476.9㎡" -/
  f4 : w.asset = .land

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    cause := .gift
    baseDate := 20190517
    asset := .land }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.Valuation.Cases.C2025Du34823
