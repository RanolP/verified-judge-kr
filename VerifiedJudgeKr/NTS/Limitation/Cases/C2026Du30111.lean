import VerifiedJudgeKr.NTS.Limitation.Rules

/-!
# 대법원 2026-07-16 선고 2026두30111 (법인세부과처분등취소)

원문: precedent-kr `세무/대법원/대법원_2026-07-16_2026두30111.md` (sha256 `5b792ef0f9f1da06…`).
문장 대장: `docs/nts26/ledger/2026두30111.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Limitation.Cases.C2026Du30111

namespace I1

/-!
## 쟁점 2026두30111-1 — 검증용(사후 검증)

법원의 결론: 부과제척기간이 지난 뒤의 처분이다(부과할 수 없다)
[s44] 원문: "이 사건 처분 중 무신고에 따른 7년의 부과제척기간이 경과한 후 이루어진 부가가치세 부분은 위법하므로 취소되어야 한다고 판단하였다"

**미증명** (no_facts): 7년이 지난 부분이 어느 과세기간분인지, 그 신고기한(기산일)이 언제인지 말하는 인정사실 구절이 없다. '2011년 제1기부터 2018년 제1기까지'는 s16에서 지방국세청장이 통보한 과세자료의 내용으로만 나오고, 과세기간별 신고기한 날짜와 과세기간별 고지일(2021. 7. 22.인지 2021. 9. 6.인지)도 없다. 세법별 신고기한 계산은 규칙에 없다. 기간이 무신고 7년이고, 기산일이 2014. 7. 22. 이전이면 기간이 지난 뒤의 처분이라는 부분만 증명했다. (하급심 확인 후, 하급심 문장은 대장에 넣지 않았다) 과세기간별 처분일은 원심 a7·a11에 있고 원심 a134·a135는 7년 경과 여부를 판단하지만, 신고기한이나 기산일 날짜는 원심·제1심에도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "부가가치세(가산세 포함)를 각각 결정ㆍ고지하였다" -/
  f1 : w.tax = .vat
  /-- [s17] 원문: "부가가치세(가산세 포함)를 각각 결정ㆍ고지하였다" -/
  f2 : w.levy = .principal
  /-- [s17] 원문: "피고는 원고에 대하여" -/
  f3 : w.liable = .taxpayer
  /-- [s17] 원문: "2021. 7. 22. 및 2021. 9. 6. 부가가치세(가산세 포함)를 각각 결정ㆍ고지하였다" -/
  f4 : w.assessed = 20210722 ∨ w.assessed = 20210906
  /-- [s44] 원문: "부가가치세를 신고하지 않았을 뿐" -/
  f5 : w.filedInTime = false
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.regime = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s44] 원문: "그 부가가치세 면제를 위하여 회계장부를 조작하는 등의 적극적 행위를 한 것으로는 볼 수 없다" -/
  a1 : ¬ w.fraudAct

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ∀ d, StartsOn w d → 19950101 ≤ d → d + 70000 ≤ 20210722 → Expired w := by
  have hnl : ¬ Long w := fun h => h.elim (not_fraudEvasion_of_no_act w ha.a1) (fun ⟨t, _, _, _, ht⟩ => by simp [hf.f1] at ht)
  have hnf : NonFiling w := ⟨hf.f5, fun ⟨ht, _⟩ => by simp [hf.f1] at ht⟩
  intro d hs h95 hle
  refine ⟨d, 7, hs, .nonFiling hf.f3 (Or.inl hf.f2) (by simp [IG, hf.f1]) h95 (by simp [Plain, hf.f6]) hnl hnf, ?_⟩
  cases hf.f4 with
  | inl h => rw [h]; exact hle
  | inr h => rw [h]; exact Nat.le_trans hle (by decide)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := .vat
    assessed := 20210722
    filedInTime := false }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl, Or.inl rfl, rfl, rfl⟩, ⟨fun h => h⟩⟩

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2026두30111-2 — 검증용(사후 검증)

법원의 결론: 부과제척기간 안의 처분이다(쟁송 특례에 따른 처분 포함)

**미증명** (no_facts): 기간 안이라고 본 부분이 어느 과세기간분인지, 그 신고기한(기산일)이 언제인지 말하는 인정사실 구절이 없다(2018년 제1기는 s16의 과세자료 통보 내용으로만 나온다). 법원이 이 부분이 기간 안이라고 직접 말한 문장도 없다. 무신고이므로 기산일부터 7년 안의 처분이면(기산일이 2014. 9. 7. 이후이면) 기간 안이라는 부분만 증명했다. (하급심 확인 후, 하급심 문장은 대장에 넣지 않았다) 과세기간별 처분일은 원심 a7·a11에 있고 원심 a134·a135는 7년 경과 여부를 판단하지만, 신고기한이나 기산일 날짜는 원심·제1심에도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "부가가치세(가산세 포함)를 각각 결정ㆍ고지하였다" -/
  f1 : w.tax = .vat
  /-- [s17] 원문: "부가가치세(가산세 포함)를 각각 결정ㆍ고지하였다" -/
  f2 : w.levy = .principal
  /-- [s17] 원문: "피고는 원고에 대하여" -/
  f3 : w.liable = .taxpayer
  /-- [s17] 원문: "2021. 7. 22. 및 2021. 9. 6. 부가가치세(가산세 포함)를 각각 결정ㆍ고지하였다" -/
  f4 : w.assessed = 20210722 ∨ w.assessed = 20210906
  /-- [s44] 원문: "부가가치세를 신고하지 않았을 뿐" -/
  f5 : w.filedInTime = false
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.regime = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s44] 원문: "그 부가가치세 면제를 위하여 회계장부를 조작하는 등의 적극적 행위를 한 것으로는 볼 수 없다" -/
  a1 : ¬ w.fraudAct

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ∀ d, StartsOn w d → 19950101 ≤ d → 20210906 < d + 70000 → Within w := by
  have hnf : NonFiling w := ⟨hf.f5, fun ⟨ht, _⟩ => by simp [hf.f1] at ht⟩
  intro d hs h95 hlt
  refine within_of_seven w d hs hf.f3 (Or.inl hf.f2) (by simp [IG, hf.f1]) h95 (by simp [Plain, hf.f6]) hnf ?_
  cases hf.f4 with
  | inl h => rw [h]; exact Nat.lt_trans (by decide) hlt
  | inr h => rw [h]; exact hlt

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := .vat
    assessed := 20210722
    filedInTime := false }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl, Or.inl rfl, rfl, rfl⟩, ⟨fun h => h⟩⟩

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.Limitation.Cases.C2026Du30111
