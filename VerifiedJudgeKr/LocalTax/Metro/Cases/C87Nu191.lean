import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 1987-07-07 선고 87누191 (등록세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-07-07_87누191.md` (sha256 `4b4de1217e41ed2b…`).
문장 대장: `docs/metro13/ledger/87누191.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C87Nu191

namespace I1

/-!
## 쟁점 87누191-1 — hold-out(사후 검증)

법원의 결론: 중과한다(중과 처분이 적법하다)
[s15] 원문: "이는 등록세중과세대상인 등기에 해당한다고 할 것이니 같은 취지의원심판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: corp_own_acquisition
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [m3] 원문: "지방세법시행령 (1985.8.26 대통령령 제11751호로 개정) 제102조" -/
  f3 : w.decreeAsOf = some 11751
  /-- [s15] 원문: "원고법인의 설립이후 5년 이내에 취득한 부동산의 등기인 이상 이는 등록세중과세대상인 등기에 해당한다" -/
  f4 : w.basis = .metroCorp
  /-- [s15] 원문: "이는 등록세중과세대상인 등기에 해당한다" -/
  f5 : w.tax = .registration
  /-- [s15] 원문: "원고법인의 설립이후 5년 이내에 취득한 부동산의 등기" -/
  f6 : w.eventKind = .establishment
  /-- [s15] 원문: "원고법인이 그 업무인 여신행위와 관련하여 발생한 불량채권의 회수를 위한 방편으로 일시 경락취득한 부동산" -/
  f7 : w.acqLink = some .corpBusiness

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "원고법인의 설립이후 5년 이내에 취득한 부동산의 등기인 이상" -/
  a1 : Within5y w

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Scope w := by
  exact Or.inl (Or.inr (Or.inl ⟨⟨hf.f4, hf.f5⟩, ⟨by simp [decreeHas, hf.f2], Or.inr ⟨11751, hf.f3, by decide⟩⟩, ha.a1, by simp [hf.f7, hf.f6]⟩))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeAsOf := some 11751
    eventDate := some 19830101
    acqDate := some 19860101
    acqLink := some .corpBusiness }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨by constructor <;> simp [model, World.base], ⟨19830101, 19860101, rfl, rfl, by decide, by decide⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C87Nu191
