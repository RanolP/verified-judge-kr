import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 1977-09-28 선고 76다2386 (주주총회결의취소)

원문: precedent-kr `민사/대법원/대법원_1977-09-28_76다2386.md` (sha256 `e6e5bbd6bac054d2…`).
문장 대장: `docs/shmeet376/ledger/76다2386.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C76Da2386

namespace I1

/-!
## 쟁점 76다2386-1 — hold-out(사후 검증)

법원의 결론: 결의에 그런 하자가 없거나 치유되었다
[s12] 원문: "그 사유만으로서는 위 주주총회에서의 결의가 부존재한 것으로 볼 수는 없는 것이고"

**미증명** (no_facts): 소집통지가 누구에게 갔는지 말하는 구절이 없어 대부분의 주주에게 통지하지 않은 경우가 아니라는 것을 보일 수 없다(주주 전원의 출석만 인정되었다). 다투어진 하자(정관상 의장이 아닌 사람의 의사진행)를 적을 필드도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "위 주주총회에는 원고, 위 박대규와 위 이상준이가 출석하였고" -/
  f1 : w.held = some true
  /-- [s9] 원문: "상법 제366조 제2항 소정의 소수 주주에 의한 주주총회 소집 허가에 의하여 소집된 것" -/
  f2 : w.convenor = some .courtPermitted

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.held ≠ some false ∧ w.convenor ≠ some .noAuthority := by
  simp [hf.f1, hf.f2]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    held := some true
    convenor := some .courtPermitted }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ShareholderMeeting.Cases.C76Da2386
