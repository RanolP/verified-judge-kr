import VerifiedJudgeKr.CIT.Interest.Rules

/-!
# 대법원 2000-09-29 선고 97누18462 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2000-09-29_97누18462.md` (sha256 `98b5dc94e731fc5f…`).
문장 대장: `docs/cit28/ledger/97누18462.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Interest.Cases.C97Nu18462

namespace I1

/-!
## 쟁점 97누18462-1 — 보정용

법원의 결론: 손금불산입 대상 자산(차입금)에 해당한다
[s10] 원문: "영풍산업에 대여하였다고 본 것은 정당하고"

**미증명** (no_facts): 대여가 업무와 관련 없다는 사실이나 판단이 판결문 전체(s8~s11)에 없다. 다툼은 사채의 실질 채무자가 누구인지였다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "이를 영풍산업에게 대여하면서" -/
  f1 : w.pay = .lending

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "원고의 모기업인 소외 영풍산업 주식회사" -/
  a1 : w.related

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.related ∧ LendingLike w := by
  exact ⟨ha.a1, by simp [LendingLike, hf.f1]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    pay := .lending
    related := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Interest.Cases.C97Nu18462
