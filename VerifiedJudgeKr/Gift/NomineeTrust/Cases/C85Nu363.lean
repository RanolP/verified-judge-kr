import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 1987-04-28 선고 85누363 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-04-28_85누363.md` (sha256 `b56d57bbc65f6a9f…`).
문장 대장: `docs/gift45/ledger/85누363.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C85Nu363

namespace I1

/-!
## 쟁점 85누363-1 — hold-out(사후 검증)

법원의 결론: 증여의제가 성립하지 않는다(과세 위법)
[s22] 원문: "현행 상속세법 제32조의 2는 적용될 여지가 없다 할 것인즉"

이 판결이 스스로 세운 법리로 증명함: unilateral
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "주주명부상에 동 회사 주식 100주의 소유자로" -/
  f1 : w.asset = .share
  /-- [s20] 원문: "주주명부상에 위 각 주식의 소유명의를 원고명의로 등재함으로서 주주명부에 그와 같이 기재되었을 뿐" -/
  f2 : w.record = .shareRegister
  /-- [s20] 원문: "원고에게 사전통지나 승낙을 받음이 없이 자기 마음대로 주주명부상에 위 각 주식의 소유명의를 원고명의로 등재" -/
  f3 : w.consent = some false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s20] 원문: "위 각 주식의 실질소유자인 명성그룹회장 소외 김철호" -/
  a1 : w.ownerDiffers

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Unilateral w := by
  exact hf.f3

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := .share
    record := .shareRegister
    consent := some false
    ownerDiffers := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.NomineeTrust.Cases.C85Nu363
