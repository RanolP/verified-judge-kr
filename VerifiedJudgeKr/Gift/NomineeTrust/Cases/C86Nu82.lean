import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 1987-02-24 선고 86누82 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-02-24_86누82.md` (sha256 `99351b300fb81900…`).
문장 대장: `docs/gift45/ledger/86누82.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C86Nu82

namespace I1

/-!
## 쟁점 86누82-1 — hold-out(사후 검증)

법원의 결론: 증여의제가 성립하지 않는다(과세 위법)
[s16] 원문: "위 상속세법 제32조의2 제1항의 법리를 오해한 위법도 없다"

이 판결이 스스로 세운 법리로 증명함: unilateral
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.lawAs = none
  /-- [s9] 원문: "원고이름으로 등록된 대한투자신탁주식회사 발행의 기명식수익증권" -/
  f3 : w.asset = .other
  /-- [s9] 원문: "수익증권원부에 등록된 것" -/
  f4 : w.record = .otherLedger
  /-- [s9] 원문: "아들의 생모인 원고와는 아무런 상의도 없이 수익증권원부에 등록된 것" -/
  f5 : w.consent = some false

theorem holding (w : World) (hf : Findings w) : Unilateral w := by
  have _ := hf.f1
  have _ := hf.f2
  have _ := hf.f3
  have _ := hf.f4
  exact hf.f5

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := .other
    record := .otherLedger
    consent := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.NomineeTrust.Cases.C86Nu82
