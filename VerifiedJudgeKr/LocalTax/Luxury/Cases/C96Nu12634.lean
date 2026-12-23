import VerifiedJudgeKr.LocalTax.Luxury.Rules

/-!
# 대법원 1998-06-26 선고 96누12634 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1998-06-26_96누12634.md` (sha256 `8cdd3c7000f2ea99…`).
문장 대장: `docs/lux13/ledger/96누12634.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Luxury.Cases.C96Nu12634

namespace I3

/-!
## 쟁점 96누12634-3 — hold-out(사후 검증)

법원의 결론: 중과한다(중과 처분이 적법하다)
[s20] 원문: "같은 취지의 원심 판단은 정당하고"

**미증명** (no_facts): 법원은 골프장 조성비·잔디 식재비 등이 지목변경 간주취득의 과세표준이고 중과세율이 적용된다는 법리(s19)를 말하고 같은 취지의 원심 판단이 정당하다고만 했다(s20). 이 쟁점에 관해 회원제 골프장이라는 사실(memberCourse), 등록대상 토지라는 판단(registerTarget), 문제된 처분의 세목·근거와 물건을 말하는 인정사실 구절이 없다. 준공일(납세의무 성립일)도 적혀 있지 않다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법(1994. 12. 22. 법률 제4794호로 개정되기 전의 것) 제112조 제1항, 제2항" -/
  f1 : w.lawBefore = some 4794
  /-- [m1] 원문: "구 지방세법시행령(1995. 12. 30. 대통령령 제14878호로 개정되기 전의 것) 제84조의3 제1항 제1의2호" -/
  f2 : w.decreeBefore = some 14878

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : DecreeV w 13033 15982 19900601 19990101 := by
  simp [DecreeV, inForce, hf.f2]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4794
    decreeBefore := some 14878 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.LocalTax.Luxury.Cases.C96Nu12634
