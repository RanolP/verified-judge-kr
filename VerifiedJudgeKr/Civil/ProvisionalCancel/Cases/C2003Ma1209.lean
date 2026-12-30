import VerifiedJudgeKr.Civil.ProvisionalCancel.Rules

/-!
# 대법원 2003-08-22 선고 2003마1209 (가처분취소)

원문: precedent-kr `민사/대법원/대법원_2003-08-22_2003마1209.md` (sha256 `7ee47d8c383d39b5…`).
문장 대장: `docs/prov288/ledger/2003마1209.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ProvisionalCancel.Cases.C2003Ma1209

namespace I1

/-!
## 쟁점 2003마1209-1 — 보정용

법원의 결론: 신청인이 든 취소사유가 있다
[s9] 원문: "민사집행법 제287조 제3항의 규정에 의하여 이 사건 가처분을 취소하여야 할 것이다"

**미증명** (rule_gap): 다툰 것은 가처분 신청을 대리한 소송대리인에게 한 제소명령 송달이 적법한지인데 규칙에 그 법리와 어휘가 없다. 제소명령이 정한 기간의 길이(ValidOrder)와 취소신청일도 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s6] 원문: "피신청인이 이 사건 제소명령을 송달받고도 소정의 기간 안에 본안의 소를 제기하고 이를 증명하는 서류를 제출하지 아니하였다는 이유로 이 사건 가처분 결정의 취소를 구하는 신청인의 이 사건 신청" -/
  f1 : w.ground = some .order
  /-- [s9] 원문: "이 사건 가처분 신청사건에서" -/
  f2 : w.measure = some .injunction
  /-- [s6] 원문: "이 사건 가처분 결정" -/
  f3 : w.form = some .decision
  /-- [s9] 원문: "피신청인이 이 사건 제소명령에서 지정된 기간 내에 소를 제기하고 그 사실을 증명하는 서류를 제출하지 아니한 이상" -/
  f4 : w.proofInTime = some false
  /-- [m1] 원문: "민사집행법 제287조" -/
  f5 : w.citedAct = some .execution

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ProofMissed w := by
  simp [ProofMissed, hf.f4]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .order
    measure := some .injunction
    form := some .decision
    proofInTime := some false
    citedAct := some .execution }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ProvisionalCancel.Cases.C2003Ma1209
