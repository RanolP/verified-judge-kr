import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 1996-12-23 선고 96다32768_32775_32782 (주주총회결의부존재확인등)

원문: precedent-kr `민사/대법원/대법원_1996-12-23_96다32768_32775_32782.md` (sha256 `754a0022ad0b7f15…`).
문장 대장: `docs/shmeet376/ledger/96다32768_32775_32782.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C96Da32768_32775_32782

namespace I1

/-!
## 쟁점 96다32768_32775_32782-1 — hold-out(사후 검증)

법원의 결론: 결의에 그런 하자가 없거나 치유되었다
[s17] 원문: "명의개서를 하지 아니한 원고에 대하여 주주총회소집통지를 하지 아니하였다고 하여 주주총회결의에 절차상의 하자가 있다고 할 수 없다"

**미증명** (rule_gap): 명의개서를 하지 않은 양수인에게는 통지하지 않아도 된다는 법리(제337조 제1항)가 규칙에 없다. 통지 범위를 주주 전원으로 옮기는 것은 다툰 점에 대한 법원의 결론을 받는 것이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "그 주주총회가 소집권자에 의하여 소집되어 개최된 이상" -/
  f1 : w.held = some true
  /-- [s19] 원문: "그 주주총회가 소집권자에 의하여 소집되어 개최된 이상" -/
  f2 : w.convenor = some .authorized

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    held := some true
    convenor := some .authorized }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 96다32768_32775_32782-2 — hold-out(사후 검증)

법원의 결론: 결의에 그런 하자가 없거나 치유되었다
[s19] 원문: "그러한 하자에다가 위 가.항에서 본 바와 같은 하자가 추가된다고 하여 그 결의가 무효 또는 부존재한 결의라고 볼 수 없다"

**미증명** (no_facts): 부존재사유가 없다고 하려면 대부분의 주주에게 통지를 빠뜨리지 않았다는 사실이 있어야 하는데, 통지 범위는 가정("하였다고 하더라도")으로만 나온다. 실제로 열렸고 소집권자가 소집했다는 부분만 증명한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "그 주주총회가 소집권자에 의하여 소집되어 개최된 이상" -/
  f1 : w.held = some true
  /-- [s19] 원문: "그 주주총회가 소집권자에 의하여 소집되어 개최된 이상" -/
  f2 : w.convenor = some .authorized
  /-- [s13] 원문: "피고 회사의 총발행주식 40,000주" -/
  f3 : w.total = some 40000

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ (w.held = some false ∨ (w.convenor = some .noAuthority ∧ w.boardDecided = some false)) := by
  simp [hf.f1, hf.f2]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    held := some true
    convenor := some .authorized
    total := some 40000 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.ShareholderMeeting.Cases.C96Da32768_32775_32782
