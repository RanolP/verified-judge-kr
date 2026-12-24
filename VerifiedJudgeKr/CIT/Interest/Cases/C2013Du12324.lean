import VerifiedJudgeKr.CIT.Interest.Rules

/-!
# 대법원 2014-02-27 선고 2013두12324 (경정청구거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2014-02-27_2013두12324.md` (sha256 `1ea2acd72efa0b69…`).
문장 대장: `docs/cit28/ledger/2013두12324.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Interest.Cases.C2013Du12324

namespace I1

/-!
## 쟁점 2013두12324-1 — 보정용

법원의 결론: 손금불산입 대상 자산(차입금)에 해당한다
[s18] 원문: "원심의 이러한 판단은 정당한 것으로 수긍할 수 있고"

**미증명** (no_facts): 유예기간(취득일부터 5년)이 문제된 사업연도 전에 지났음을 정하려면 사업연도가 필요한데 판결문 어디에도 문제된 사업연도가 없고, "유예기간이 지났다"는 판단 구절도 없다. 제한 제외사유 배척(취득 전 조례 변경, 목적 불인정)과 미사용은 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "원고가 2003. 9. 2. 제1토지(이 사건 각 토지 면적의 약 98%에 달한다) 및 지상건물을 취득" -/
  f1 : w.acquired = some 20030902
  /-- [s12] 원문: "2003. 7. 25. 이 사건 도시계획조례의 변경이 이루어졌을" -/
  f2 : w.restrictedFrom = some 20030725
  /-- [s11] 원문: "원고는 2009. 1. 7. 주식회사 대한항공에 이 사건 각 토지를 양도" -/
  f3 : w.disposed = some 20090107
  /-- [s17] 원문: "이 사건 각 토지를 업무에 사용한 것으로 볼 수 없다" -/
  f4 : w.ground = .unused

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s17] 원문: "이 사건 각 토지를 업무에 사용한 것으로 볼 수 없다" -/
  a2 : ¬ w.directlyUsed

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ w.directlyUsed ∧ ¬ Restricted w := by
  exact ⟨ha.a2, by
    rintro ⟨_, _, a, f, _, h1, h2, _, h4, _⟩
    rw [hf.f1, Option.some.injEq] at h1
    rw [hf.f2, Option.some.injEq] at h2
    subst h1 h2
    exact absurd h4 (by decide)⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    acquired := some 20030902
    restrictedFrom := some 20030725
    disposed := some 20090107
    ground := .unused
    blocksPurpose := False
    directlyUsed := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Interest.Cases.C2013Du12324
