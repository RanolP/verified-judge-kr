import VerifiedJudgeKr.PIT.Estimate.Rules

/-!
# 대법원 1983-06-14 선고 82누471 (물품세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1983-06-14_82누471.md` (sha256 `9b6de690715503d6…`).
문장 대장: `docs/pit80/ledger/82누471.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Estimate.Cases.C82Nu471

namespace I2

/-!
## 쟁점 82누471-2 — hold-out(사후 검증)

법원의 결론: 과세(쟁점에 관한 처분·원심)를 지지한다
[s13] 원문: "추계조사의 방법으로 결정할 것이라고 한 것은 결과적으로 정당하고"

이 판결이 스스로 세운 법리로 증명함: ground_admitted
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "추계결정한 점에 대하여는 다투지 아니한다고 하여" -/
  f1 : w.groundUndisputed = true

theorem holding (w : World) (hf : Findings w) : GroundAdmitted w := by
  exact hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    groundUndisputed := true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.Estimate.Cases.C82Nu471
