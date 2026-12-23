import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 2011-12-08 선고 2011두19741 (부가가치세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2011-12-08_2011두19741.md` (sha256 `937c687791529bc5…`).
문장 대장: `docs/nts39/ledger/2011두19741.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C2011Du19741

namespace I1

/-!
## 쟁점 2011두19741-1 — 보정용

법원의 결론: 제2차 납세의무를 진다
[s9] 원문: "원심의 판단에 논리와 경험의 법칙에 위반하여 자유심증주의의 한계를 벗어나거나 상고이유에서 주장하는 바와 같은 법리오해 등의 위법이 있다고 할 수 없다"

**미증명** (no_facts): 대법원은 원고가 명목상 주주에 불과하다는 상고이유를 사실인정을 다투는 것이라며 배척했을 뿐이다. 원고와 특수관계인의 지분 합계가 과점주주 기준을 채운다는 구절(판결문에는 '원고의 출자지분 30% 내지 35%를 한도로'만 있다), 권리의 실질적 행사나 경영 지배를 말하는 구절이 없어 Obligor39가 증명되지 않는다. 법인 재산의 부족을 말하는 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 국세기본법(2010. 1. 1. 법률 제9911호로 개정되기 전의 것) 제39조" -/
  f1 : w.lawBefore = some 9911
  /-- [s11] 원문: "소외 회사의 주주인 원고를 소외 회사의 제2차 납세의무자로 지정" -/
  f2 : w.role = .shareholder
  /-- [s11] 원문: "피고는 2009. 7. 1. 소외 회사의 주주인 원고를 소외 회사의 제2차 납세의무자로 지정함과 아울러" -/
  f3 : w.noticeDate = 20090701

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Y1999 w ∧ EligibleRole w := by
  exact ⟨by simp [Y1999, hf.f1], Or.inl hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 9911
    role := .shareholder
    noticeDate := 20090701 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.SecondaryLiability.Cases.C2011Du19741
