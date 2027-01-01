import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 1970-05-26 선고 70다452 (손해배상)

원문: precedent-kr `민사/대법원/대법원_1970-05-26_70다452.md` (sha256 `d0e4799ffc91923d…`).
문장 대장: `docs/tort766/ledger/70다452.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C70Da452

namespace I2

/-!
## 쟁점 70다452-2 — hold-out(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s13] 원문: "단기소멸시효인 3년이 경과하지 않았음을 알 수 있는바 원판결이 위와 같은 취지에서 판단하였음은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "원고가 본건 소를 제기한 것이 1968.3.5이고" -/
  f1 : w.claimDate = some 19680305
  /-- [s13] 원문: "위 사망한 일시가 1965.4.2임이 기록상 분명하므로" -/
  f2 : w.bodyHarmOn = some 19650402

theorem holding (w : World) (hf : Findings w) : ShortInTime w := by
  exact ⟨19680305, hf.f1, not_done_of_unknown (n := 19650402) (fun e he => .beforeHarm _ hf.f2 he) (by decide)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 19680305
    bodyHarmOn := some 19650402 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C70Da452
