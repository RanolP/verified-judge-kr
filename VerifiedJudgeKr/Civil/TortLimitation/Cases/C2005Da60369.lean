import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2008-02-28 선고 2005다60369 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2008-02-28_2005다60369.md` (sha256 `618412f4d3216f2f…`).
문장 대장: `docs/tort766/ledger/2005다60369.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2005Da60369

namespace I1

/-!
## 쟁점 2005다60369-1 — 보정용

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s74] 원문: "원고의 이 사건 손해배상채권의 시효기간이 10년이라고 한 원심의 판단은 위 법리에 따른 것이어서 정당하고"

**미증명** (no_facts): not_short_of_basis로 증명하려면 이 쟁점의 청구가 상법 제401조에 기한 것(w.basis = .directorThirdParty)이라는 인정사실 구절이 필요하다. 판결문에서 상법 제401조 청구를 말하는 곳은 법리 문장(s66-s73)과 피고들 주장을 소개한 구절(s36-s38)뿐이고, s74는 '위 법리에 따른 것'이라고만 한다. 청구원인을 직접 인정한 구절이 없어 전제로 옮기지 않았다.
-/

end I1

namespace I2

/-!
## 쟁점 2005다60369-2 — 보정용

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s82] 원문: "원심의 사실 인정은 모두 정당하고"

**미증명** (no_facts): 판결문에 피고 9, 10에 대한 권리행사일(소 제기일)을 말하는 구절이 없다. 안 날(2000. 9. 20.경)의 판단만 있어 그로부터 3년 안에 행사했는지를 끌어낼 수 없다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s81] 원문: "2000. 9. 20.경 비로소 원고가 허위의 선하증권 발행으로 인한 손해 및 가해자에 대하여 현실적이고도 구체적으로 인식하였다고 보고" -/
  a1 : ∃ k, w.knewOn k ∧ 20000901 ≤ k ∧ k ≤ 20000930

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    knewOn := fun d => d = 20000920 }

theorem consistent : Assessments model := by
  exact ⟨⟨20000920, rfl, by decide, by decide⟩⟩

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C2005Da60369
