import VerifiedJudgeKr.NTS.Limitation.Rules

/-!
# 대법원 2013-12-12 선고 2013두7667 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-12-12_2013두7667.md` (sha256 `79a26b11473ec4df…`).
문장 대장: `docs/nts26/ledger/2013두7667.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Limitation.Cases.C2013Du7667

namespace I1

/-!
## 쟁점 2013두7667-1 — 보정용

법원의 결론: 부과제척기간 안의 처분이다(쟁송 특례에 따른 처분 포함)
[s16] 원문: "그에 관한 법인세의 부과제척기간은 10년이 된다"

**미증명** (no_facts): 기산일을 정할 구절이 없다. 2001 사업연도 법인세의 신고기한 날짜도, 부과할 수 있는 날도 판결문에 적혀 있지 않다(사업연도의 시작·끝도 없다). 처분일 2010. 4. 8.만 있다. 기간이 10년이라는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "2001 사업연도 법인세 3,585,798,310원" -/
  f1 : w.tax = .corporate
  /-- [s10] 원문: "2001 사업연도 법인세 3,585,798,310원" -/
  f2 : w.levy = .principal
  /-- [s10] 원문: "2010. 4. 8. 원고에게 2001 사업연도 법인세 3,585,798,310원 및 2004 사업연도 법인세 420,154,080원을 부과하는 이 사건 처분을 한 사실" -/
  f3 : w.liable = .taxpayer
  /-- [s10] 원문: "2010. 4. 8. 원고에게 2001 사업연도 법인세 3,585,798,310원 및 2004 사업연도 법인세 420,154,080원을 부과하는 이 사건 처분을 한 사실" -/
  f4 : w.assessed = 20100408
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.regime = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "구 국세기본법 제26조의2 제1항 제1호 소정의 ‘사기 기타 부정한 행위’에 해당하며" -/
  a1 : w.fraudAct
  /-- [s16] 원문: "이는 원고가 위와 같은 사기 기타 부정한 행위로 얻은 소득금액으로 보아야 하므로" -/
  a2 : w.evaded

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ∀ d, 19950101 ≤ d → Period w d 10 := by
  intro d hd
  refine .fraud hf.f3 (Or.inl hf.f2) ?_ hd ?_ (Or.inl ⟨ha.a1, ha.a2, ?_⟩)
  · simp [IG, hf.f1]
  · simp [Plain, hf.f5]
  · intro h
    rw [hf.f1] at h
    cases h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := .corporate
    assessed := 20100408
    fraudAct := True
    evaded := True }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl, rfl, rfl⟩, ⟨trivial, trivial⟩⟩

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2013두7667-2 — 보정용

법원의 결론: 부과제척기간 안의 처분이다(쟁송 특례에 따른 처분 포함)
[s16] 원문: "그에 관한 법인세의 부과제척기간은 10년이 된다"

**미증명** (no_facts): 기산일을 정할 구절이 없다. 2004 사업연도 법인세의 신고기한 날짜도, 부과할 수 있는 날도 판결문에 적혀 있지 않다(사업연도의 시작·끝도 없다). 처분일 2010. 4. 8.만 있다. 기간이 10년이라는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "2004 사업연도 법인세 420,154,080원" -/
  f1 : w.tax = .corporate
  /-- [s10] 원문: "2004 사업연도 법인세 420,154,080원" -/
  f2 : w.levy = .principal
  /-- [s10] 원문: "2010. 4. 8. 원고에게 2001 사업연도 법인세 3,585,798,310원 및 2004 사업연도 법인세 420,154,080원을 부과하는 이 사건 처분을 한 사실" -/
  f3 : w.liable = .taxpayer
  /-- [s10] 원문: "2010. 4. 8. 원고에게 2001 사업연도 법인세 3,585,798,310원 및 2004 사업연도 법인세 420,154,080원을 부과하는 이 사건 처분을 한 사실" -/
  f4 : w.assessed = 20100408
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.regime = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "구 국세기본법 제26조의2 제1항 제1호 소정의 ‘사기 기타 부정한 행위’에 해당하며" -/
  a1 : w.fraudAct
  /-- [s16] 원문: "이는 원고가 위와 같은 사기 기타 부정한 행위로 얻은 소득금액으로 보아야 하므로" -/
  a2 : w.evaded

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ∀ d, 19950101 ≤ d → Period w d 10 := by
  intro d hd
  refine .fraud hf.f3 (Or.inl hf.f2) ?_ hd ?_ (Or.inl ⟨ha.a1, ha.a2, ?_⟩)
  · simp [IG, hf.f1]
  · simp [Plain, hf.f5]
  · intro h
    rw [hf.f1] at h
    cases h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := .corporate
    assessed := 20100408
    fraudAct := True
    evaded := True }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl, rfl, rfl⟩, ⟨trivial, trivial⟩⟩

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.Limitation.Cases.C2013Du7667
