import VerifiedJudgeKr.NTS.Refund.Rules

/-!
# 대법원 2013-07-11 선고 2011두16971 (법인세 부과처분 취소등)

원문: precedent-kr `세무/대법원/대법원_2013-07-11_2011두16971.md` (sha256 `79a642dc52dac019…`).
문장 대장: `docs/nts45/ledger/2011두16971.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Refund.Cases.C2011Du16971

namespace I1

/-!
## 쟁점 2011두16971-1 — 보정용

법원의 결론: 경정청구가 적법하지 않다(쟁점이 된 요건을 갖추지 못했다)
[s13] 원문: "원고가 당초 신고한 2000사업연도 법인세 세액 8,270,322,914원은 위 2006. 3. 10.자 증액경정결정 당시 이미 법정신고기한으로부터 2년의 경정청구기간이 경과하여 확정됨으로써 더 이상 다툴 수 없게 되었고"

이 판결이 스스로 세운 법리로 증명함: original_open
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "원고가 당초 신고한 2000사업연도 법인세" -/
  f1 : w.taxYear = some 2000
  /-- [s12] 원문: "위 각 사업연도 법정신고기한인 2001. 3. 31.과 2003. 3. 31." -/
  f2 : w.due = some 20010331
  /-- [s13] 원문: "위 2006. 3. 10.자 증액경정결정 당시" -/
  f3 : w.increaseDate = some 20060310
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.addlDue = none

theorem holding (w : World) (hf : Findings w) : ¬ OriginalOpen w := by
  have _ := hf.f1
  apply not_originalOpen_of_past w 20010331 20060310 (Or.inr ⟨hf.f4, hf.f2⟩) hf.f3
  exact Or.inl (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxYear := some 2000
    due := some 20010331
    increaseDate := some 20060310 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2011두16971-2 — 보정용

법원의 결론: 경정청구가 적법하지 않다(쟁점이 된 요건을 갖추지 못했다)
[s24] 원문: "원심의 위와 같은 판단에 구 국세기본법 제45조의2 제2항 제4호에서 규정한 후발적 경정청구 사유에 관한 해석 및 법리를 오해하는 등의 위법이 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "피고가 2002사업연도 내지 2004사업연도의 가공비용을 손금불산입하고 과세표준 및 세액을 증액경정함으로써" -/
  f1 : w.event = .linkedPeriod
  /-- [s23] 원문: "2000사업연도 및 2001사업연도에 가공매출액을 계상하여 분식결산을 하고 법인세를 과다신고하였다가" -/
  f2 : w.levy = .corporate

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s23] 원문: "피고의 위와 같은 조치로 인하여 2000사업연도 및 2001사업연도의 과세표준 및 세액이 후발적으로 과다하게 되었다고 볼 수 없으므로" -/
  a1 : ¬ w.linkedExcess

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ SubsequentOk w := by
  have _ := hf.f2
  apply not_subsequent_of_not_ground w
  intro hg
  simp only [Ground, hf.f1] at hg
  exact ha.a1 hg

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    event := .linkedPeriod
    levy := .corporate }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.Refund.Cases.C2011Du16971
