import VerifiedJudgeKr.PIT.IncomeClass.Rules

/-!
# 대법원 2007-11-15 선고 2007두5172 (종합소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2007-11-15_2007두5172.md` (sha256 `fafe35cb4de452ec…`).
문장 대장: `docs/pit20/ledger/2007두5172.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.IncomeClass.Cases.C2007Du5172

namespace I1

/-!
## 쟁점 2007두5172-1 — 보정용

법원의 결론: 과세(원천징수)의 소득 구분이 적법하다
[s12] 원문: "소득세법 제20조 제1항 제2호 (나)목 소정의 을종근로소득에 해당된다고 할 것이고"

**미증명** (rule_gap): 근로와의 대가관계(상관관계·경제적 합리성)를 원자 사실에서 끌어내는 규칙이 없다. 이 판결의 그 판단은 근로소득의 정의를 그대로 말하는 다툼 대상(성격 규정)이라 전제로 받으면 순환이다. 사람이 정할 것: 이 판단을 판단 전제로 받을 수 있는지.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "국내 자회사들’이라 한다)의 임직원으로 각 근무하면서" -/
  f1 : w.laborProvided = some true
  /-- [s10] 원문: "이하 ‘이 사건 주식매수선택권 행사이익’이라 한다" -/
  f2 : w.payment = some .stockOptionGain

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    laborProvided := some true
    payment := some .stockOptionGain }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.IncomeClass.Cases.C2007Du5172
