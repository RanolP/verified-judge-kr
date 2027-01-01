import VerifiedJudgeKr.PIT.Withholding.Rules

/-!
# 대법원 1984-03-13 선고 83누686 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1984-03-13_83누686.md` (sha256 `421485b70c431fd8…`).
문장 대장: `docs/pit127/ledger/83누686.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Withholding.Cases.C83Nu686

namespace I2

/-!
## 쟁점 83누686-2 — hold-out(사후 검증)

법원의 결론: 처분(또는 그 쟁점 부분)은 위법하다
[s30] 원문: "위와 같은 기재사항 일부를 누락한 징수처분은 위법한 것임을 면할 수 없다"

이 판결이 스스로 세운 법리로 증명함: notice_items
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "납세고지서에 과세표준, 세율 기타 세액산출근거 등을 명시하지 아니하여" -/
  f1 : w.noticeOmitsBasis = true
  /-- [s8] 원문: "병종배당 이자소득세" -/
  f2 : ∃ k, w.noticeTaxKind = some k ∧ (k = .interest ∨ k = .dividend)

theorem holding (w : World) (hf : Findings w) : w.special ≠ some true → CollectionNoticeDefective w := by
  intro hs
  obtain ⟨k, h1, h2⟩ := hf.f2
  refine ⟨⟨k, h1, ?_⟩, hf.f1, hs⟩
  rcases h2 with e | e <;> subst e <;> decide

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    noticeOmitsBasis := true
    noticeTaxKind := some .interest }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 83누686-3 — hold-out(사후 검증)

법원의 결론: 처분(또는 그 쟁점 부분)은 위법하다
[s30] 원문: "위와 같은 기재사항 일부를 누락한 징수처분은 위법한 것임을 면할 수 없다"

이 판결이 스스로 세운 법리로 증명함: notice_items
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "납세고지서에 과세표준, 세율 기타 세액산출근거 등을 명시하지 아니하여" -/
  f1 : w.noticeOmitsBasis = true
  /-- [s8] 원문: "갑종근로소득세" -/
  f2 : w.noticeTaxKind = some .wageA

theorem holding (w : World) (hf : Findings w) : w.special ≠ some true → CollectionNoticeDefective w := by
  intro hs
  exact ⟨⟨_, hf.f2, by decide⟩, hf.f1, hs⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    noticeOmitsBasis := true
    noticeTaxKind := some .wageA }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.PIT.Withholding.Cases.C83Nu686
