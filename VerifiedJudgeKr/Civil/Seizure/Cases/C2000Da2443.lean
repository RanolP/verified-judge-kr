import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 2000-05-30 선고 2000다2443 (전부금)

원문: precedent-kr `민사/대법원/대법원_2000-05-30_2000다2443.md` (sha256 `4fdca565c7ea83ac…`).
문장 대장: `docs/seiz246/ledger/2000다2443.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C2000Da2443

namespace I1

/-!
## 쟁점 2000다2443-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았거나 이 영역의 결론이 아니다
[s9] 원문: "피고는 위 약정에 따른 지급으로 원고에게 대항할 수 있고"

**미증명** (rule_gap): 영역 밖: 제3채무자(도급인)가 송달 전에 한 임금 직접지급 약정을 항변으로 전부채권자에게 대항할 수 있는지가 쟁점이다. 규칙은 제3채무자의 항변을 담지 않고, 전부명령의 효력 자체는 다투지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고의 채권압류 및 전부명령이 피고에게 송달된 1998. 4. 11." -/
  f1 : w.servedOn = some 19980411
  /-- [s9] 원문: "원고의 채권압류 및 전부명령" -/
  f2 : w.order = some .transfer

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    order := some .transfer
    servedOn := some 19980411 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C2000Da2443
