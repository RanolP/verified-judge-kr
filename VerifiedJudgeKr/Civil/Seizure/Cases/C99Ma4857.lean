import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 1999-10-06 선고 99마4857 (채권압류및전부명령)

원문: precedent-kr `민사/대법원/대법원_1999-10-06_99마4857.md` (sha256 `fbb5fc89b4f074cd…`).
문장 대장: `docs/seiz246/ledger/99마4857.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C99Ma4857

namespace I1

/-!
## 쟁점 99마4857-1 — 보정용

법원의 결론: 압류금지채권이 아니다
[s18] 원문: "이 사건 예금은 압류금지채권에 해당하지 아니한다고 한 원심의 판단은 대법원의 견해에 따른 것으로서 정당하다"

이 판결이 스스로 세운 법리로 증명함: deposit_converted
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "당시 이 사건 예금은 금 162,117,401원이 남아 있었다" -/
  f1 : w.kind = some .deposit
  /-- [s14] 원문: "1999. 3. 26. 채권압류 및 전부명령을 신청하였고" -/
  f2 : w.filed = some 19990326
  /-- [s14] 원문: "같은 달 29. 서울지방법원 북부지원으로부터" -/
  f3 : w.ordered = some 19990329
  /-- [s14] 원문: "위 채권압류 및 전부명령은 같은 달 31. 제3채무자에게 송달되었는데" -/
  f4 : w.servedOn = some 19990331
  /-- [s14] 원문: "위 채권압류 및 전부명령은 같은 달 31. 제3채무자에게 송달되었는데" -/
  f5 : w.order = some .transfer
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.basicProperty = none

theorem holding (w : World) (hf : Findings w) : NotExempt w := by
  exact .depositOld hf.f1 (by simp [hf.f6]) (Or.inl ⟨_, hf.f2, by decide⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .deposit
    filed := some 19990326
    ordered := some 19990329
    servedOn := some 19990331
    order := some .transfer }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 99마4857-2 — 보정용

법원의 결론: 채무자의 신청이 없으면 생활 상황 등을 이유로 압류명령을 취소할 수 없다
[s20] 원문: "채무자의 신청이 없음에도 불구하고 채권자와 채무자의 생활 상황 등 기타의 사정을 고려하여 이 사건 압류명령의 일부를 취소한 조치는 위 민사소송법 규정에 관한 법리를 오해하여"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "당시 이 사건 예금은 금 162,117,401원이 남아 있었다" -/
  f1 : w.kind = some .deposit
  /-- [s20] 원문: "채권자와 채무자의 생활 상황 등 기타의 사정을 고려하여 이 사건 압류명령의 일부를 취소한" -/
  f2 : w.modifiedForHardship = some true
  /-- [s19] 원문: "그러한 취지의 집행법원에 대한 채무자의 신청이 있었던 흔적을 찾아볼 수 없다" -/
  f3 : w.modRequested = some false

theorem holding (w : World) (hf : Findings w) : ModifyBarred w := by
  exact ⟨hf.f2, hf.f3⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .deposit
    modifiedForHardship := some true
    modRequested := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.Seizure.Cases.C99Ma4857
