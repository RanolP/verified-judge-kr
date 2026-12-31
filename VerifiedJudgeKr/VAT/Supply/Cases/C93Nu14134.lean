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

**미증명** (rule_gap): 다툼은 시식용 상품 배포가 주된 공급의 대가에 포함되는지다. 그 판단(priceInMainSupply) 하나가 곧 결론이고, 시식용·광고선전 배포에서 이를 끌어내는 조문·규칙이 없다. 2027-01 규칙 추가에서 증명했다가 검토에서 내렸다: 92누8293의 일반 법리는 전액 손금산입되는 판매부대비용이 공급대가에 포함된다는 것이고, 시식용이면 언제나 그렇다는 규칙은 법인·불특정 다수인·광고선전 목적이라는 요건을 뺀 것이다. 이 판결에는 그 요건을 말하는 구절이 다툰 평가(s10)뿐이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "이 사건 시식용 상품" -/
  f1 : w.object = some .movable

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .movable }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C93Nu14134
