import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2011-03-10 선고 2010다13282 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2011-03-10_2010다13282.md` (sha256 `74eec0e691f4651f…`).
문장 대장: `docs/tort766/ledger/2010다13282.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2010Da13282

namespace I1

/-!
## 쟁점 2010다13282-1 — 보정용

법원의 결론: 결론을 내지 않았다(기산점·중단 등 심리 미진으로 파기환송)
[s26] 원문: "원고들이 현실적·구체적으로 인식할 수 있었던 시점이 언제인지를 더 심리한 후 피고의 소멸시효 항변의 당부에 관하여 판단하였어야 할 것이다"

**미증명** (court_undetermined): 대법원은 신설회사 설립일(2004. 1. 2.경)에 손해 및 가해자를 알았다는 원심 판단을 받아들이지 않고, 안 날이 언제인지 더 심리하라며 파기환송했다. 시효 완성 여부의 결론을 내지 않았고 안 날(knewOn)에 관한 이 법원의 판단 구절이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s24] 원문: "실질적 사주 개인에 대하여 위장폐업에 따른 불법행위책임을 묻는 것이므로" -/
  f1 : w.basis = .tort
  /-- [s20] 원문: "2009. 10. 12.에서야 원고들이 원심에 위자료청구를 추가한" -/
  f2 : w.claimDate = some 20091012

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 20091012 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C2010Da13282
