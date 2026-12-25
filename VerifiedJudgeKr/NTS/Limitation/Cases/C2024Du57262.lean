import VerifiedJudgeKr.NTS.Limitation.Rules

/-!
# 대법원 2025-02-27 선고 2024두57262 (종합소득세부과처분등취소청구의소[구 국세기본법(2013. 6. 7. 법률 제11873호로 개정되기 전의 것, 이하 ‘구 국세기본법’) 제47조의3 제2항 제2호에 따른 가산세의 부과제척기간 도과 여부가 문제된 사건])

원문: precedent-kr `세무/대법원/대법원_2025-02-27_2024두57262.md` (sha256 `b3682c7869ae650d…`).
원심: 서울고등법원 2024-09-06 선고 2021누54981, precedent-kr `세무/하급심/서울고등법원_2024-09-06_2021누54981.md` (sha256 `07edbc34ff033038…`).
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

**미증명** (rule_gap): 원심 a58에서 처분일(2018. 8. 1.)을 가져왔다. 기산일도 원심 a58(2012. 7. 26., 2013. 7. 26.)과 제1심 b147(2013. 1. 26., 2013. 7. 26.; 대장에 넣지 않음)에 '각 신고기한의 다음 날'로 적혀 있다. 그러나 별도 가산세(Separate)의 기산일을 정하는 StartsOn 생성자가 없어, 기산일을 판단 전제로 받으면 startShift를 빌린 모델로만 충족된다(ledger_gaps의 2016두62726과 같음). 기산일이 정해지고 처분일이 5년 뒤이면 Expired라는 부분만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "원고들에 대한 부가가치세 영세율과세표준 부정과소신고가산세 부과처분" -/
  f1 : w.levy = .zeroRateReport
  /-- [s13] 원문: "부가가치세 영세율과세표준 부정과소신고가산세" -/
  f2 : w.tax = .vat
  /-- [원심 서울고등법원 2024-09-06 선고 2021누54981 · a58] 원문: "그 후인 2018. 8. 1. 이루어진 원고 회사에 대한 부가가치세 가산세 부과처분은 위법하다"
  상급심이 수긍함: [s13] "5년의 부과제척기간이 경과한 후에 이루어진 것으로서 위법하다고 판단한 것은 정당하다" -/
  f3 : w.assessed = 20180801

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ∀ d, StartsOn w d → 19950101 ≤ d → d + 50000 ≤ 20180801 → Expired w := by
  intro d hs h95 hle
  have _ := hf.f2
  exact ⟨d, 5, hs, .separatePenalty (Or.inr (Or.inr hf.f1)) h95, by rw [hf.f3]; exact hle⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    levy := .zeroRateReport
    tax := .vat
    assessed := 20180801 }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Limitation.Cases.C2024Du57262
