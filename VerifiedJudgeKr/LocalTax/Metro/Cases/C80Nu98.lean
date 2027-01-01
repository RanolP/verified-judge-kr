import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 1981-07-28 선고 80누98 (등록세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1981-07-28_80누98.md` (sha256 `593adcffaf927b07…`).
문장 대장: `docs/metro13/ledger/80누98.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C80Nu98

namespace I1

/-!
## 쟁점 80누98-1 — hold-out(사후 검증)

법원의 결론: 중과하지 않는다
[s14] 원문: "등록세 중과세 대상이 되지 아니한다고 할 것이고"

이 판결이 스스로 세운 법리로 증명함: resale_building
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "법인 등의 설립 설치 전입에 따른 부동산 등기인가, 그 설립 설치 전입 이후의 부동산 등기인가의 여부에 따라" -/
  f1 : w.basis = .metroCorp
  /-- [s14] 원문: "등록세 중과세 대상이 되지 아니한다" -/
  f2 : w.tax = .registration
  /-- [m2] 원문: "동법시행령(1978.12.30 대통령령 제9274호) 제102조" -/
  f3 : w.decreeAsOf = some 9274
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.decreeBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.lawBefore = none
  /-- [s14] 원문: "토지상에 아파트를 건설하여 완공과 동시에 입주자들에게 양도하기 위한 부동산 취득에 관한 등기" -/
  f6 : w.usePurpose = some .buildAndSell

theorem holding (w : World) (hf : Findings w) : Removed w := by
  exact Or.inr (Or.inl ⟨⟨hf.f1, hf.f2⟩, Or.inl ⟨9274, hf.f3, by decide⟩, hf.f6⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeAsOf := some 9274
    usePurpose := some .buildAndSell }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C80Nu98
