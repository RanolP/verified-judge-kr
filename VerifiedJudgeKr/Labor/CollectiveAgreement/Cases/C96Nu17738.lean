import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 1997-06-13 선고 96누17738 (부당노동행위구제재심판정취소)

원문: precedent-kr `일반행정/대법원/대법원_1997-06-13_96누17738.md` (sha256 `6656cfa9625af574…`).
문장 대장: `docs/cba32/ledger/96누17738.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C96Nu17738

namespace I1

/-!
## 쟁점 96누17738-1 — 보정용

법원의 결론: 실효된 뒤에는 그 조항이 규율하지 않는다
[s11] 원문: "원고는 같은 해 10. 중순경부터는 참가인의 원직 복귀명령에 응하여야 할 것이므로"

이 판결이 스스로 세운 법리로 증명함: collective_clause_ends
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "위 단체협약은 1994. 7. 5.로서 약정 유효기간의 만료로 종료된 사실" -/
  f1 : w.agreedEnd = some 19940705
  /-- [s11] 원문: "노조대표의 전임규정은 새로운 단체협약 체결시까지 효력을 지속시키기로 약정한 규범적 부분도 아니어서" -/
  f2 : w.ext = some .noClause
  /-- [s10] 원문: "참가인은 1995. 1. 18. 원고에게 정식으로 원직 복귀명령을 하자" -/
  f3 : w.atDate = some 19950118
  /-- [s10] 원문: "위 단체협약상의 노조대표의 전임규정" -/
  f4 : w.clause = some .unionOfficer

theorem holding (w : World) (hf : Findings w) : NotPersists w := by
  exact ⟨Or.inl ⟨_, hf.f3, Or.inl ⟨_, hf.f1, by decide⟩, Or.inl ⟨hf.f2, Or.inr (Or.inl ⟨_, hf.f1, by decide⟩)⟩⟩, Or.inl hf.f4⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    agreedEnd := some 19940705
    ext := some .noClause
    atDate := some 19950118
    clause := some .unionOfficer }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 96누17738-2 — 보정용

법원의 결론: 문제 된 날에 단체협약이 실효되어 있다
[s11] 원문: "위 단체협약은 1994. 7. 5. 그 유효기간이 만료되어 그로부터 3개월이 지나서는 그 효력이 상실되었고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "위 단체협약은 1994. 7. 5.로서 약정 유효기간의 만료로 종료된 사실" -/
  f1 : w.agreedEnd = some 19940705
  /-- [s11] 원문: "노조대표의 전임규정은 새로운 단체협약 체결시까지 효력을 지속시키기로 약정한 규범적 부분도 아니어서" -/
  f2 : w.ext = some .noClause
  /-- [s10] 원문: "참가인은 1995. 1. 18. 원고에게 정식으로 원직 복귀명령을 하자" -/
  f3 : w.atDate = some 19950118

theorem holding (w : World) (hf : Findings w) : Lapsed w := by
  exact ⟨_, hf.f3, Or.inl ⟨_, hf.f1, by decide⟩, Or.inl ⟨hf.f2, Or.inr (Or.inl ⟨_, hf.f1, by decide⟩)⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    agreedEnd := some 19940705
    ext := some .noClause
    atDate := some 19950118 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Labor.CollectiveAgreement.Cases.C96Nu17738
