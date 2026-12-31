import VerifiedJudgeKr.NTS.Limitation.Rules

/-!
# 대법원 2009-12-24 선고 2007두16974 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2009-12-24_2007두16974.md` (sha256 `71a1017d9cf09161…`).
문장 대장: `docs/nts26/ledger/2007두16974.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Limitation.Cases.C2007Du16974

namespace I1

/-!
## 쟁점 2007두16974-1 — 보정용

법원의 결론: 부과제척기간이 지난 뒤의 처분이다(부과할 수 없다)
[s14] 원문: "원심의 위와 같은 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: evasion_on_principal, residual_five
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "원고는 1997년 제1기부터 1998년 제1기까지의 부가가치세 과세기간 동안" -/
  f1 : w.tax = .vat
  /-- [s13] 원문: "매출처 및 매입처별 세금계산서합계표 불성실가산세 부과처분" -/
  f2 : w.levy = .otherPenalty
  /-- [s13] 원문: "피고가 2004. 1. 8.에 한 위 각 과세기간에 대한 매출처 및 매입처별 세금계산서합계표 불성실가산세 부과처분" -/
  f3 : w.assessed = 20040108
  /-- [s13] 원문: "원고가 발행한 가공의 매출세금계산서상 공급가액" -/
  f4 : w.liable = .taxpayer
  /-- [s13] 원문: "1997년 제1기부터 1998년 제1기까지의 부가가치세 과세기간" -/
  f5 : w.vatPeriod = some (1997, .first) ∨ w.vatPeriod = some (1997, .second) ∨ w.vatPeriod = some (1998, .first)
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.startShift = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.disposedOn = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f8 : w.regime = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "원고의 부가가치세 포탈세액은 존재하지 아니하므로" -/
  a1 : ¬ w.evaded
  /-- [s13] 원문: "부과제척기간은 국세기본법 제26조의2 제1항 제3호에 의하여 5년이고" -/
  a2 : ¬ NonFiling w

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Expired w := by
  have key : ∀ y h, w.vatPeriod = some (y, h) → 19950101 ≤ nextDay (vatDueOn w y h) →
      nextDay (vatDueOn w y h) ≤ 19980809 → Expired w := by
    intro y h hp hlo hhi
    have hs : StartsOn w (nextDay (vatDueOn w y h)) :=
      .penaltyVat y h hf.f4 (by simp [Main, hf.f2]) hf.f1 hf.f6 hp
    refine ⟨_, 5, hs, .otherBase hf.f2 hf.f4 (by simp [IG, hf.f1]) hlo (by simp [Plain, hf.f8]) ?_ ha.a2
      (Or.inr hf.f7), ?_⟩
    · intro hl
      cases hl with
      | inl h1 => exact not_fraudEvasion_of_not_evaded w ha.a1 h1
      | inr h2 => exact not_disposedLong_of_none w hf.f7 h2
    · rw [hf.f3]
      exact Nat.le_trans (Nat.add_le_add_right hhi _) (by decide)
  rcases hf.f5 with hp | hp | hp
  · exact key _ _ hp (vatStart_between w 1997 .first 19950101 19980809 (by decide)).1
      (vatStart_between w 1997 .first 19950101 19980809 (by decide)).2
  · exact key _ _ hp (vatStart_between w 1997 .second 19950101 19980809 (by decide)).1
      (vatStart_between w 1997 .second 19950101 19980809 (by decide)).2
  · exact key _ _ hp (vatStart_between w 1998 .first 19950101 19980809 (by decide)).1
      (vatStart_between w 1998 .first 19950101 19980809 (by decide)).2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := .vat
    levy := .otherPenalty
    assessed := 20040108
    vatPeriod := some (1998, .first) }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl, rfl, Or.inr (Or.inr rfl), rfl, rfl, rfl⟩, ⟨fun h => h, fun h => by simp [NonFiling, model, World.base] at h⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Limitation.Cases.C2007Du16974
