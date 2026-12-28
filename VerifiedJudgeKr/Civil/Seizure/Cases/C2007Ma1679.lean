import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 2008-01-31 선고 2007마1679 (채권압류및전부명령)

원문: precedent-kr `민사/대법원/대법원_2008-01-31_2007마1679.md` (sha256 `6fce2ca3edef9c93…`).
문장 대장: `docs/seiz246/ledger/2007마1679.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C2007Ma1679

namespace I1

/-!
## 쟁점 2007마1679-1 — 보정용

법원의 결론: 항고법원은 항고에 관한 재판을 정지해야 한다
[s10] 원문: "원심이 채무자에 대하여 개인회생절차가 개시되었음을 이유로 미확정 상태의 전부명령이 포함된 이 사건 결정에 대한 항고에 관한 재판을 정지하였다가 채무자에 대한 변제계획이 인가된 후 이 사건 결정을 취소하고 채권압류 및 전부명령신청을 기각한 것은 앞서 본 법리와 법령에 따른 것으로서 정당하고"

이 판결이 스스로 세운 법리로 증명함: rehab_suspend
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "위 전부명령이 확정되기 전인 2006. 4. 21. 이 사건 결정에 대하여 이의신청을 한 사실" -/
  f1 : w.final = some false
  /-- [s10] 원문: "2006. 4. 13. 채무자에 대하여 개인회생절차가 서울중앙지방법원 2006개회20545호로 개시되자 채무자는 이를 이유로" -/
  f2 : w.ground = some .rehabOpened

theorem holding (w : World) (hf : Findings w) : MustSuspend w := by
  exact ⟨hf.f1, Or.inr hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    final := some false
    ground := some .rehabOpened }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C2007Ma1679
