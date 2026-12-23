import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 1995-02-03 선고 94다16359 (손해배상(산))

원문: precedent-kr `민사/대법원/대법원_1995-02-03_94다16359.md` (sha256 `9ab15b280d14a0b6…`).
문장 대장: `docs/tort766/ledger/94다16359.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C94Da16359

namespace I1

/-!
## 쟁점 94다16359-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(기산점·중단 등 심리 미진으로 파기환송)
[s11] 원문: "증거가치의 판단을 그르쳤거나 필요한 심리를 다하지 아니한 위법을 저지른 것이고"

**미증명** (court_undetermined): 대법원은 척골 신경지연마비 후유증이 1990. 12.에야 판명되었음을 '엿볼 수 있다'고 하면서, 사고 당시 그 후유증을 예상할 수 없었는지를 더 심리하라며 파기환송했다(s10, s11). 후유증 손해 부분의 안 날과 시효 완성 여부는 결론을 내지 않았다. 사고일(1988. 9. 4.)에 손해 및 가해자를 알았다는 원심 판단은 파기 대상이어서 전제로 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "원고들이 위 소외 1의 사용자인 피고는 위 소외 1의 불법행위로 말미암아 원고들이 입은 손해를 배상할 의무가 있다고 주장하고" -/
  f1 : w.basis = .tort
  /-- [s7] 원문: "1992. 12. 2.에 이르러서야 비로소 원고들이 이 사건 소를 제기하였음이 기록상 명백하므로" -/
  f2 : w.claimDate = some 19921202

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 19921202 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C94Da16359
