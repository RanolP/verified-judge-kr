import VerifiedJudgeKr.NTS.GoodFaith.Rules

/-!
# 대법원 2006-06-29 선고 2005두2858 (관세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-06-29_2005두2858.md` (sha256 `bdd95e5eb8d695c7…`).
문장 대장: `docs/nts15/ledger/2005두2858.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.GoodFaith.Cases.C2005Du2858

namespace I1

/-!
## 쟁점 2005두2858-1 — 보정용

법원의 결론: 원칙 위반이 아니다
[s32] 원문: "원심의 이러한 사실인정과 판단은 정당하다"

**미증명** (other): [순환-B] 환급이 원고에 대한 견해표명인지가 다툼이고 그 판단 하나가 결론이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s32] 원문: "품목분류결정을 받고, 그 결정에 따라 이미 납부한 관세와 부가가치세를 환급하여 주었" -/
  f1 : w.reliedActs = [.other]

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s32] 원문: "위와 같은 사정만으로는" -/
  a1 : ¬ w.expressesView .other

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reliedActs := [.other] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2005두2858-2 — 보정용

법원의 결론: 원칙 위반이 아니다
[s32] 원문: "원심의 이러한 사실인정과 판단은 정당하다"

**미증명** (other): [순환-B] 환급 한 번은 견해표명 자체가 아니라 statement_not_practice를 그대로 쓰지 않았다. 일반적 수용 여부는 판단에 기댄다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s32] 원문: "품목분류결정을 받고, 그 결정에 따라 이미 납부한 관세와 부가가치세를 환급하여 주었" -/
  f1 : w.practiceGrounds = [.other]

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s32] 원문: "위와 같은 사정만으로는" -/
  a1 : ¬ w.acceptedBy .other

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    practiceGrounds := [.other] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.GoodFaith.Cases.C2005Du2858
