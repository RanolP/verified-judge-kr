import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 2004-01-05 선고 2003마1667 (채권압류및전부명령)

원문: precedent-kr `민사/대법원/대법원_2004-01-05_2003마1667.md` (sha256 `f486eb93f3ffa62d…`).
문장 대장: `docs/seiz246/ledger/2003마1667.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C2003Ma1667

namespace I1

/-!
## 쟁점 2003마1667-1 — 보정용

법원의 결론: 적법한 항고사유가 아니다
[s8] 원문: "이러한 원심의 판단에는 채권압류 및 전부명령에 대한 항고사유에 관한 법리를 오해하여 재판결과에 영향을 미친 위법이 있다고 할 것이므로"

이 판결이 스스로 세운 법리로 증명함: absent_ground
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "채무자가 제3채무자에게 이 사건 채권압류 및 전부명령의 대상이 되는 채권을 가지고 있지 아니하다는 이유만으로 제1심법원의 이 사건 채권압류 및 전부명령을 취소하고" -/
  f1 : w.ground = some .claimAbsentByDebtor
  /-- [s8] 원문: "이 사건 채권압류 및 전부명령" -/
  f2 : w.order = some .transfer

theorem holding (w : World) (hf : Findings w) : ImproperGround w := by
  exact Or.inr (Or.inl hf.f1)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .claimAbsentByDebtor
    order := some .transfer }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C2003Ma1667
