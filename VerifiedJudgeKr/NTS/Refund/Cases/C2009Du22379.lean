import VerifiedJudgeKr.NTS.Refund.Rules

/-!
# 대법원 2011-07-28 선고 2009두22379 (법인세등경정거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2011-07-28_2009두22379.md` (sha256 `69cc6b544fb454e1…`).
문장 대장: `docs/nts45/ledger/2009두22379.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Refund.Cases.C2009Du22379

namespace I1

/-!
## 쟁점 2009두22379-1 — 보정용

법원의 결론: 경정청구가 적법하지 않다(쟁점이 된 요건을 갖추지 못했다)
[s13] 원문: "위 민사 사건의 판결 확정만으로는 법 제45조의2 제2항 제1호 소정의 경정청구사유에 해당하지 아니한다고 본 결론은 정당한 것으로 수긍할 수 있고"

**미증명** (no_facts): 법원의 결론은 민사판결 확정이 제2항 제1호의 사유가 아니라는 것이고, 이는 a1(다른 내용의 것으로 확정되지 않았다는 판단)에서 나온다(부분 증명 ¬ Ground1 w .judgment). 그러나 규칙의 Ground w는 판결을 사유로 든 경우 제1호가 아니어도 시행령 제25조의2 제4호(준하는 사유, Decree4 w)에 해당할 수 있게 되어 있어, ¬ SubsequentOk w를 끌어내려면 준하는 사유가 아니라는 판단(¬ w.similar)이나 법정신고기한 뒤에 발생한 것이 아니라는 사실이 있어야 한다. 판결문에는 제4호에 관한 판단 구절도 법정신고기한을 적은 구절도 없다(원고는 제1호만 들었다). 기간은 확정일 2006. 12. 14.부터 2개월 안인 2007. 2. 5. 청구라 도과로 볼 수도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "원고는 2007. 2. 5. 위 민사 사건 판결의 확정에 따라" -/
  f1 : w.event = .ruling .judgment
  /-- [s10] 원문: "2006. 12. 14. 그 판결이 확정된 사실" -/
  f2 : w.eventDate = some 20061214
  /-- [s10] 원문: "원고는 2007. 2. 5. 위 민사 사건 판결의 확정에 따라 원고가 우일건설에 공사대금 56억 원을 지급한 사실이 확정되었다는 이유로 2001년 제2기 부가가치세와 2001 사업연도 법인세를 각 감액해야 한다고 주장하면서 피고에게 법 제45조의2 제2항 제1호에 따른 경정청구를 하였으나" -/
  f3 : w.claimDate = some 20070205
  /-- [s10] 원문: "2001년 제2기 부가가치세와 2001 사업연도 법인세" -/
  f4 : w.taxYear = some 2001

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "위 민사 사건의 판결에서 인정한 사실만으로는 위 과세표준 및 세액의 계산근거가 된 거래 또는 행위 등의 존부나 그 법률효과 등이 다른 내용의 것으로 확정됨으로써 피고의 과세처분(2003. 2. 1. 자 경정처분)이 정당하게 유지될 수 없게 되었다고 보기 어렵다" -/
  a1 : ¬ FixedOtherwise w

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Ground1 w .judgment := by
  intro h
  simp only [Ground1] at h
  exact ha.a1 h.2

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    event := .ruling .judgment
    eventDate := some 20061214
    claimDate := some 20070205
    taxYear := some 2001 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base, FixedOtherwise, SuretyFixed]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Refund.Cases.C2009Du22379
