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

**미증명** (rule_gap): 다툼은 용지 1매당 200원이 대가인지다. 법원은 특별회비 징수 방법일 뿐 무상 공급이라고 확정하고 구 시행령 제14조 각호에 해당하지 않는다고 했다. 1981년 전 '대가를 받고' 요건은 규칙에 없고, '대가가 아니다'가 곧 결론이라 전제로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "자동차매매계약서 용지" -/
  f1 : w.object = some .movable

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .movable }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C81Nu93
