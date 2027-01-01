import VerifiedJudgeKr.Civil.RehabFiling.Rules

/-!
# 대법원 2004-12-10 선고 2003두8814 (주민세부과처분무효확인)

원문: precedent-kr `세무/대법원/대법원_2004-12-10_2003두8814.md` (sha256 `bcb6d070105a932c…`).
문장 대장: `docs/rehab152/ledger/2003두8814.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RehabFiling.Cases.C2003Du8814

namespace I1

/-!
## 쟁점 2003두8814-1 — 보정용

법원의 결론: 인가결정으로 실권(면책)되었다
[s14] 원문: "회사정리계획 인가결정시에 실권되어 소멸하였다고 판단하였다"

이 판결이 스스로 세운 법리로 증명함: withheld_accrual
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "회사정리법 제208조 제9호 소정의" -/
  f1 : w.act = .cra
  /-- [s14] 원문: "근로소득세할 또는 이자소득세할 주민세는 원천징수의무자인 주식회사 세모가" -/
  f2 : w.cause = some .taxWithheld
  /-- [s14] 원문: "그 소득금액 또는 수입금액을 지급한 때인 1995.에서 1997. 사이에" -/
  f3 : ∃ d, w.causeOn = some d ∧ 19950101 ≤ d ∧ d ≤ 19971231
  /-- [s14] 원문: "1998. 2. 18.자 정리절차개시" -/
  f4 : w.commence = some 19980218
  /-- [s14] 원문: "제3회 관계인 집회일까지 법원에 이를 신고하지 아니하였으므로" -/
  f5 : w.filed = some false
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.filedOn = none
  /-- [s14] 원문: "같은 해 9. 15.의 회사정리계획 인가결정시에" -/
  f7 : w.confirmed = some true
  /-- [s18] 원문: "납부기한은 특별징수의무자가 특별징수세액을 소득세와 동시에 징수하였거나 징수할 날이 속하는 달의 다음달 10일이라고 해석되므로" -/
  f8 : ∃ d, w.dueOn = some (.statutory d) ∧ d ≤ 19980110

theorem holding (w : World) (hf : Findings w) : ForfeitBase w ∧ ¬ TaxCommon w := by
  obtain ⟨d, hd, _, hle⟩ := hf.f3
  refine ⟨⟨hf.f7, ?_, Or.inl hf.f1, Or.inl ?_⟩, ?_⟩
  · simp only [Rehab118, hf.f2, CauseBefore, hd, hf.f4]
    exact Or.inl (Nat.lt_of_le_of_lt hle (by decide))
  · simp only [NotFiled, hf.f6, hf.f5]
  · rintro ⟨_, hn⟩
    obtain ⟨e, he, hle2⟩ := hf.f8
    simp only [NotDue, he, hf.f4, Due.date] at hn
    rcases hn with h | ⟨h, _⟩
    · exact absurd (Nat.lt_of_lt_of_le h hle2) (by decide)
    · subst h; exact absurd hle2 (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .cra
    cause := some .taxWithheld
    causeOn := some 19970630
    commence := some 19980218
    filed := some false
    confirmed := some true
    dueOn := some (.statutory 19970710) }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.RehabFiling.Cases.C2003Du8814
