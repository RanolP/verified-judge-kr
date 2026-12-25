import VerifiedJudgeKr.NTS.GoodFaith.Rules

/-!
# 대법원 2000-02-11 선고 98두2119 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2000-02-11_98두2119.md` (sha256 `2c57cd6cb43e89c2…`).
문장 대장: `docs/nts15/ledger/98두2119.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.GoodFaith.Cases.C98Du2119

namespace I1

/-!
## 쟁점 98두2119-1 — 보정용

법원의 결론: 원칙 위반이 아니다
[s19] 원문: "신의성실 원칙을 위반하였다는 원고의 주장을 배척한 원심의 조치는"

이 판결이 스스로 세운 법리로 증명함: registration_not_statement
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "부가가치세면세용 사업자등록증을 교부하고 수년간 면세사업자로서 한 부가가치세 신고를 받았다는" -/
  f1 : w.reliedActs = [.bizRegistration]

theorem holding (w : World) (hf : Findings w) : ¬ AuthorityBreach w := by
  exact no_authority_of_ministerial w (by simp [hf.f1, Act.ministerial])

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reliedActs := [.bizRegistration] }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 98두2119-2 — 보정용

법원의 결론: 원칙 위반이 아니다
[s20] 원문: "신의성실의 원칙이 적용될 수는 없다"

**미증명** (other): [순환-B] "일반론적 견해표명" 판단 하나가 결론이다. 상고심의 새 주장이라는 절차 사유도 함께 들었다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "위 세무신고 안내는" -/
  f1 : w.reliedActs = [.announcement]

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s20] 원문: "원고가 면세사업자에 해당한다는 점을 전제로 한 일반론적인 견해를 표명한 것에 불과하다" -/
  a1 : ¬ w.expressesView .announcement

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reliedActs := [.announcement] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.GoodFaith.Cases.C98Du2119
