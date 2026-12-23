import VerifiedJudgeKr.NTS.Refund.Rules

/-!
# 대법원 2012-03-29 선고 2011두4855 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2012-03-29_2011두4855.md` (sha256 `c598a3b1eebe95b6…`).
문장 대장: `docs/nts45/ledger/2011두4855.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Refund.Cases.C2011Du4855

namespace I1

/-!
## 쟁점 2011두4855-1 — 보정용

법원의 결론: 경정청구가 적법하지 않다(쟁점이 된 요건을 갖추지 못했다)
[s14] 원문: "원고로서는 2002 사업연도 법인세신고에 의해 신고한 세액 범위 내에서는 더 이상 이를 다투거나 그에 불복하여 취소를 구할 수 없다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: original_open
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "이 사건 2002 사업연도 법인세" -/
  f1 : w.taxYear = some 2002
  /-- [s14] 원문: "그 법정신고기한인 2003. 3. 31." -/
  f2 : w.due = some 20030331
  /-- [s14] 원문: "2006. 12. 5. 이 사건 증액경정처분이 있었으므로" -/
  f3 : w.increaseDate = some 20061205
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.addlDue = none

theorem holding (w : World) (hf : Findings w) : ¬ OriginalOpen w := by
  apply not_originalOpen_of_past w 20030331 20061205 (Or.inr ⟨hf.f4, hf.f2⟩) hf.f3
  exact Or.inl (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxYear := some 2002
    due := some 20030331
    increaseDate := some 20061205 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2011두4855-2 — 보정용

법원의 결론: 경정청구의 적법 요건(쟁점이 된 요건)을 갖췄다
[s17] 원문: "원고는 이 사건 증액경정처분에 의하여 증액된 세액뿐만 아니라 당초 신고한 세액에 대해서도 취소를 구할 수 있다고 할 것임에도"

이 판결이 스스로 세운 법리로 증명함: original_open
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "이 사건 2004 사업연도 법인세" -/
  f1 : w.taxYear = some 2004
  /-- [s17] 원문: "그 법정신고기한인 2005. 3. 31." -/
  f2 : w.due = some 20050331
  /-- [s17] 원문: "2006. 12. 5. 이 사건 증액경정처분이 있었으므로" -/
  f3 : w.increaseDate = some 20061205
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.addlDue = none

theorem holding (w : World) (hf : Findings w) : OriginalOpen w := by
  exact ⟨20050331, 20061205, Or.inr ⟨hf.f4, hf.f2⟩, hf.f3, Or.inr ⟨Or.inr ⟨2004, hf.f1, by decide⟩, by decide⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxYear := some 2004
    due := some 20050331
    increaseDate := some 20061205 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.Refund.Cases.C2011Du4855
