import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 2021-11-05 선고 2021마251 (채권압류및전부명령)

원문: precedent-kr `민사/대법원/대법원_2021-11-05_2021마251.md` (sha256 `f21b0b83416804a7…`).
문장 대장: `docs/seiz246/ledger/2021마251.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C2021Ma251

namespace I1

/-!
## 쟁점 2021마251-1 — 검증용(사후 검증)

법원의 결론: 적법한 항고사유가 아니다
[s20] 원문: "이는 이 사건 면책결정 확정 후에 절차가 개시된 이 사건 채권압류 및 전부명령에 대하여 적법한 항고이유가 되지 아니한다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "채무자의 항고이유 주장과 같이 이 사건 면책결정의 확정으로 채무자의 이 사건 집행채권에 관한 책임이 면제되었다고 하더라도" -/
  f1 : w.ground = some .dischargeFinal
  /-- [s15] 원문: "채권자는 2021. 2. 19. 채무자를 상대로 한 울산지방법원 2015가단26596 대여금 청구사건의 집행력 있는 판결 정본과 울산지방법원 2015차1257 대여금 청구사건의 집행력 있는 지급명령 정본에 기하여 채무자가 제3채무자에 대하여 가지는 채권에 관하여 채권압류 및 전부명령을 신청하였다." -/
  f2 : w.filed = some 20210219
  /-- [s16] 원문: "제1심법원의 사법보좌관은 2021. 3. 9. 채권자의 신청에 따른 채권압류 및 전부명령을 하였다." -/
  f3 : w.ordered = some 20210309
  /-- [s20] 원문: "이 사건 면책결정 확정 후에 절차가 개시된 이 사건 채권압류 및 전부명령" -/
  f4 : w.afterDischarge = some true
  /-- [s20] 원문: "이 사건 채권압류 및 전부명령" -/
  f5 : w.order = some .transfer

theorem holding (w : World) (hf : Findings w) : ImproperGround w := by
  exact Or.inr (Or.inr (Or.inl ⟨hf.f1, hf.f4⟩))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .dischargeFinal
    filed := some 20210219
    ordered := some 20210309
    afterDischarge := some true
    order := some .transfer }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C2021Ma251
