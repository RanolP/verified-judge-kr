import VerifiedJudgeKr.Civil.ProvisionalCancel.Rules

/-!
# 대법원 1998-05-21 선고 97다47637 (가압류결정취소)

원문: precedent-kr `민사/대법원/대법원_1998-05-21_97다47637.md` (sha256 `aca5d8c755b20c7d…`).
문장 대장: `docs/prov288/ledger/97다47637.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ProvisionalCancel.Cases.C97Da47637

namespace I1

/-!
## 쟁점 97다47637-1 — 보정용

법원의 결론: 신청인이 든 취소사유가 없다
[s12] 원문: "그 본안소송이 취하 간주되었다는 사실만으로 이 사건 가압류결정 취소사유인 사정변경에 해당한다고 할 수는 없다"

**미증명** (rule_gap): [순환] 채권자가 보전의 의사를 포기했는지(abandoned)가 결론을 가르는 다툰 점이라 s12의 "포기하였다고 볼 수는 없으므로"를 전제로 받지 않았다. 취하간주 뒤 같은 소를 다시 제기했다는 사실에서 포기가 아니라는 결론을 끌어내는 규칙이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "이 사건 가압류결정 취소사유인 사정변경에 해당한다고 할 수는 없다" -/
  f1 : w.ground = some .changed
  /-- [s11] 원문: "1996. 9. 30. 그 소송이 취하된 것으로 간주되었으나" -/
  f2 : w.circumstance = some .suitWithdrawn
  /-- [s12] 원문: "피신청인이 다시 본안소송을 제기하여 그 피보전권리의 소송적 해결을 구하고 있음" -/
  f3 : w.suitState = some .live
  /-- [s11] 원문: "1995. 8. 17. 이 사건 가압류결정을 받았는데" -/
  f4 : w.measure = some .attachment
  /-- [s11] 원문: "1995. 8. 17. 이 사건 가압류결정을 받았는데" -/
  f5 : w.form = some .decision

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .changed
    circumstance := some .suitWithdrawn
    suitState := some .live
    measure := some .attachment
    form := some .decision }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ProvisionalCancel.Cases.C97Da47637
