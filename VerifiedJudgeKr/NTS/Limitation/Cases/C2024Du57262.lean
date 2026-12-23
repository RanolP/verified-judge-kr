import VerifiedJudgeKr.NTS.Limitation.Rules

/-!
# 대법원 2025-02-27 선고 2024두57262 (종합소득세부과처분등취소청구의소[구 국세기본법(2013. 6. 7. 법률 제11873호로 개정되기 전의 것, 이하 ‘구 국세기본법’) 제47조의3 제2항 제2호에 따른 가산세의 부과제척기간 도과 여부가 문제된 사건])

원문: precedent-kr `세무/대법원/대법원_2025-02-27_2024두57262.md` (sha256 `b3682c7869ae650d…`).
문장 대장: `docs/nts26/ledger/2024두57262.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Limitation.Cases.C2024Du57262

namespace I1

/-!
## 쟁점 2024두57262-1 — 검증용(사후 검증)

법원의 결론: 부과제척기간이 지난 뒤의 처분이다(부과할 수 없다)
[s13] 원문: "5년의 부과제척기간이 경과한 후에 이루어진 것으로서 위법하다고 판단한 것은 정당하다"

**미증명** (no_facts): 기간이 지난 뒤의 처분이라는 점(Expired w)을 끌어낼 날짜가 판결문에 없다. 과세기간, 가산세를 부과할 수 있는 날(기산일), 처분일을 말하는 구절이 없다. 또 규칙에는 별도 가산세의 기산일을 정하는 StartsOn 생성자가 없다(rule_gap이 겹친다). 이 가산세의 기간이 5년이라는 부분만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "원고들에 대한 부가가치세 영세율과세표준 부정과소신고가산세 부과처분" -/
  f1 : w.levy = .zeroRateReport
  /-- [s13] 원문: "부가가치세 영세율과세표준 부정과소신고가산세" -/
  f2 : w.tax = .vat

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ∀ d, 19950101 ≤ d → Period w d 5 := by
  intro d h95
  have _ := hf.f2
  exact .separatePenalty (Or.inr (Or.inr hf.f1)) h95

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    levy := .zeroRateReport
    tax := .vat }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl⟩

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Limitation.Cases.C2024Du57262
