import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 1996-10-11 선고 96다24309 (결의부존재확인)

원문: precedent-kr `민사/대법원/대법원_1996-10-11_96다24309.md` (sha256 `e99b0910ae82bd34…`).
문장 대장: `docs/shmeet376/ledger/96다24309.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C96Da24309

namespace I1

/-!
## 쟁점 96다24309-1 — hold-out(사후 검증)

법원의 결론: 결의를 다투는 소가 부적법하거나 기간이 지났다
[s11] 원문: "이 사건 총회 결의의 효력을 다투는 이 사건 소의 이익이 없는 것으로 판단한 것은 옳고"

**미증명** (no_facts): 다툰 결의로 선임된 임원이 모두 지위를 잃었다는 사실이 적혀 있지 않다(후임 임원이 선출되었다는 말뿐이다). 새 결의가 "유효한" 것이라는 말도 법원의 결론이고 그 바탕 사실은 "판시와 같은 사실"로만 가리켜져 있어 후임 선임 결의에 하자가 없다는 전제로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "이 사건 총회에서의 임원개임 결의 이후에 새로운 유효한 주주총회 결의에 의하여 후임 임원이 선출되어 그 선임등기까지 마쳐진" -/
  f1 : w.successorsElected = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    successorsElected := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ShareholderMeeting.Cases.C96Da24309
