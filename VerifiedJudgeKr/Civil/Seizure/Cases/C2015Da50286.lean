import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 2018-12-27 선고 2015다50286 (추심금)

원문: precedent-kr `민사/대법원/대법원_2018-12-27_2015다50286.md` (sha256 `a8cac93313b21dc2…`).
문장 대장: `docs/seiz246/ledger/2015다50286.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C2015Da50286

namespace I1

/-!
## 쟁점 2015다50286-1 — 보정용

법원의 결론: 결론을 내지 않았거나 이 영역의 결론이 아니다
[s32] 원문: "법리를 오해하여 필요한 심리를 다하지 아니함으로써 판결에 영향을 미친 잘못이 있다"

**미증명** (court_undetermined): 만기환급금이 납입보험료 총액을 넘는지, 하나의 보험계약인지를 심리하지 않았다는 이유로 파기환송했다. 이 사건 보험이 보장성보험인지는 정하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s24] 원문: "이 사건 보험에는 보장성보험과 저축성보험의 특성이 함께 있으므로" -/
  f1 : w.kind = some .insurance

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .insurance }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C2015Da50286
