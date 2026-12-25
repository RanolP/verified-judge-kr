import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 1984-03-27 선고 83누683 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1984-03-27_83누683.md` (sha256 `831ca1676f05e88f…`).
문장 대장: `docs/vat6/ledger/83누683.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C83Nu683

namespace I1

/-!
## 쟁점 83누683-1 — hold-out(사후 검증)

법원의 결론: 과세되는 재화의 공급이다
[s15] 원문: "경매가 부가가치세의 과세거래임은 법률상 명백하다"

**미증명** (no_facts): 판결문에 경매된 재화, 원고의 과세사업, 소유관계를 말하는 인정 문장이 없다. 경매가 인도·양도 원인이라는 점만 규칙에 있다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "앞서 본 경매" -/
  f1 : w.cause = some .auction

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    cause := some .auction }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C83Nu683
