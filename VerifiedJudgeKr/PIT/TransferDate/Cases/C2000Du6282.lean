import VerifiedJudgeKr.PIT.TransferDate.Rules

/-!
# 대법원 2002-04-12 선고 2000두6282 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-04-12_2000두6282.md` (sha256 `85fe4f4fe0fade1b…`).
문장 대장: `docs/pit98/ledger/2000두6282.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TransferDate.Cases.C2000Du6282

namespace I1

/-!
## 쟁점 2000두6282-1 — 보정용

법원의 결론: 처분이 전제한 양도·취득시기가 법령상 시기와 맞다(시기 판단에서 처분이 적법하다)
[s9] 원문: "원심의 위 인정 및 판단은 정당하고"

**미증명** (no_facts): 법원은 제162조 제1항 제2호(대금청산 전 등기)를 적용해 등기접수일을 양도시기로 보았으나, 대금을 청산한 날이 언제인지와 등기가 그 전이라는 것을 말하는 구절이 없다(제2호를 적용했다는 결론 구절뿐이어서 판단 전제 regBeforePay로도 받지 않았다). 보상금은 1996. 11. 29. 공탁되고 증액분이 1997. 6. 2. 추가 공탁되었다고만 적혀 있어 어느 날이 청산일인지는 판결문에서 정해지지 않는다. 처분이 전제한 시기를 말하는 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법시행령(1998. 12. 31. 대통령령 제15969호로 개정되기 전의 것) 제162조 제1항" -/
  f1 : w.decreeBefore = some 15969
  /-- [s8] 원문: "이 사건 토지의 양도시기는" -/
  f2 : w.acquisition = false
  /-- [s8] 원문: "수용재결을 하였으나" -/
  f3 : w.kind = .expropriation
  /-- [s8] 원문: "1996. 10. 21. 수용시기를 같은 해 11. 30.로 하는 수용재결" -/
  f4 : w.expStart = some 19961130
  /-- [s8] 원문: "1997. 1. 7. 이 사건 토지에 관하여 공사 앞으로 1996. 11. 30. 자 토지수용을 원인으로 한 소유권이전등기가 경료" -/
  f5 : w.reg = some 19970107
  /-- [s8] 원문: "1996. 11. 30. 자 토지수용을 원인으로 한 소유권이전등기" -/
  f6 : w.regCause = some 19961130

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 15969
    kind := .expropriation
    expStart := some 19961130
    reg := some 19970107
    regCause := some 19961130 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.TransferDate.Cases.C2000Du6282
