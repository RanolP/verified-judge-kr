import VerifiedJudgeKr.Civil.ProvisionalCancel.Rules

/-!
# 대법원 1995-08-25 선고 94다42211 (가처분결정취소)

원문: precedent-kr `민사/대법원/대법원_1995-08-25_94다42211.md` (sha256 `5a4df93c112b610b…`).
문장 대장: `docs/prov288/ledger/94다42211.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ProvisionalCancel.Cases.C94Da42211

namespace I1

/-!
## 쟁점 94다42211-1 — 보정용

법원의 결론: 신청인이 든 취소사유가 없다
[s11] 원문: "위 각하판결만으로 가처분을 취소할 수 있는 사정변경이 생겼다고는 할 수 없고"

**미증명** (no_facts): 규칙은 소각하만으로는 사정변경이 아니지만 채권자가 보전의 의사를 포기했으면 사정변경이라고 본다. 보전의 의사를 포기하지 않았다(¬ abandoned)는 구절이 없다. 보정된 본안소송을 제기해 승소했다는 사실(s11)에서 이를 끌어내는 규칙도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "사정변경이 있음을 전제로 하는 이 사건 가처분취소 신청이 이유 없다고 판단" -/
  f1 : w.ground = some .changed
  /-- [s11] 원문: "피신청인은 그 소송에서 단지 소송법상의 이유로 각하판결을 받은 것에 불과하고" -/
  f2 : w.circumstance = some .suitDismissed
  /-- [s8] 원문: "이 사건 부동산에 대하여 처분금지가처분 결정을 한 후" -/
  f3 : w.measure = some .injunction
  /-- [s8] 원문: "이 사건 부동산에 대하여 처분금지가처분 결정을 한 후" -/
  f4 : w.form = some .decision

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .changed
    circumstance := some .suitDismissed
    measure := some .injunction
    form := some .decision }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 94다42211-2 — 보정용

법원의 결론: 신청인이 든 취소사유가 없다
[s16] 원문: "피보전권리의 이행불능으로 이 사건 가처분을 취소하여야 할 사정변경이 생겼다고 하는 상고이유는 받아들일 수 없다"

**미증명** (vocab_gap): 순환: 피보전권리가 이행불능으로 소멸했는지(claimExtinguished)가 바로 다툰 점이라 "피보전권리가 존재한다고 본 원심의 판단은 정당"(s16)을 전제로 받지 않았다. 추심판결의 확정, 그 집행에 따른 등기가 실행되었다는 사정이 기록에 없는 점을 옮길 어휘가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "사정변경이 있음을 전제로 하는 이 사건 가처분취소 신청이 이유 없다고 판단" -/
  f1 : w.ground = some .changed
  /-- [s16] 원문: "피보전권리의 이행불능으로 이 사건 가처분을 취소하여야 할 사정변경이 생겼다고 하는" -/
  f2 : w.circumstance = some .claimGone
  /-- [s8] 원문: "이 사건 부동산에 대하여 처분금지가처분 결정을 한 후" -/
  f3 : w.measure = some .injunction
  /-- [s8] 원문: "이 사건 부동산에 대하여 처분금지가처분 결정을 한 후" -/
  f4 : w.form = some .decision

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .changed
    circumstance := some .claimGone
    measure := some .injunction
    form := some .decision }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.ProvisionalCancel.Cases.C94Da42211
