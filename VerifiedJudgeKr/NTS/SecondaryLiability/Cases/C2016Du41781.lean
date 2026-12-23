import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 2017-07-18 선고 2016두41781 (종합부동산세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-07-18_2016두41781.md` (sha256 `40a719fdeaa4a938…`).
문장 대장: `docs/nts39/ledger/2016두41781.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C2016Du41781

namespace I1

/-!
## 쟁점 2016두41781-1 — 검증용(사후 검증)

법원의 결론: 제2차 납세의무를 진다
[s29] 원문: "원심이 같은 취지에서 피고의 이 사건 처분이 적법하다고 판단한 것은 정당하고"

**미증명** (rule_gap): 성립일(2010. 6. 1.) 현재 80.46%를 소유한 것은 원고가 아니라 분할 전 대우자동차판매이고, 법원은 그 과점주주로서의 지위가 회생계획에 따른 분할로 원고에게 승계되었다고 판단했다. 규칙에는 과점주주 지위의 승계 법리가 없고 World의 holders는 지정된 자 본인의 성립일 현재 보유만 담는다. 그 밖에 권리의 실질적 행사(exercises), 법인 재산의 부족을 말하는 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 국세기본법(2011. 12. 31. 법률 제11124호로 개정되기 전의 것) 제39조 제1항 제2호 (가)목" -/
  f1 : w.lawBefore = some 11124
  /-- [s17] 원문: "송인PFV의 주된 납세의무 성립일인 2010. 6. 1." -/
  f2 : w.accrualDate = 20100601
  /-- [s20] 원문: "주된 납세의무의 납부기한인 2012. 12. 31." -/
  f3 : w.primaryDue = 20121231
  /-- [s20] 원문: "피고는 감사원의 심사결정에 따라 2014. 6. 23. 원고에게 송인PFV의 과점주주로서의 제2차 납세의무자 지정통지와 함께 2010년 귀속 종합부동산세 및 농어촌특별세를 부과하는 이 사건 처분을 하였다" -/
  f4 : w.noticeDate = 20140623
  /-- [s19] 원문: "이 사건 주식은 원고가 이전받았다" -/
  f5 : w.role = .shareholder

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Y1999 w ∧ Thr50 w ∧ EligibleRole w := by
  exact ⟨by simp [Y1999, hf.f1], by simp [Thr50, hf.f1], Or.inl hf.f5⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 11124
    accrualDate := 20100601
    primaryDue := 20121231
    noticeDate := 20140623
    role := .shareholder }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.SecondaryLiability.Cases.C2016Du41781
