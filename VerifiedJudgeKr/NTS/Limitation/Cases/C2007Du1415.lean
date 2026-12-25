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

이 판결이 스스로 세운 법리로 증명함: option_gain_unfiled
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "소득세법 제20조 제1항 제2호 나목 소정의 을종근로소득에 해당되고" -/
  f1 : w.tax = .income
  /-- [s31] 원문: "이 사건 주식매수선택권을 행사하여 취득한 이익에 대하여 신고기간 만료일인 2001. 5. 31.까지 과세표준신고서를 제출하지 아니한 사실을 인정한 다음, 피고가 그 부과제척기간인 2001. 6. 1.부터 7년 이내에 이 사건 처분을 하였음" -/
  f2 : w.levy = .principal
  /-- [s31] 원문: "원고가 2000. 4. 5. 이 사건 주식매수선택권을 행사하여 취득한 이익에 대하여" -/
  f3 : w.liable = .taxpayer
  /-- [s31] 원문: "신고기간 만료일인 2001. 5. 31.까지" -/
  f4 : w.filingDue = 20010531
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

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s23] 원문: "소득세법 제20조 제1항 제2호 나목 소정의 을종근로소득에 해당되고" -/
  a1 : w.classBWage

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Within w := by
  have hs : StartsOn w 20010601 := startsOn_filing w 20010531 20010601 hf.f3 (Or.inl hf.f2) (by simp [ReturnTax, hf.f1]) hf.f7 (fun _ => hf.f9) hf.f4 (by decide)
  have hp : Plain w 20010601 20150101 := by
    unfold Plain
    split
    · trivial
    · decide
    · decide
  have hn : NonFiling w := ⟨hf.f5, fun h => by
    have := h.2.1 ha.a1
    rw [hf.f8] at this
    cases this⟩
  refine within_of_seven w 20010601 hs hf.f3 (Or.inl hf.f2) (by simp [IG, hf.f1]) (by decide) hp hn ?_
  exact Nat.lt_of_lt_of_le hf.f6 (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    filingDue := 20010531
    filedInTime := false
    assessed := 20020101
    optionOn := some 20000405
    classBWage := True }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl, rfl, rfl, by decide, rfl, rfl, rfl⟩, ⟨trivial⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Limitation.Cases.C2007Du1415
