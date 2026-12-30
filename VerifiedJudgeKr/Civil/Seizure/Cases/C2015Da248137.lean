import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 2016-03-24 선고 2015다248137 (배당이의)

원문: precedent-kr `민사/대법원/대법원_2016-03-24_2015다248137.md` (sha256 `f359b042cd61f071…`).
문장 대장: `docs/seiz246/ledger/2015다248137.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C2015Da248137

namespace I1

/-!
## 쟁점 2015다248137-1 — 검증용(사후 검증)

법원의 결론: 전부명령은 효력이 있다(판결이 판단한 무효 사유가 서지 않는다)
[s15] 원문: "그러한 사정만으로 위 각 채권압류 및 전부명령에 따라 위 조합원분담금채권이 전부채권자인 원고들에게 이전되는 효력이 부정되는 것은 아니라고 할 것이고"

**미증명** (no_facts): 두 전부명령이 제3채무자에게 송달되고 확정되었다는 사실 구절이 없다(확정되었다는 구절은 전부금 판결에 관한 것이다). 송달 당시 조합원분담금채권의 상태를 말하는 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "설령 이 사건 공정증서에 표시된 청구권의 기초가 되는 법률행위에 무효사유가 있다고 하더라도" -/
  f1 : w.objections = [.execClaimGone]
  /-- [s9] 원문: "각 채권압류 및 전부명령을 받았고" -/
  f2 : w.order = some .transfer

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ∀ o, o ∈ w.objections → Rebutted w o := by
  intro o ho
  rw [hf.f1] at ho
  cases List.mem_singleton.mp ho
  exact trivial

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    order := some .transfer
    objections := [.execClaimGone] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C2015Da248137
