import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 1988-02-23 선고 84누185 (등록세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1988-02-23_84누185.md` (sha256 `6f2fc30d1df47d85…`).
문장 대장: `docs/metro13/ledger/84누185.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C84Nu185

namespace I1

/-!
## 쟁점 84누185-1 — hold-out(사후 검증)

법원의 결론: 중과하지 않는다
[s38] 원문: "같은 견해에선 원심판단은 정당하고"

**미증명** (rule_gap): 법원은 (1) 제138조 제1항 제3호의 부동산등기는 제4호의 공장 신설·증설에 따른 부동산등기를 제외한 것이고 (2) 기존 공장을 포괄 양수하는 승계취득은 제4호에서도 제외된다는 이유로 중과하지 않았다(s25-s32). Rules.lean의 CorpHeavy(제3호)에는 공장 등기를 빼는 요건이 없고 공장의 승계취득도 옮겨져 있지 않아(rules_notes §4), 인정사실에서 ¬ Heavy w를 끌어낼 수 없다. 법원은 ownUse가 없다고 판단한 것도 아니다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s12] 원문: "같은법시행령(1979.12.31 대통령령 제9702호)제102조 제2항에 의하여" -/
  f3 : w.decreeAsOf = some 9702
  /-- [s12] 원문: "중과세율에 의한 등록세를 부과하여야 한다는 전제에서 원고에게 추가로 이 사건 등록세 및 방위세의 부과처분을 하였다" -/
  f4 : w.tax = .registration
  /-- [s11] 원문: "제138조 제1항 제3호 후단" -/
  f5 : w.basis = .metroCorp
  /-- [s9] 원문: "원고는 1980.4.30 양곡도정 및 임가공업 등을 목적으로 설립된 회사로서" -/
  f6 : w.eventKind = .establishment
  /-- [s9] 원문: "원고는 1980.4.30 양곡도정 및 임가공업 등을 목적으로 설립된 회사로서" -/
  f7 : w.eventDate = some 19800430
  /-- [s10] 원문: "1981.5.14 이 사건 부동산에 관한 원고 앞으로의 소유권이전등기를 모두 마쳤는데" -/
  f8 : w.regDate = some 19810514

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeAsOf := some 9702
    eventDate := some 19800430
    regDate := some 19810514 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C84Nu185
