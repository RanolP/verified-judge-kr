import VerifiedJudgeKr.Civil.Guarantee.Rules

/-!
# 대법원 1996-02-09 선고 94다38250 (보증채무금)

원문: precedent-kr `민사/대법원/대법원_1996-02-09_94다38250.md` (sha256 `33890e4255e0702d…`).
문장 대장: `docs/guar428/ledger/94다38250.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Guarantee.Cases.C94Da38250

namespace I1

/-!
## 쟁점 94다38250-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s14] 원문: "원고들이 입은 실손해액이 얼마인지의 여부를 확정한 다음 이에 따라 이 사건 원고 청구의 당부를 판단하여야 할 것임에도"

**미증명** (court_undetermined): 대법원은 예정액이 소외 회사가 부담할 손해배상 책임의 범위를 넘지 않는 한도에서만 보증책임이 있다고 했으나, 실손해액을 심리하라고 파기환송해 책임이 줄어드는지와 그 액을 정하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "동인이 1990. 9. 28.에 한 이 사건 원상복구공사 및 그 불이행시의 손해배상채무에 대한 보증행위" -/
  f1 : w.madeOn = 19900928
  /-- [s12] 원문: "피고에게 알리지 않은 채 원고와 사이에 위 원상복구채무 불이행시의 손해배상액을 금 5천만 원으로 예정하고" -/
  f2 : w.changed = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    madeOn := 19900928
    changed := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Guarantee.Cases.C94Da38250
