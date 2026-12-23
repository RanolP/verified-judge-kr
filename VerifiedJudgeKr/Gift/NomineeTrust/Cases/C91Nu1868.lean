import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 1991-05-28 선고 91누1868 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1991-05-28_91누1868.md` (sha256 `40a8f5de45fc7e4e…`).
문장 대장: `docs/gift45/ledger/91누1868.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C91Nu1868

namespace I1

/-!
## 쟁점 91누1868-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s27] 원문: "원심판결에는 채증법칙에 위배하여 증여를 은폐하여 증여세를 회피할 목적이 없었음이 입증되었다고 잘못 인정한 위법이 있다고 할 것이고"

**미증명** (court_undetermined): 대법원은 증여세 회피 목적이 없었음이 입증되었다고 본 원심의 사실인정이 경험법칙에 어긋난다(채증법칙 위배)는 이유로 파기환송했을 뿐, 회피 목적이 있었다거나 증여의제가 성립한다고 스스로 결론 내리지 않았다(s25~s27). 오히려 실질적 소유권을 넘겨주었을 개연성도 말하고 있어(s26) 실제소유자가 명의자와 다른지도 확정하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.lawAs = none
  /-- [s11] 원문: "1984.8.16. 원고 명의의 소유권이전등기가 마쳐졌으며" -/
  f3 : w.regDate = some 19840816
  /-- [s11] 원문: "원고 명의의 소유권이전등기가 마쳐졌으며" -/
  f4 : w.record = .landRegistry
  /-- [s10] 원문: "이 사건 부동산을 매수하고" -/
  f5 : w.asset = .land ∨ w.asset = .building

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Has w 3474 19820101 ∧ Target w ∧ Recorded w := by
  refine ⟨?_, ?_, ?_⟩
  · simp [Has, hf.f1, hf.f2, hf.f3]
  · rcases hf.f5 with h | h <;> simp [Target, Lacks, hf.f1, hf.f3, h]
  · simp [Recorded, hf.f4]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    regDate := some 19840816
    asset := .land
    record := .landRegistry }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.NomineeTrust.Cases.C91Nu1868
