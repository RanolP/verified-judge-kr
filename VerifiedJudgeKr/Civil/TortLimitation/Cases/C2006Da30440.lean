import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2008-04-24 선고 2006다30440 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2008-04-24_2006다30440.md` (sha256 `1cf6e1ffdf37745d…`).
문장 대장: `docs/tort766/ledger/2006다30440.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2006Da30440

namespace I1

/-!
## 쟁점 2006다30440-1 — 보정용

법원의 결론: 결론을 내지 않았다(기산점·중단 등 심리 미진으로 파기환송)
[s15] 원문: "원심은 원고가 위 제1심판결 선고시에 그 손해의 발생 등을 현실적·구체적으로 인식하였을 것이라고 단정하였으니, 이에는 단기소멸시효의 기산점에 관한 법리를 오해하여 판결의 결과에 영향을 미친 위법이 있고"

**미증명** (court_undetermined): 대법원은 원심이 형사 제1심판결 선고시(2000. 5. 23.)를 안 날로 단정한 것이 잘못이라며 파기환송했을 뿐 시효 완성 여부를 스스로 결론짓지 않았다. '관련 형사판결이 확정된 때에 비로소' 알았다고 볼 수 있다고 했으나(s14) 그 확정일도, 소 제기일도 판결문에 없다. 원심의 안 날·시효 완성 판단(s12)은 파기된 것이어서 전제로 쓸 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "피고는 그 소속공무원인 수사검사 등의 그와 같은 직무상 불법행위로 인하여 발생한 손해를 배상할 책임이 있다고 판시한 다음" -/
  f1 : w.debtor = .state
  /-- [s17] 원문: "불법체포로 인한 손해배상금청구 부분" -/
  f2 : w.basis = .tort

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    debtor := .state }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C2006Da30440
