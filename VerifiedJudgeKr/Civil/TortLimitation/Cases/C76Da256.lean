import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 1977-03-22 선고 76다256 (토지청산금)

원문: precedent-kr `민사/대법원/대법원_1977-03-22_76다256.md` (sha256 `80b6a3a2b225abeb…`).
문장 대장: `docs/tort766/ledger/76다256.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C76Da256

namespace I1

/-!
## 쟁점 76다256-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(기산점·중단 등 심리 미진으로 파기환송)
[s14] 원문: "위 재판일을 기준으로 따지어 소멸시효에 걸린 여부를 판단하여 보아야할 것이므로 원심에 환송한다"

**미증명** (court_undetermined): 대법원은 안 날을 1975.4.22로 보아야 한다고 판단했으나, 그날을 기준으로 시효에 걸렸는지는 원심이 판단하라며 파기환송했다. 소 제기일을 말하는 문장도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "원고들이 피고의 위법한 토지구획사업시행으로 입힌 손해를 불법행위를 원인으로 청구할 수 있다함" -/
  f1 : w.basis = .tort

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "위 대법원판결이 선고된 75.4.22에 알았다고 하여야 되리니" -/
  a1 : w.knewOn 19750422

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    knewOn := fun d => d = 19750422 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C76Da256
