import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 1997-10-24 선고 97다20410 (양수금등)

원문: precedent-kr `민사/대법원/대법원_1997-10-24_97다20410.md` (sha256 `f581c5f1db2f26ea…`).
문장 대장: `docs/seiz246/ledger/97다20410.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C97Da20410

namespace I1

/-!
## 쟁점 97다20410-1 — 검증용(사후 검증)

법원의 결론: 전부명령은 효력이 있다(판결이 판단한 무효 사유가 서지 않는다)
[s14] 원문: "위 압류 및 전부명령의 송달시에 위 임차보증금 반환채권 중 금 55,000,000원이 소외 4에게 이전된 효력에 대하여는 아무런 영향이 없다고 할 것이고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "소외 4가 1994. 4. 27. 위 임차보증금 반환채권 중 금 55,000,000원 상당의 채권에 관하여 압류 및 전부명령을 받고" -/
  f1 : w.ordered = some 19940427
  /-- [s14] 원문: "위 임차보증금 반환채권 중 금 55,000,000원 상당의 채권에 관하여 압류 및 전부명령을 받고" -/
  f2 : w.seized = some 55000000
  /-- [s14] 원문: "위 명령은 그 무렵 피고에게 송달되고" -/
  f3 : w.thirdServed = some true
  /-- [s14] 원문: "그대로 확정되었으므로" -/
  f4 : w.final = some true
  /-- [s14] 원문: "소외 1로부터 동인의 피고에 대한 임차보증금 반환채권 170,000,000원 중" -/
  f5 : w.claim = some .present ∨ w.claim = some .conditional
  /-- [s14] 원문: "그 집행채권이 이미 소멸하였거나 소멸할 가능성이 있다고 하더라도 위 채권의 압류 및 전부명령의 효력에는 아무런 영향이 없다 할 것인바" -/
  f6 : w.objections = [.execClaimGone]
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.rectified = none
  /-- [s14] 원문: "압류 및 전부명령을 받고" -/
  f8 : w.order = some .transfer

theorem holding (w : World) (hf : Findings w) : Stands w := by
  refine ⟨⟨hf.f8, Or.inr ⟨by simp [hf.f7], hf.f3⟩, Or.inl hf.f4, hf.f5.elim Or.inl (fun h => Or.inr (Or.inl h))⟩, by simp [hf.f6], ?_⟩
  intro o ho
  rw [hf.f6] at ho
  cases List.mem_singleton.mp ho
  exact trivial

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    order := some .transfer
    ordered := some 19940427
    seized := some 55000000
    thirdServed := some true
    final := some true
    claim := some .present
    objections := [.execClaimGone] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C97Da20410
