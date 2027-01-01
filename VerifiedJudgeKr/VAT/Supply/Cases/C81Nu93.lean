import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 1983-04-12 선고 81누93 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1983-04-12_81누93.md` (sha256 `4c7a1044ba3859e8…`).
문장 대장: `docs/vat6/ledger/81누93.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C81Nu93

namespace I1

/-!
## 쟁점 81누93-1 — hold-out(사후 검증)

법원의 결론: 재화의 공급이 아니다
[s18] 원문: "부가가치세의 부과대상인 재화의 공급이라고 할 수 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "자동차매매계약서 용지" -/
  f1 : w.object = some .movable
  /-- [s9] 원문: "그 특별회비의 분담액을 무상으로 공급받아 간 용지의 매수에 따라" -/
  f2 : w.cause = some .gratuitous
  /-- [s9] 원문: "용지의 대가로 징수한 것이 아니라 특별회비를 징수하는 한 방법으로서" -/
  f3 : w.paid = some false
  /-- [s15] 원문: "이 사건 과세원인 발생당시에 시행된 것으로 1980.12.31 대통령령 제10121호로 개정되기 전의 것" -/
  f4 : w.date < 19810101

theorem holding (w : World) (hf : Findings w) : ¬ Supplied w := by
  exact not_supplied_of_by hf.f2 fun h => absurd h.1 (Nat.not_le_of_lt hf.f4)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .movable
    cause := some .gratuitous
    paid := some false
    date := 19800101 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C81Nu93
