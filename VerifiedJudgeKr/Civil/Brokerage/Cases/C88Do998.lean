import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 1988-08-09 선고 88도998 (변호사법위반(예비적으로 사기·사기미수),사문서위조,동행사,부동산중개업법위반)

원문: precedent-kr `형사/대법원/대법원_1988-08-09_88도998.md` (sha256 `513fd8bfe274a094…`).
문장 대장: `docs/broker33/ledger/88도998.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C88Do998

namespace I1

/-!
## 쟁점 88도998-1 — hold-out(사후 검증)

법원의 결론: 금지행위에 해당하지 않는다(죄가 성립하지 않는다)
[s13] 원문: "피고인의 행위는 알선·중개를 업으로 한 것으로 볼 수 없다고 판단하여"

이 판결이 스스로 세운 법리로 증명함: casual_not_business
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "부동산중개업법 제4조 위반의 공소사실" -/
  f1 : w.charge = some .unregistered
  /-- [s13] 원문: "피고인이 우연한 기회에 단 1회 건물전세계약의 중개를 하고" -/
  f2 : w.pattern = some .casualOnce
  /-- [s13] 원문: "건물전세계약의 중개를 하고" -/
  f3 : w.object = some .building
  /-- [s13] 원문: "수수료를 받은 사실은 인정되지만" -/
  f4 : w.feeActuallyReceived = some true

theorem holding (w : World) (hf : Findings w) : ¬ Violation w := by
  simp only [Violation, hf.f1]
  intro h
  have hb := h.2.2.2.1
  simp [Business, hf.f2] at hb

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := some .unregistered
    pattern := some .casualOnce
    object := some .building
    feeActuallyReceived := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Brokerage.Cases.C88Do998
