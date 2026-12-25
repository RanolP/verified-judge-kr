import VerifiedJudgeKr.PIT.Rate.Rules

/-!
# 대법원 2012-12-13 선고 2010두12033 (양도소득세경정거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2012-12-13_2010두12033.md` (sha256 `e67e5e437fd2208c…`).
제1심: 수원지방법원 2009-10-28 선고 2009구합7685, precedent-kr `세무/하급심/수원지방법원_2009-10-28_2009구합7685.md` (sha256 `84339ddf6bf747dc…`).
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

**미증명** (rule_gap): 취득일은 이 쟁점의 다툼 자체다(분양권 취득일 2003. 12. 22.인가 사용승인일 2006. 1. 27.인가). 하급심은 구 소득세법 시행령 제162조 제1항 제4호(자기가 건설한 건축물의 취득시기는 사용승인일)를 적용하였는데(b45, b47) 이 취득시기 조문이 이 영역(PIT/Rate)의 규칙에 없으므로(PIT/TransferDate 규칙에는 있다) acqDate를 전제로 받지 않았다. 양도일 2006. 5. 22.와 신고가 적용한 1년 미만 세율은 하급심에서 채웠다. 대상 자산(Covered)만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "이 사건 조합원 수분양권을 양수한 원고 부부가 이 사건 신축아파트의 소유권을 취득한 후 제3자에게 양도한 이 사건" -/
  f1 : w.asset = .realEstate
  /-- [s15] 원문: "이 사건 신축아파트의 소유권을 취득한 후 제3자에게 양도한" -/
  f2 : w.housing = true
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.decedentAcq = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.donorAcq = none
  /-- [제1심 수원지방법원 2009-10-28 선고 2009구합7685 · b22] 원문: "2006. 5. 22. 이를 17억 1,000만 원에 양도하였다"
  상급심에서 파기·배척되지 않음: 대법원이 다투지 않고 전제한 원심·제1심의 처분 경위·인정사실이다. -/
  f5 : w.transferDate = some 20060522
  /-- [제1심 수원지방법원 2009-10-28 선고 2009구합7685 · b23] 원문: "세율을 50%(보유기간 1년 미만)로 하여 양도소득세 예정신고를 하였다"
  상급심에서 파기·배척되지 않음: 대법원이 다투지 않고 전제한 원심·제1심의 처분 경위·인정사실이다. -/
  f6 : w.applied = .shortTerm .under1y

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Covered w := by
  exact Or.inl hf.f1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := .realEstate
    housing := true
    transferDate := some 20060522
    applied := .shortTerm .under1y }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Rate.Cases.C2010Du12033
