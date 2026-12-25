import VerifiedJudgeKr.CIT.DomesticSource.Rules

/-!
# 대법원 2010-04-29 선고 2007두19447 (주민세등부과처분취소·법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2010-04-29_2007두19447_19454.md` (sha256 `718f280a2b52aeca…`).
문장 대장: `docs/cit93/ledger/2007두19447.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.DomesticSource.Cases.C2007Du19447

namespace I1

/-!
## 쟁점 2007두19447-1 — 보정용

법원의 결론: 과세(원천징수 포함)가 적법하다
[s14] 원문: "원심의 위와 같은 판단은 정당하고"

**미증명** (rule_gap): 법원의 판단 하나가 곧 결론이라 전제로 받으면 순환이 된다. 위약금·배상금 요건(재산권 계약의 위약·해약 손해배상, 본래 지급 손해를 넘는 부분)이 모두 평가이고 법원이 그 두 평가를 결론으로 말한다(s12). 인센티브 성격, 손해배상 의무 부존재 같은 사실에서 두 요건을 끌어내는 일반 법리는 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "국내사업장이 없는 항공기 제작회사인 미국의 록히드마틴사" -/
  f1 : w.hasKRPE = some false
  /-- [s12] 원문: "록히드사가 이 사건 양산참여권을 포기하는 대가로 8,000만 달러를 지급받기로 한 별도의 약정" -/
  f2 : w.asserted = .penalty

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    hasKRPE := some false
    asserted := .penalty }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.DomesticSource.Cases.C2007Du19447
