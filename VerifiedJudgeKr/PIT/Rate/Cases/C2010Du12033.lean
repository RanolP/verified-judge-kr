import VerifiedJudgeKr.PIT.Rate.Rules

/-!
# 대법원 2012-12-13 선고 2010두12033 (양도소득세경정거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2012-12-13_2010두12033.md` (sha256 `e67e5e437fd2208c…`).
문장 대장: `docs/pit104/ledger/2010두12033.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Rate.Cases.C2010Du12033

namespace I1

/-!
## 쟁점 2010두12033-1 — 보정용

법원의 결론: 처분이 적용한 세율 구분의 요건을 갖췄다(적법)
[s16] 원문: "원심의 위와 같은 판단은 앞서 본 법리에 기초한 것으로 보이고"

**미증명** (no_facts): 판결문에 신축아파트의 취득일과 양도일의 날짜가 없다(s22의 '취득일부터 1년 이내에 이를 양도한 이상'뿐이다). 단기보유 요건(ShortTerm)은 양도일과 기산일의 날짜로 따지므로 증명할 수 없다. 처분(경정청구 거부)이 유지한 신고가 어느 보유기간 구간의 세율을 적용했는지(applied)를 말하는 구절도 없다. 대상 자산(Covered)만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "이 사건 조합원 수분양권을 양수한 원고 부부가 이 사건 신축아파트의 소유권을 취득한 후 제3자에게 양도한 이 사건" -/
  f1 : w.asset = .realEstate
  /-- [s15] 원문: "이 사건 신축아파트의 소유권을 취득한 후 제3자에게 양도한" -/
  f2 : w.housing = true
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.decedentAcq = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.donorAcq = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Covered w := by
  exact Or.inl hf.f1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := .realEstate
    housing := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Rate.Cases.C2010Du12033
