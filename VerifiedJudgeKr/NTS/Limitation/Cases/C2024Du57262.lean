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

이 판결이 스스로 세운 법리로 증명함: separate_penalty
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "원고들에 대한 부가가치세 영세율과세표준 부정과소신고가산세 부과처분" -/
  f1 : w.levy = .zeroRateReport
  /-- [s13] 원문: "부가가치세 영세율과세표준 부정과소신고가산세" -/
  f2 : w.tax = .vat
  /-- [원심 서울고등법원 2024-09-06 선고 2021누54981 · a58] 원문: "그 후인 2018. 8. 1. 이루어진 원고 회사에 대한 부가가치세 가산세 부과처분은 위법하다"
  상급심이 수긍함: [s13] "5년의 부과제척기간이 경과한 후에 이루어진 것으로서 위법하다고 판단한 것은 정당하다" -/
  f3 : w.assessed = 20180801
  /-- [원심 서울고등법원 2024-09-06 선고 2021누54981 · a58] 원문: "원고 회사에 대한 부가가치세 가산세 부과처분"
  상급심이 수긍함: [s13] "5년의 부과제척기간이 경과한 후에 이루어진 것으로서 위법하다고 판단한 것은 정당하다" -/
  f4 : w.liable = .taxpayer
  /-- [원심 서울고등법원 2024-09-06 선고 2021누54981 · a33] 원문: "부가가치세2012년 1기5,385,613,32326,928,0602013년 1기899,226,1754,496,130"
  상급심이 수긍함: [s13] "5년의 부과제척기간이 경과한 후에 이루어진 것으로서 위법하다고 판단한 것은 정당하다" -/
  f5 : w.vatPeriod = some (2012, .first) ∨ w.vatPeriod = some (2013, .first)
  /-- [원심 서울고등법원 2024-09-06 선고 2021누54981 · a58] 원문: "그 각 신고기한의 다음 날인 2012. 7. 26.과 2013. 7. 26."
  상급심이 수긍함: [s13] "5년의 부과제척기간이 경과한 후에 이루어진 것으로서 위법하다고 판단한 것은 정당하다" -/
  f6 : w.closed 20120725 = false ∧ w.closed 20130725 = false
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.startShift = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f8 : w.rulingFinal = none

theorem holding (w : World) (hf : Findings w) : Void w := by
  refine ⟨?_, not_rulingSpecial_of_none w hf.f8⟩
  rcases hf.f5 with hp | hp
  · have hs : StartsOn w (nextDay (vatDueOn w 2012 .first)) :=
      .penaltyVat 2012 .first hf.f4 (by simp [Main, hf.f1]) hf.f2 hf.f7 hp
    rw [vatDueOn_open w 2012 .first hf.f6.1] at hs
    exact ⟨_, 5, hs, .separatePenalty (Or.inr (Or.inr hf.f1)) (by decide), by rw [hf.f3]; decide⟩
  · have hs : StartsOn w (nextDay (vatDueOn w 2013 .first)) :=
      .penaltyVat 2013 .first hf.f4 (by simp [Main, hf.f1]) hf.f2 hf.f7 hp
    rw [vatDueOn_open w 2013 .first hf.f6.2] at hs
    exact ⟨_, 5, hs, .separatePenalty (Or.inr (Or.inr hf.f1)) (by decide), by rw [hf.f3]; decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    levy := .zeroRateReport
    tax := .vat
    assessed := 20180801
    vatPeriod := some (2012, .first) }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl, rfl, Or.inl rfl, ⟨rfl, rfl⟩, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Limitation.Cases.C2024Du57262
