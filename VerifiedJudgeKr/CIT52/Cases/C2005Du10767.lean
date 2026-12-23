import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2007-11-29 선고 2005두10767 (법인세과세표준및세액경정처분취소청구등)

원문: precedent-kr `세무/대법원/대법원_2007-11-29_2005두10767.md` (sha256 `42520b39b4b37625…`).
문장 대장: `docs/cit52/ledger/2005두10767.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2005Du10767

namespace I1

/-!
## 쟁점 2005두10767-1 — 보정용

법원의 결론: 부당행위계산으로 부인한다
[s14] 원문: "판단한 것은 정당한 것으로 수긍이 가고"

**미증명** (no_facts): 판결문에 원고와 현대전자의 특수관계를 말하는 구절이 없다(s16의 '현대그룹 계열사'는 현대전자에 관한 말이고 원고가 같은 기업집단이라는 문장은 없다). 임대차보증금 지급이 시행령 제88조 제1항의 어느 호에 해당하는지, 보증금 액수와 시가(이자율)를 말하는 구절도 없다. 법원의 판단으로 받을 수 있는 것은 경제적 합리성 결여(a1)뿐이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "원고의 임대차보증금 지급행위에 관하여 경제적 합리성을 무시한 비정상적인 거래로서 조세법적 측면에서 부당한 것으로 판단하고" -/
  a1 : ¬ w.rational

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C2005Du10767
