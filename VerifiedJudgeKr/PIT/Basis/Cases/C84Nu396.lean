import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1984-12-11 선고 84누396 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1984-12-11_84누396.md` (sha256 `965fbb8276653d27…`).
문장 대장: `docs/pit96/ledger/84누396.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C84Nu396

namespace I1

/-!
## 쟁점 84누396-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준을 받아들이지 않았다(처분이 그 범위에서 위법하다)
[s8] 원문: "원심이 변론에 제출된 증거에 의하여 실지거래가액을 인정하고 기준시가에 의한 피고의 과세처분이 위법하다고 판단한 점에도 아무런 잘못이 없다"

**미증명** (no_facts): Unlawful w(기준시가)는 실지거래가액 원칙 시기(OldActualEra w)이고 양쪽 실지거래가액이 모두 확인된다는 것(Found w)이 있어야 한다. 판결문에는 양도일이 없고 소득세법의 공포번호 표기도 없다(시행령 제9698호 표기만 있는데 OldActualEra는 법률 표기로 정한다). 또 '실지거래가액을 인정하고'라는 구절은 금액도, 양도·취득 양쪽 모두인지도 적지 않았다. 대법원이 함께 든 결정통지 절차(시행령 제170조 제3항 제2호 단서, 제183조)는 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.transferDate = none
  /-- [s8] 원문: "소득세법시행령(1979.12.31 대통령령 제9698호) 제170조 제3항 제2호" -/
  f2 : w.decreeAsOf = some 9698
  /-- [s8] 원문: "기준시가에 의한 피고의 과세처분" -/
  f3 : w.assessed = .standard
  /-- [s8] 원문: "원심이 변론에 제출된 증거에 의하여 실지거래가액을 인정하고" -/
  f4 : (∃ p, w.transferPrice = some p) ∨ (∃ a, w.acqPrice = some a)

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeAsOf := some 9698
    transferPrice := some 1 }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl, Or.inl ⟨1, rfl⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C84Nu396
