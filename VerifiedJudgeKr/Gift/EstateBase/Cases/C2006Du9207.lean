import VerifiedJudgeKr.Gift.EstateBase.Rules

/-!
# 대법원 2006-09-22 선고 2006두9207 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-09-22_2006두9207.md` (sha256 `7cc4321ed7e852af…`).
문장 대장: `docs/inh13/ledger/2006두9207.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.EstateBase.Cases.C2006Du9207

namespace I1

/-!
## 쟁점 2006두9207-1 — 보정용

법원의 결론: 그 항목 때문에 처분이 (적어도 일부) 위법하다(가산·산입할 수 없거나 공제하여야 한다)
[s12] 원문: "법 제13조 제1항의 상속세과세가액 산정에 관한 법리를 오해하여 판결 결과에 영향을 미친 위법이 있다고 할 것이므로"

**미증명** (vocab_gap): 초과액을 없는 것으로 보는 규정이 없는 판(FloorOff w)이라는 것을 끌어낼 수 없다. 판결문은 '상속세 및 증여세법'이라고만 적어 개정 표기가 없고 상속개시일도 없다. 판결문은 법 제13조 제1항의 내용(10년·5년 이내 증여 가산, 음수를 0으로 본다는 규정이 없음)을 직접 적어 어느 판인지 드러내지만, World에는 판을 정하는 사실이 개정 표기(lawBefore)와 상속개시일(death)뿐이어서 이를 옮길 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [s11] 원문: "이 사건 상속재산가액에서 채무 등을 차감하면 부(-)의 차감잔액이 발생하는 사실을 인정하면서도" -/
  f2 : w.debtsExceedEstate = true
  /-- [s11] 원문: "그 차감잔액이 없는 것으로 보아 생전 증여재산가액 전액이 상속세과세가액이 된다고 판단하였는바" -/
  f3 : w.excessTreatedAsNil = true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.debtsExceedEstate = true ∧ w.excessTreatedAsNil = true := by
  exact ⟨hf.f2, hf.f3⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    debtsExceedEstate := true
    excessTreatedAsNil := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.EstateBase.Cases.C2006Du9207
