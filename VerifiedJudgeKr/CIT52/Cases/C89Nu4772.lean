import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 1990-07-24 선고 89누4772 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-07-24_89누4772.md` (sha256 `8f2adbfdee8bae86…`).
문장 대장: `docs/cit52/ledger/89누4772.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C89Nu4772

namespace I1

/-!
## 쟁점 89누4772-1 — hold-out(사후 검증)

법원의 결론: 부당행위계산으로 부인한다
[s29] 원문: "법인세법시행령 제46조 제2항 제9호에 해당한다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s28] 원문: "우회적이고도 다단계인 행위형식을 통하여 실제위 약속어음의 지급기일에야 변제된 위 대여금채권이 위 각 약속어음 발행일에 변제된 것처럼 회계처리함으로써" -/
  f3 : w.form = .other
  /-- [s11] 원문: "위 각 대여금을 1986.12.31. 장부상 회수된 것으로 처리한 것일 뿐" -/
  f4 : w.actDate = 19861231

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s28] 원문: "특수관계에 있는 소외 회사들에게는" -/
  a1 : Related w
  /-- [s28] 원문: "소외 회사들에게는 이익을 분여하는 한편" -/
  a2 : w.benefitConferred
  /-- [s31] 원문: "원고의 행위계산을 경제적 합리성이 없이 우회행위 또는 다단계행위형식을 빌어 조세의 부담을 경감 내지 배제시킨 것으로 본 것이어서 옳고" -/
  a3 : ¬ w.rational

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Denied w := by
  refine ⟨ha.a1, ?_, ha.a3⟩
  simp only [TypeMet, hf.f3]
  exact Or.inl ha.a2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    form := .other
    actDate := 19861231
    tiesFromTaxpayer := [.officerOrEmployee]
    benefitConferred := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl⟩, ⟨Or.inl ⟨.officerOrEmployee, by simp [model, World.base], by simp [TieQualifies]⟩, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C89Nu4772
