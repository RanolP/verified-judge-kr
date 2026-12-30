import VerifiedJudgeKr.Civil.ProvisionalCancel.Rules

/-!
# 대구고등법원 2009-10-15 선고 2009카합5 (가압류 취소)

원문: precedent-kr `민사/하급심/대구고등법원_2009-10-15_2009카합5.md` (sha256 `36eba16540beca12…`).
문장 대장: `docs/prov288/ledger/2009카합5.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ProvisionalCancel.Cases.C2009KaHap5

namespace I1

/-!
## 쟁점 2009카합5-1 — 보정용

법원의 결론: 신청인이 든 취소사유가 없다
[s15] 원문: "위 가압류결정상의 피보전권리가 소멸 또는 변경되었다고 볼 아무런 이유가 없으므로, 신청인의 위 주장은 이유 없다"

**미증명** (rule_gap): [순환] 다툼은 본안 판결이 금전지급이 아니라 채권양도를 명한 것이 피보전권리의 소멸·변경인지이다(s15). ¬claimExtinguished는 그 판단 자체이므로 전제로 받지 않았다. 채권양도를 명한 판결도 부당이득반환의무를 전제로 한다는 이유는 규칙의 어휘로 옮길 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "위 가압류결정상의 피보전권리에 사정변경이 생겼다는 주장에 관하여 살피건대" -/
  f1 : w.ground = some .changed
  /-- [s15] 원문: "금전지급의무를 전제로 한 위 가압류결정상의 피보전권리에 사정변경이 생겼다는 주장에 관하여 살피건대" -/
  f2 : w.circumstance = some .claimGone
  /-- [s8] 원문: "채권가압류 신청을 하여 2007. 3. 28. 가압류결정을 받은 사실" -/
  f3 : w.measure = some .attachment
  /-- [s8] 원문: "채권가압류 신청을 하여 2007. 3. 28. 가압류결정을 받은 사실" -/
  f4 : w.form = some .decision

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ CancelGround w ↔ ¬ w.claimExtinguished := by
  simp only [CancelGround, hf.f1, Changed, hf.f2]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .changed
    circumstance := some .claimGone
    measure := some .attachment
    form := some .decision }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2009카합5-2 — 보정용

법원의 결론: 신청인이 든 취소사유가 없다
[s16] 원문: "46,365,459원을 초과하는 부분에 대한 이 사건 채권가압류결정은 이미 취소되었다 할 것이므로, 신청인의 위 주장 역시 이유 없다"

**미증명** (rule_gap): 46,365,459원을 넘는 부분은 가압류이의 사건의 확정된 결정으로 이미 취소되었다는 이유로 배척했다(s16). 이의절차에서 이미 취소된 부분의 취소를 다시 구하는 경우는 CancelGround에도 NoInterest의 stage에도 없다. 피보전권리가 소멸했는지는 판단하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "그 피보전권리가 소멸하였으므로, 사정변경을 이유로 취소되어야 한다는 주장에 관하여 살피건대" -/
  f1 : w.ground = some .changed
  /-- [s16] 원문: "그 피보전권리가 소멸하였으므로, 사정변경을 이유로 취소되어야 한다는 주장에 관하여 살피건대" -/
  f2 : w.circumstance = some .claimGone
  /-- [s8] 원문: "채권가압류 신청을 하여 2007. 3. 28. 가압류결정을 받은 사실" -/
  f3 : w.measure = some .attachment
  /-- [s8] 원문: "채권가압류 신청을 하여 2007. 3. 28. 가압류결정을 받은 사실" -/
  f4 : w.form = some .decision

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .changed
    circumstance := some .claimGone
    measure := some .attachment
    form := some .decision }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.ProvisionalCancel.Cases.C2009KaHap5
