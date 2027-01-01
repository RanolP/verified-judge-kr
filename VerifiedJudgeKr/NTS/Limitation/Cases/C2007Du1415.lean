import VerifiedJudgeKr.NTS.Limitation.Rules

/-!
# 대법원 2007-10-25 선고 2007두1415 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2007-10-25_2007두1415.md` (sha256 `ef6f8a8404d5de5f…`).
문장 대장: `docs/nts26/ledger/2007두1415.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Limitation.Cases.C2007Du1415

namespace I1

/-!
## 쟁점 2007두1415-1 — 보정용

법원의 결론: 부과제척기간 안의 처분이다(쟁송 특례에 따른 처분 포함)
[s31] 원문: "피고가 그 부과제척기간인 2001. 6. 1.부터 7년 이내에 이 사건 처분을 하였음은 역수상 분명하다는 이유로 원고의 주장을 배척한 것은 앞서 본 법리에 비추어 정당한 것으로 수긍이 간다"

이 판결이 스스로 세운 법리로 증명함: foreign_parent_option
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (13개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "소득세법 제20조 제1항 제2호 나목 소정의 을종근로소득에 해당되고" -/
  f1 : w.tax = .income
  /-- [s31] 원문: "이 사건 주식매수선택권을 행사하여 취득한 이익에 대하여 신고기간 만료일인 2001. 5. 31.까지 과세표준신고서를 제출하지 아니한 사실을 인정한 다음, 피고가 그 부과제척기간인 2001. 6. 1.부터 7년 이내에 이 사건 처분을 하였음" -/
  f2 : w.levy = .principal
  /-- [s31] 원문: "원고가 2000. 4. 5. 이 사건 주식매수선택권을 행사하여 취득한 이익에 대하여" -/
  f3 : w.liable = .taxpayer
  /-- [s31] 원문: "신고기간 만료일인 2001. 5. 31.까지 과세표준신고서를 제출하지 아니한 사실" -/
  f5 : w.filedInTime = false
  /-- [s31] 원문: "2001. 6. 1.부터 7년 이내에 이 사건 처분을 하였음은 역수상 분명하다" -/
  f6 : w.assessed < 20080601
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.startShift = none
  /-- [s31] 원문: "원고가 2000. 4. 5. 이 사건 주식매수선택권을 행사하여 취득한 이익" -/
  f8 : w.optionOn = some 20000405
  /-- [판결문 전체] 해당 표기가 없다. -/
  f9 : w.permitValidYear = none
  /-- [s31] 원문: "원고가 2000. 4. 5. 이 사건 주식매수선택권을 행사하여 취득한 이익" -/
  f10 : w.incomeYear = some 2000
  /-- [s31] 원문: "원고가 2000. 4. 5. 이 사건 주식매수선택권을 행사하여 취득한 이익" -/
  f11 : w.filer = .self
  /-- [s12] 원문: "소외 1 주식회사가 발행한 주식의 100%를 소유하고 있는 미국 소재 법인인" -/
  f12 : w.optionFromForeignParent = true
  /-- [판결문 전체] 해당 표기가 없다. -/
  f14 : w.unionSettled = none
  /-- [s16] 원문: "소외 1 주식회사에 계속 근무할 것과 주식매수선택권은 양도가 금지되며, 10년 이내에 행사하여야 한다는 조건으로" -/
  f13 : w.optionForWork = true

theorem holding (w : World) (hf : Findings w) : Within w := by
  obtain ⟨hlo, hhi⟩ := incomeStart_self w 2000 20010601 20010615 hf.f11 (by decide)
  have hs : StartsOn w (nextDay (incomeDueOn w 2000)) :=
    .incomeYear 2000 hf.f3 (Or.inl hf.f2) hf.f1 hf.f7 hf.f9 hf.f10 (by decide)
  have hp : Plain w (nextDay (incomeDueOn w 2000)) 20150101 := by
    unfold Plain
    split
    · trivial
    · exact Nat.lt_of_le_of_lt hhi (by decide)
    · exact Nat.lt_of_le_of_lt hhi (by decide)
  have hn : NonFiling w := ⟨hf.f5, fun h => by
    rcases h.2.1 (Or.inr ⟨20000405, hf.f8, hf.f12, hf.f13⟩) with h1 | ⟨_, h1⟩
    · rw [hf.f8] at h1
      cases h1
    · rw [hf.f14] at h1
      cases h1⟩
  refine within_of_seven w _ hs hf.f3 (Or.inl hf.f2) (by simp [IG, hf.f1]) (Nat.le_trans (by decide) hlo) hp hn ?_
  exact Nat.lt_of_lt_of_le hf.f6 (Nat.le_trans (by decide) (Nat.add_le_add_right hlo _))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    incomeYear := some 2000
    filedInTime := false
    assessed := 20020101
    optionOn := some 20000405
    optionFromForeignParent := true
    optionForWork := true }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl, rfl, by decide, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Limitation.Cases.C2007Du1415
