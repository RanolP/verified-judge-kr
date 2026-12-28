import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 1998-08-31 선고 98마1535_1536 (채권압류및추심명령)

원문: precedent-kr `민사/대법원/대법원_1998-08-31_98마1535_1536.md` (sha256 `5318e534beb77248…`).
문장 대장: `docs/seiz246/ledger/98마1535_1536.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C98Ma1535_1536

namespace I1

/-!
## 쟁점 98마1535_1536-1 — 보정용

법원의 결론: 적법한 항고사유가 아니다
[s6] 원문: "적법한 항고사유는 될 수 없다고 할 것인바"

이 판결이 스스로 세운 법리로 증명함: deed_ground
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s6] 원문: "그 채무명의인 집행증서가 무권대리인의 촉탁에 의하여 작성되어 당연무효라고 할지라도 그러한 사유" -/
  f1 : w.ground = some .deedUnauthorized

theorem holding (w : World) (hf : Findings w) : ImproperGround w := by
  exact Or.inr (Or.inr (Or.inr hf.f1))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .deedUnauthorized }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C98Ma1535_1536
