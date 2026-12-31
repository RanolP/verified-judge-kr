import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 2009-02-12 선고 2006다88234 (대여금및보증채무금)

원문: precedent-kr `민사/대법원/대법원_2009-02-12_2006다88234.md` (sha256 `f5f95981a2594866…`).
원심: 대전고등법원 2006-11-30 선고 2006나6926, precedent-kr `민사/하급심/대전고등법원_2006-11-30_2006나6926.md` (sha256 `450e803e9254c643…`).
문장 대장: `docs/seiz246/ledger/2006다88234.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C2006Da88234

namespace I1

/-!
## 쟁점 2006다88234-1 — 검증용(사후 검증)

법원의 결론: 변제의 효과는 제3채무자에게 송달된 때 생긴다
[s10] 원문: "위 전부명령이 제3채무자에게 송달된 때에 소급하여 피전부채권이 채권자에게 이전하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "전부명령이 제3채무자인 소외인에게 송달된" -/
  f1 : w.thirdServed = some true
  /-- [s9] 원문: "이 사건 전부명령이 확정됨에 따라" -/
  f2 : w.final = some true
  /-- [s9] 원문: "피전부채권인 피고의 소외인에 대한 근저당권부채권" -/
  f3 : w.claim = some .present
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.rectified = none
  /-- [s9] 원문: "이 사건 전부명령" -/
  f5 : w.order = some .transfer
  /-- [원심 대전고등법원 2006-11-30 선고 2006나6926 · a90] 원문: "송달된 날인 2004. 8. 13."
  상급심이 수긍함: [s11] "같은 액수만큼 변제로 인하여 확정적으로 소멸하였다고 본 것은 정당한 판단으로 수긍할 수 있다" -/
  f6 : w.servedOn = some 20040813

theorem holding (w : World) (hf : Findings w) : FromService w := by
  have hs : serviceDate w = some 20040813 := by simp [serviceDate, hf.f4, hf.f6]
  exact ⟨20040813, ⟨hf.f5, Or.inl ⟨_, hs⟩, Or.inl hf.f2, Or.inl hf.f3⟩, hs⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    order := some .transfer
    thirdServed := some true
    final := some true
    claim := some .present
    servedOn := some 20040813 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C2006Da88234
