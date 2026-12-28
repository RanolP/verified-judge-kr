import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 1984-02-13 선고 84그4 (채권압류ㆍ전부명령)

원문: precedent-kr `민사/대법원/대법원_1984-02-13_84그4.md` (sha256 `395e744dd3d37c0e…`).
문장 대장: `docs/seiz246/ledger/84그4.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C84Geu4

namespace I1

/-!
## 쟁점 84그4-1 — 보정용

법원의 결론: 송달로 집행이 끝나 더 불복할 수 없다
[s12] 원문: "강제집행은 종료되었다고 할 것이니 그 기본이 되는 채무명의에 위법이 있다는 점을 들고 강제집행상의 불복방법으로 본건 전부명령에 대하여만 본건 특별항고는 이유없다고 할 것이다"

**미증명** (no_facts): 구법 적용(OldProcedure)을 보일 신청일·발령일·송달일을 전부명령의 날짜로 말하는 구절이 없다. 당사자 표시 부분의 원심 결정일(1983.12.13.)이 전부명령일로 보이나 판결문이 그렇게 말하지 않아 넣지 않았다. 양쪽에 대한 송달은 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "그 명령정본이 채무자 및 제3채무자에게 송달되었음이 분명하므로" -/
  f1 : w.thirdServed = some true
  /-- [s12] 원문: "그 명령정본이 채무자 및 제3채무자에게 송달되었음이 분명하므로" -/
  f2 : w.debtorServed = some true
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.rectified = none
  /-- [s12] 원문: "본건 전부명령" -/
  f4 : w.order = some .transfer

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ServedThird w ∧ w.debtorServed = some true := by
  exact ⟨Or.inr ⟨by simp [hf.f3], hf.f1⟩, hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    thirdServed := some true
    debtorServed := some true
    order := some .transfer }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C84Geu4
