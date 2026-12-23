import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 1984-09-25 선고 84누238 (등록세과세처분취소)

원문: precedent-kr `세무/대법원/대법원_1984-09-25_84누238.md` (sha256 `433ec32a299ddbc5…`).
문장 대장: `docs/metro13/ledger/84누238.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C84Nu238

namespace I1

/-!
## 쟁점 84누238-1 — hold-out(사후 검증)

법원의 결론: 중과한다(중과 처분이 적법하다)
[s11] 원문: "지방세법 제138조 제1항 제2호의 중과세대상이라고 판단한 원심조치는 정당하고"

**미증명** (rule_gap): 이 사건은 제138조 제1항 제2호(본점 전입에 따른 법인등기)의 중과다(s11, s17: 제3호·제4호의 부동산등기 규정은 적용될 여지가 없다고 했다). Rules.lean은 제3호·제4호의 부동산등기와 제112조 제3항·제13조만 옮겼고 제2호 법인등기 중과는 옮기지 않았다(rules_notes §4). World에는 부동산등기가 아닌 법인등기를 나타낼 basis 값이 없고, 판결문에 전입일·등기일도 없어 전입 요건(TriggerMet)조차 날짜로 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.decreeAsOf = none
  /-- [s11] 원문: "서울에 본점을 둔 원고가 부산에 본점을 전입한 것" -/
  f4 : w.eventKind = .relocation
  /-- [s11] 원문: "서울에 본점을 둔 원고가 부산에 본점을 전입한 것" -/
  f5 : w.fromPlace = some .seoul
  /-- [s11] 원문: "서울에 본점을 둔 원고가 부산에 본점을 전입한 것" -/
  f6 : w.eventPlace = some .busan
  /-- [s11] 원문: "서울에 본점을 둔 원고가 부산에 본점을 전입한 것" -/
  f7 : w.moved = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    eventKind := .relocation
    fromPlace := some .seoul
    eventPlace := some .busan
    moved := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C84Nu238
