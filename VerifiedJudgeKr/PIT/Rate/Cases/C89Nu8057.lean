import VerifiedJudgeKr.PIT.Rate.Rules

/-!
# 대법원 1990-10-23 선고 89누8057 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-10-23_89누8057.md` (sha256 `807f9b406ead388b…`).
문장 대장: `docs/pit104/ledger/89누8057.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Rate.Cases.C89Nu8057

namespace I1

/-!
## 쟁점 89누8057-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s11] 원문: "원고들의 위 명의신탁등기 주장을 배척한 것은 채증법칙을 위반하여 사실을 오인하였거나 미등기양도자산에 관한 법리를 오해하여 판결결과에 영향을 미치게 하였다 할 것"

**미증명** (court_undetermined): 대법원은 동보극장 명의 소유권보존등기가 명의신탁 등기라는 사정을 증거에서 '엿볼 수 있'다고 하고, 원심이 명의신탁 주장을 배척한 것이 채증법칙 위반(사실오인) 또는 법리오해라고 하여 파기환송했다(s10, s11). 명의신탁 등기였다는 사실을 스스로 확정하지 않았고 처분의 위법 여부도 결론 내지 않았다. 원심의 반대 인정(명의신탁 불인정)은 파기되어 쓸 수 없다. 그래서 w.reg는 어느 쪽으로도 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "소득세법(1988.12.26. 법률 제4019호로 개정되기 전의 것) 제70조 제3항 제3호, 제7항, 제23조 제2항 단서를 적용하여 75퍼센트의 세율을 적용하고" -/
  f1 : w.applied = .unregistered
  /-- [s8] 원문: "소득세법(1988.12.26. 법률 제4019호로 개정되기 전의 것)" -/
  f2 : w.lawBefore = some 4019
  /-- [s8] 원문: "속초시 (주소 1 생략) 대 259평과 (주소 2 생략) 대 25평은 원고들과 소외 1, 소외 2 등이 1961.3.22. 소외 3으로부터 매수한 사실상의 공유토지" -/
  f3 : w.asset = .realEstate

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4019
    asset := .realEstate }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Rate.Cases.C89Nu8057
