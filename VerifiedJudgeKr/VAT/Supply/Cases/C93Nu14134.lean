import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 1994-03-22 선고 93누14134 (부가가치세부과처분일부취소)

원문: precedent-kr `세무/대법원/대법원_1994-03-22_93누14134.md` (sha256 `a1b2dfe025dd5430…`).
문장 대장: `docs/vat6/ledger/93누14134.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C93Nu14134

namespace I1

/-!
## 쟁점 93누14134-1 — hold-out(사후 검증)

법원의 결론: 재화의 공급이 아니다
[s10] 원문: "해당하는 것이라고 할 수 없는 것이다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "이 사건 시식용 상품" -/
  f1 : w.object = some .movable
  /-- [s10] 원문: "그 무상배포에 대한 실질적 공급대가는" -/
  f2 : w.use = some .giftToCustomers
  /-- [s10] 원문: "원고 회사가 판매하려는 상품의 내용과 질을 소비자로 하여금 직접 시험케 하여" -/
  f3 : w.tastingToConsumers = some true

theorem holding (w : World) (hf : Findings w) : ¬ BusinessGift w := by
  simp [BusinessGift, hf.f3]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .movable
    use := some .giftToCustomers
    tastingToConsumers := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C93Nu14134
