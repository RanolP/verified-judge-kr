import VerifiedJudgeKr.PIT.Unfair.Rules

/-!
# 대법원 2010-11-25 선고 2009두4746 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2010-11-25_2009두4746.md` (sha256 `a5642884ad9ef64a…`).
문장 대장: `docs/pit101/ledger/2009두4746.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Unfair.Cases.C2009Du4746

namespace I1

/-!
## 쟁점 2009두4746-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s13] 원문: "특수관계에 있는 자에 해당하지 아니한다고 할 것"

**미증명** (court_undetermined): 명의신탁 등 특별한 사정이 없는 한 특수관계가 아니라며 파기환송했다. 본인의 주식 미보유가 인정사실로 확정되지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(2009. 12. 31. 법률 제9897호로 개정되기 전의 것) 제101조 제1항" -/
  f1 : w.basis = .art101
  /-- [s12] 원문: "소외 4 주식회사에 양도한 후" -/
  f2 : w.deal = .sale
  /-- [s12] 원문: "원고의 자녀들인 소외 5와 소외 6이 소외 4 주식회사의 총발행주식의 99%를 소유" -/
  f3 : w.groupBp = some 9900

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .art101
    deal := .sale
    groupBp := some 9900 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Unfair.Cases.C2009Du4746
