import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 1985-09-24 선고 84누330 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1985-09-24_84누330.md` (sha256 `ec5311da9d24af9c…`).
문장 대장: `docs/vat6/ledger/84누330.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C84Nu330

namespace I1

/-!
## 쟁점 84누330-1 — hold-out(사후 검증)

법원의 결론: 과세되는 재화의 공급이다
[s12] 원문: "원고에게 이 사건 부가가치세를 부과한 것은 적법하다고 판단한 조치는 정당하고"

**미증명** (no_facts): 원고가 영위한 과세사업과 선박이 그 사업에 쓰였다는 인정 문장이 없다(폐업했다는 증거가 없다는 판단만 있고 이는 사업 영위 사실로 바꾸지 않았다). 경매에 의한 인도와 공급자=소유자는 사실에서 증명된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "이 사건 선박경매" -/
  f1 : w.object = some .movable
  /-- [s12] 원문: "이 사건 선박경매" -/
  f2 : w.cause = some .auction
  /-- [s12] 원문: "선박의 소유자인 원고" -/
  f3 : w.actor = some .supplier
  /-- [s12] 원문: "이 사건 선박경매" -/
  f4 : w.date ≤ 19850924

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Goods w ∧ Transferred w := by
  exact ⟨by simp [Goods, hf.f1], hf.f3, _, hf.f2, Or.inl (Nat.lt_of_le_of_lt hf.f4 (by decide))⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .movable
    cause := some .auction
    actor := some .supplier
    date := 19830101 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C84Nu330
