import VerifiedJudgeKr.NTS.GoodFaith.Rules

/-!
# 대법원 2011-05-13 선고 2008두18250 (관세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2011-05-13_2008두18250.md` (sha256 `5906f5674ad44c69…`).
문장 대장: `docs/nts15/ledger/2008두18250.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.GoodFaith.Cases.C2008Du18250

namespace I1

/-!
## 쟁점 2008두18250-1 — 보정용

법원의 결론: 원칙 위반이다
[s18] 원문: "원심의 이러한 판단은 정당한 것으로 수긍할 수 있고"

**미증명** (other): [순환] 의사표시·일반적 수용·관행 소멸시점이 모두 다툼이고 판단 하나씩이 요건이다. 납세자가 관행을 신뢰해 행위했다는 사실 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "수입신고를 아무런 이의 없이 수리하여 왔으며, 1996. 6. 30. 이전의 수입면허제도 하에서 이 사건 쟁점물품을 8542호로 분류하여 수입면허를 하기도 하였다" -/
  f1 : w.practiceGrounds = [.nonTaxation, .other]

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s17] 원문: "과세하지 않겠다는 의사표시를 묵시적으로라도 하였으며" -/
  a1 : w.showsIntent .other
  /-- [s17] 원문: "비과세를 신뢰하는 것이 무리가 아니라고 인정될 정도에 이르렀으므로" -/
  a2 : w.acceptedBy .other

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    practiceGrounds := [.nonTaxation, .other]
    showsIntent := fun _ => True
    acceptedBy := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.GoodFaith.Cases.C2008Du18250
