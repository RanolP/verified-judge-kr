import VerifiedJudgeKr.Civil.ProvisionalCancel.Rules

/-!
# 대법원 1962-08-30 선고 62다309 (가처분취소)

원문: precedent-kr `민사/대법원/대법원_1962-08-30_62다309.md` (sha256 `a2ea2f8383997a16…`).
문장 대장: `docs/prov288/ledger/62다309.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ProvisionalCancel.Cases.C62Da309

namespace I1

/-!
## 쟁점 62다309-1 — 보정용

법원의 결론: 신청인이 든 취소사유가 있다
[s11] 원문: "원심도 같은 취지로서 사정변경이 있는 것으로 인정 한 것으로 보여지니 논지는 이유 없고"

**미증명** (no_facts): 본안의 어느 판결에서 채권자가 패소했는지, 확정 전인지를 인정한 구절이 없다. s11의 제1심 패소 부분은 상고논지와 일반 법리다. 상급심에서 취소될 염려가 없다는 이 사건에 관한 구절도 "원심도 같은 취지"뿐이고, 이를 reversalUnlikely로 받으면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "원심도 같은 취지로서 사정변경이 있는 것으로 인정 한 것으로 보여지니" -/
  f1 : w.ground = some .changed
  /-- [s13] 원문: "위의 가처분결정은 피신청인의 이의 신청에 의하여" -/
  f2 : w.measure = some .injunction

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .changed
    measure := some .injunction }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 62다309-2 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 파기환송, 규칙 밖의 이유 등)
[s14] 원문: "원심은 신청인에게 이 점을 석명하여 신청인의 주장을 정리하여 심판하여야 함에 불구하고"

**미증명** (court_undetermined): 이의신청에 따른 변경판결로 효력을 잃은 가처분결정의 취소를 구할 수 있는지의 문제다. 대법원은 취소를 구하는 가처분결정이 현재 존재하지 않는다고 하면서도 석명하여 다시 심판하라고 환송했을 뿐 신청의 이익이나 취소 여부의 결론은 내지 않았다(s14·s15). 규칙의 stage에도 변경판결로 효력을 잃은 단계가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "위의 가처분결정은 피신청인의 이의 신청에 의하여" -/
  f1 : w.measure = some .injunction
  /-- [s13] 원문: "위1960년 6월 24일 가처분 결정" -/
  f2 : w.form = some .decision

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    measure := some .injunction
    form := some .decision }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.ProvisionalCancel.Cases.C62Da309
