import VerifiedJudgeKr.NTS.Limitation.Rules

/-!
# 대법원 2019-08-30 선고 2016두62726 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2019-08-30_2016두62726.md` (sha256 `7d10c5da2a073610…`).
문장 대장: `docs/nts26/ledger/2016두62726.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Limitation.Cases.C2016Du62726

namespace I1

/-!
## 쟁점 2016두62726-1 — 검증용(사후 검증)

법원의 결론: 부과제척기간이 지난 뒤의 처분이다(부과할 수 없다)
[s21] 원문: "그 부과제척기간이 경과한 후의 것으로서 무효이다"

이 판결이 스스로 세운 법리로 증명함: separate_penalty, void_after_period
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "명의위장등록가산세 합계 411,880,610원을 부과" -/
  f1 : w.levy = .falseRegistration
  /-- [s13] 원문: "구 부가가치세법(2013. 6. 7. 법률 제11873호로 전부 개정되기 전의 것, 이하 같다) 제22조 제1항 제2호에 따른 명의위장등록가산세" -/
  f2 : w.tax = .vat
  /-- [s14] 원문: "이에 따라 피고는 원고에게, 2014. 3. 10. 당초처분에 추가하여 이 사건 사업장에 대한 2008년 제1기분부터 2013년 제1기분까지 명의위장등록가산세 합계 411,880,610원을 부과" -/
  f3 : w.liable = .taxpayer
  /-- [s14] 원문: "피고는 원고에게, 2014. 3. 10. 당초처분에 추가하여" -/
  f4 : w.assessed = 20140310
  /-- [s21] 원문: "이 사건 제1처분 중 2008년 제1기분 및 제2기분 각 명의위장등록가산세 부과처분" -/
  f5 : w.vatPeriod = some (2008, .first)
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.startShift = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.rulingFinal = none

theorem holding (w : World) (hf : Findings w) : Void w := by
  obtain ⟨hlo, hhi⟩ := vatStart_between w 2008 .first 20080726 20080809 (by decide)
  have hs : StartsOn w (nextDay (vatDueOn w 2008 .first)) :=
    .penaltyVat 2008 .first hf.f3 (by simp [Main, hf.f1]) hf.f2 hf.f6 hf.f5
  refine ⟨⟨_, 5, hs, .separatePenalty (Or.inl hf.f1) (Nat.le_trans (by decide) hlo), ?_⟩, not_rulingSpecial_of_none w hf.f7⟩
  rw [hf.f4]
  exact Nat.le_trans (Nat.add_le_add_right hhi _) (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    levy := .falseRegistration
    tax := .vat
    assessed := 20140310
    vatPeriod := some (2008, .first) }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2016두62726-2 — 검증용(사후 검증)

법원의 결론: 부과제척기간이 지난 뒤의 처분이다(부과할 수 없다)
[s21] 원문: "그 부과제척기간이 경과한 후의 것으로서 무효이다"

이 판결이 스스로 세운 법리로 증명함: separate_penalty, void_after_period
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "명의위장등록가산세 합계 411,880,610원을 부과" -/
  f1 : w.levy = .falseRegistration
  /-- [s13] 원문: "구 부가가치세법(2013. 6. 7. 법률 제11873호로 전부 개정되기 전의 것, 이하 같다) 제22조 제1항 제2호에 따른 명의위장등록가산세" -/
  f2 : w.tax = .vat
  /-- [s14] 원문: "이에 따라 피고는 원고에게, 2014. 3. 10. 당초처분에 추가하여 이 사건 사업장에 대한 2008년 제1기분부터 2013년 제1기분까지 명의위장등록가산세 합계 411,880,610원을 부과" -/
  f3 : w.liable = .taxpayer
  /-- [s14] 원문: "피고는 원고에게, 2014. 3. 10. 당초처분에 추가하여" -/
  f4 : w.assessed = 20140310
  /-- [s21] 원문: "이 사건 제1처분 중 2008년 제1기분 및 제2기분 각 명의위장등록가산세 부과처분" -/
  f5 : w.vatPeriod = some (2008, .second)
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.startShift = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.rulingFinal = none

theorem holding (w : World) (hf : Findings w) : Void w := by
  obtain ⟨hlo, hhi⟩ := vatStart_between w 2008 .second 20090126 20090209 (by decide)
  have hs : StartsOn w (nextDay (vatDueOn w 2008 .second)) :=
    .penaltyVat 2008 .second hf.f3 (by simp [Main, hf.f1]) hf.f2 hf.f6 hf.f5
  refine ⟨⟨_, 5, hs, .separatePenalty (Or.inl hf.f1) (Nat.le_trans (by decide) hlo), ?_⟩, not_rulingSpecial_of_none w hf.f7⟩
  rw [hf.f4]
  exact Nat.le_trans (Nat.add_le_add_right hhi _) (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    levy := .falseRegistration
    tax := .vat
    assessed := 20140310
    vatPeriod := some (2008, .second) }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2016두62726-3 — 검증용(사후 검증)

법원의 결론: 부과제척기간 안의 처분이다(쟁송 특례에 따른 처분 포함)
[s26] 원문: "이 사건 제1처분 중 부과제척기간이 도과하지 않은 2009년 제1기분 내지 2013년 제1기분 명의위장등록가산세 부과처분"

이 판결이 스스로 세운 법리로 증명함: separate_penalty
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "명의위장등록가산세 합계 411,880,610원을 부과" -/
  f1 : w.levy = .falseRegistration
  /-- [s13] 원문: "구 부가가치세법(2013. 6. 7. 법률 제11873호로 전부 개정되기 전의 것, 이하 같다) 제22조 제1항 제2호에 따른 명의위장등록가산세" -/
  f2 : w.tax = .vat
  /-- [s14] 원문: "이에 따라 피고는 원고에게, 2014. 3. 10. 당초처분에 추가하여 이 사건 사업장에 대한 2008년 제1기분부터 2013년 제1기분까지 명의위장등록가산세 합계 411,880,610원을 부과" -/
  f3 : w.liable = .taxpayer
  /-- [s14] 원문: "피고는 원고에게, 2014. 3. 10. 당초처분에 추가하여" -/
  f4 : w.assessed = 20140310
  /-- [s26] 원문: "2009년 제1기분 내지 2013년 제1기분 명의위장등록가산세 부과처분" -/
  f5 : ∃ y h, w.vatPeriod = some (y, h) ∧ 2009 ≤ y ∧ y ≤ 2013
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.startShift = none

theorem holding (w : World) (hf : Findings w) : Within w := by
  obtain ⟨y, h, hp, hy1, hy2⟩ := hf.f5
  have hs : StartsOn w (nextDay (vatDueOn w y h)) :=
    .penaltyVat y h hf.f3 (by simp [Main, hf.f1]) hf.f2 hf.f6 hp
  have hlo : 20090726 ≤ nextDay (vatDueOn w y h) := by
    have hy : y = 2009 ∨ y = 2010 ∨ y = 2011 ∨ y = 2012 ∨ y = 2013 := by omega
    rcases hy with rfl | rfl | rfl | rfl | rfl <;> cases h <;>
      exact (vatStart_between w _ _ 20090726 20140209 (by decide)).1
  refine ⟨_, 5, hs, .separatePenalty (Or.inl hf.f1) (Nat.le_trans (by decide) hlo), ?_⟩
  rw [hf.f4]
  exact Nat.lt_of_lt_of_le (by decide : 20140310 < 20090726 + 10000 * 5) (Nat.add_le_add_right hlo _)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    levy := .falseRegistration
    tax := .vat
    assessed := 20140310
    vatPeriod := some (2009, .first) }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl, rfl, ⟨2009, .first, rfl, by decide, by decide⟩, rfl⟩

#assert_no_extra_axioms consistent

end I3

end VJK.NTS.Limitation.Cases.C2016Du62726
