import VerifiedJudgeKr.Civil.ProvisionalCancel.Rules

/-!
# 대법원 1984-10-23 선고 84다카935 (부동산가처분결정취소)

원문: precedent-kr `민사/대법원/대법원_1984-10-23_84다카935.md` (sha256 `45f6eb7a5ddb834c…`).
문장 대장: `docs/prov288/ledger/84다카935.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ProvisionalCancel.Cases.C84DaKa935

namespace I1

/-!
## 쟁점 84다카935-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 파기환송, 규칙 밖의 이유 등)
[s11] 원문: "피신청인이 본집행을 하지못할 장애가 있다는 등의 다른사정이 없는한 위 가처분의 피보전권리에 대한 보전의 필요성의 소멸로한 사정변경이 있다고 보아야 할 것"

**미증명** (court_undetermined): 대법원은 본집행을 하지 못할 장애 등 다른 사정이 없는 한 사정변경이 있다고 조건을 붙이고, 심리를 다하지 않았거나 이유불비라며 파기환송했다. 장애가 있는지(obstacle)는 판단하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "사정변경이 있다고 볼 수 없다고 판시한 것" -/
  f1 : w.ground = some .changed
  /-- [s11] 원문: "본안소송에서 승소판결을 받고 그 판결이 1978.6.13 확정되었음에도 불구하고 아직까지 그 본집행을 하지 아니하고 있는 것" -/
  f2 : w.circumstance = some .titleUnused
  /-- [s8] 원문: "처분금지가처분결정을 한 사실" -/
  f3 : w.measure = some .injunction
  /-- [s8] 원문: "처분금지가처분결정을 한 사실" -/
  f4 : w.form = some .decision
  /-- [m1] 원문: "민사소송법 제706조" -/
  f5 : w.citedAct = some .procedure

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .changed
    circumstance := some .titleUnused
    measure := some .injunction
    form := some .decision
    citedAct := some .procedure }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ProvisionalCancel.Cases.C84DaKa935
