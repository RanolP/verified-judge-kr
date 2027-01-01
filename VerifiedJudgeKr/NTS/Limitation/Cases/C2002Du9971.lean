import VerifiedJudgeKr.NTS.Limitation.Rules

/-!
# 대법원 2004-02-13 선고 2002두9971 (납세고지처분취소)

원문: precedent-kr `세무/대법원/대법원_2004-02-13_2002두9971.md` (sha256 `37b3b37837e35426…`).
문장 대장: `docs/nts26/ledger/2002두9971.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Limitation.Cases.C2002Du9971

namespace I1

/-!
## 쟁점 2002두9971-1 — 보정용

법원의 결론: 부과제척기간이 지난 뒤의 처분이다(부과할 수 없다)
[s10] 원문: "증액경정처분인 이 사건 6차 처분이 제척기간을 도과한 후에 이루어진 무효의 처분인 이상"

**미증명** (no_facts): 6차 처분일을 적은 구절이 없다. '1997. 6. 11.이 지난 후에 이루어진 것'이라는 구절(s13)은 결론 자체여서 전제로 쓰지 않았다. 상속세 신고기한(기산일), 신고 여부, 신고의 흠을 적은 구절도 없어 기산일과 기간 길이를 규칙으로 끌어낼 수 없고, 법원이 밝힌 만료일(1997. 6. 11.)만 판단 전제로 옮겼다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "이 사건 상속세의 부과제척기간" -/
  f1 : w.tax = .inheritance

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "이 사건 상속세의 부과제척기간이 만료되는 1997. 6. 11." -/
  a1 : ∃ d n, StartsOn w d ∧ Period w d n ∧ d + 10000 * n = 19970612

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := .inheritance
    filingDue := 19920611
    assessed := 19981207 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl⟩, ⟨19920612, 5, ?_, ?_, by decide⟩⟩
  · exact startsOn_filing model 19920611 19920612 rfl (Or.inl rfl) (by simp [ReturnTax, model, World.base]) rfl ⟨fun _ => ⟨rfl, rfl⟩, fun _ => rfl⟩ rfl (by decide)
  · exact .ig1991base rfl (Or.inl rfl) (Or.inl rfl) (by decide) (by decide) rfl (by simp [ListedFlaw, model, World.base])

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2002두9971-2 — 보정용

법원의 결론: 부과제척기간이 지난 뒤의 처분이다(부과할 수 없다)
[s14] 원문: "이 또한 이 사건 상속세의 부과제척기간 만료일 후에 이루어진 것임이 역수상 명백하여 무효이므로"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "이 사건 5차 처분은 1998. 12. 7.에 이루어진 것으로서" -/
  f2 : w.assessed = 19981207
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.rulingFinal = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "이 사건 상속세의 부과제척기간이 만료되는 1997. 6. 11." -/
  a1 : ∃ d n, StartsOn w d ∧ Period w d n ∧ d + 10000 * n = 19970612

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Void w := by
  obtain ⟨d, n, hs, hp, he⟩ := ha.a1
  refine ⟨⟨d, n, hs, hp, ?_⟩, not_rulingSpecial_of_none w hf.f3⟩
  rw [he, hf.f2]
  decide

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := .inheritance
    filingDue := 19920611
    assessed := 19981207 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl⟩, ⟨19920612, 5, ?_, ?_, by decide⟩⟩
  · exact startsOn_filing model 19920611 19920612 rfl (Or.inl rfl) (by simp [ReturnTax, model, World.base]) rfl ⟨fun _ => ⟨rfl, rfl⟩, fun _ => rfl⟩ rfl (by decide)
  · exact .ig1991base rfl (Or.inl rfl) (Or.inl rfl) (by decide) (by decide) rfl (by simp [ListedFlaw, model, World.base])

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.Limitation.Cases.C2002Du9971
