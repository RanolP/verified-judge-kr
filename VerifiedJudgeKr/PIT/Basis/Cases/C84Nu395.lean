import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1984-10-23 선고 84누395 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1984-10-23_84누395.md` (sha256 `76b8a67c1cc0d409…`).
문장 대장: `docs/pit96/ledger/84누395.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C84Nu395

namespace I1

/-!
## 쟁점 84누395-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준을 받아들이지 않았다(처분이 그 범위에서 위법하다)
[s29] 원문: "원심이 변론에 제출된 증거에 의하여 실지거래가액을 인정하였음은 정당한 조치라 할 것이므로 논지 이유없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.transferDate = none
  /-- [s11] 원문: "소득세법 (1980.12.13 법률 제3271호로 개정되기 전의 법률) 제95조" -/
  f2 : w.lawBefore = some 3271
  /-- [s10] 원문: "소득세법시행령 (1979.12.31 대통령령 제9698호) 제170조 제3항 제2호" -/
  f3 : w.decreeAsOf = some 9698
  /-- [s14] 원문: "실지거래가액에 의하지 아니하고 기준시가에 의하여 양도차익과 세액을 결정한 다음 부과한 피고의 이 사건 과세처분" -/
  f4 : w.assessed = .standard
  /-- [s14] 원문: "앞에 든 갑 제4호증의 1, 2는 위 부동산의 양도 및 취득당시 의 각 매매계약서로서 실지거래가액을 확인할 수 있는 증빙서류임을 인정할 수 있어" -/
  f5 : ∃ p, w.transferPrice = some p
  /-- [s14] 원문: "앞에 든 갑 제4호증의 1, 2는 위 부동산의 양도 및 취득당시 의 각 매매계약서로서 실지거래가액을 확인할 수 있는 증빙서류임을 인정할 수 있어" -/
  f6 : ∃ a, w.acqPrice = some a
  /-- [s14] 원문: "위 부동산의 양도 및 취득당시" -/
  f7 : w.asset = .realty

theorem holding (w : World) (hf : Findings w) : Unlawful w := by
  simp only [Unlawful, hf.f4]
  refine Or.inl ⟨Or.inl ?_, hf.f5, hf.f6⟩
  simp [OldActualEra, LawLacks, Lacks, hf.f1, hf.f2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 3271
    decreeAsOf := some 9698
    transferPrice := some 1
    acqPrice := some 1 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C84Nu395
