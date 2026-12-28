import VerifiedJudgeKr.Civil.ProvisionalCancel.Rules

/-!
# 대법원 1985-04-09 선고 84다카2331 (사정변경으로인한가처분결정취소)

원문: precedent-kr `민사/대법원/대법원_1985-04-09_84다카2331.md` (sha256 `4259110055a4a200…`).
문장 대장: `docs/prov288/ledger/84다카2331.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ProvisionalCancel.Cases.C84DaKa2331

namespace I1

/-!
## 쟁점 84다카2331-1 — 보정용

법원의 결론: 신청인이 든 취소사유가 있다
[s13] 원문: "이와 같이 대위변제를 하여 집행에 착수할 수 있음에도 불구하고 착수하지 않고 있는 이상 보전의 필요성은 소멸되었다고 볼 수밖에 없으며"

**미증명** (rule_gap): [순환] 판결이 잔대금 변제와 상환으로 이행을 명한 것이어서 집행에 착수하지 못할 사정이 있는지(obstacle)가 바로 다툰 점이라, 대위변제를 하고 집행할 수 있었다는 s13의 판단을 전제로 받지 않았다. 집행채권에 붙은 조건, 반대의무의 이행 가능성, 이행 거절 사실을 옮길 어휘가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "사정변경에 해당한다는 이유로 이 사건 가처분의 취소를 구한데" -/
  f1 : w.ground = some .changed
  /-- [s13] 원문: "집행에 착수할 수 있음에도 불구하고 착수하지 않고 있는 이상" -/
  f2 : w.circumstance = some .titleUnused
  /-- [s9] 원문: "이 사건 가처분결정을 얻고 그 집행을 완료한 후" -/
  f3 : w.measure = some .injunction
  /-- [s9] 원문: "이 사건 가처분결정을 얻고 그 집행을 완료한 후" -/
  f4 : w.form = some .decision
  /-- [m1] 원문: "민사소송법 제706조" -/
  f5 : w.citedAct = some .procedure

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .changed
    circumstance := some .titleUnused
    measure := some .injunction
    form := some .decision
    citedAct := some .procedure }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ProvisionalCancel.Cases.C84DaKa2331
