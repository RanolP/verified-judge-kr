import VerifiedJudgeKr.Civil.ProvisionalCancel.Rules

/-!
# 대법원 2008-07-10 선고 2008마332 (가압류취소)

원문: precedent-kr `민사/대법원/대법원_2008-07-10_2008마332.md` (sha256 `6a5b0da58c30a0e0…`).
문장 대장: `docs/prov288/ledger/2008마332.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ProvisionalCancel.Cases.C2008Ma332

namespace I1

/-!
## 쟁점 2008마332-1 — 보정용

법원의 결론: 신청인이 든 취소사유가 있다
[s20] 원문: "이 사건 가압류는 제소명령에서 정하여진 기간 이내에 본안의 소를 제기하지 아니한 경우에 해당하여 취소되어야 할 것임에도"

이 판결이 스스로 세운 법리로 증명함: withdrawal_refile
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "민사집행법 제287조에서 정한 제소명령 불이행에 따른 가압류 취소신청" -/
  f1 : w.ground = some .order
  /-- [s7] 원문: "결정이 송달된 날부터 14일 이내에 본안의 소를 제기하여 이를 증명하는 서류를 제출하라는 내용의 제소명령을 그 무렵 송달받고" -/
  f2 : w.orderDays = some 14
  /-- [s7] 원문: "2007. 1. 17.에 신청인 소유의 이 사건 부동산에 관한 이 사건 가압류결정의 피보전권리인 자재대금채권 187,464,800원의 지급을 구하는 본안의 소를 제기하고" -/
  f3 : w.suitOn = some 20070117
  /-- [s7] 원문: "2007. 6. 19. 먼저 제기한 이 사건 본안의 소를 취하하자" -/
  f4 : w.suitState = some .withdrawn
  /-- [s7] 원문: "신청인 소유의 이 사건 부동산에 관한 이 사건 가압류결정" -/
  f5 : w.measure = some .attachment
  /-- [m1] 원문: "민사집행법 제287조" -/
  f6 : w.citedAct = some .execution
  /-- [s7] 원문: "피신청인이 2007. 1. 2. 결정이 송달된 날부터 14일 이내에 본안의 소를 제기하여 이를 증명하는 서류를 제출하라는 내용의 제소명령을 그 무렵 송달받고" -/
  f7 : w.orderMade = some 20070102
  /-- [s7] 원문: "위 제소기간이 지난 뒤인 2007. 4. 3.에" -/
  f8 : w.periodOver = some true

theorem holding (w : World) (hf : Findings w) : CancelGround w := by
  simp only [CancelGround, hf.f1]
  exact Or.inl ⟨⟨hf.f6, _, Or.inr hf.f7, by decide⟩, by simp [ValidOrder, hf.f2], Or.inl hf.f8,
    Or.inl (by simp [NoLiveSuit, hf.f4])⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .order
    orderDays := some 14
    suitOn := some 20070117
    suitState := some .withdrawn
    measure := some .attachment
    citedAct := some .execution
    orderMade := some 20070102
    periodOver := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ProvisionalCancel.Cases.C2008Ma332
