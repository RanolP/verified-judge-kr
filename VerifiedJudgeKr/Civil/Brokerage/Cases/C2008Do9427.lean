import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2009-01-15 선고 2008도9427 (공인중개사의업무및부동산거래신고에관한법률위반)

원문: precedent-kr `형사/대법원/대법원_2009-01-15_2008도9427.md` (sha256 `7c581be07b9066f4…`).
문장 대장: `docs/broker33/ledger/2008도9427.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2008Do9427

namespace I1

/-!
## 쟁점 2008도9427-1 — 보정용

법원의 결론: 금지행위에 해당하지 않는다(죄가 성립하지 않는다)
[s10] 원문: "이 사건 각 세차장구조물 및 세차장 관련설비 일체는 위 각 법이 규정하고 있는 중개대상물이 될 수 없음에도 불구하고"

**미증명** (no_facts): 공소가 제기된 죄가 무등록 중개업인지 초과 보수인지 판결문에 나오지 않아 charge를 정할 수 없다. 목적물이 중개대상물이 아니라는 점은 증명된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "볼트만 해체하면 쉽게 토지로부터 분리·철거가 가능하므로" -/
  f1 : w.object = some .movableStructure
  /-- [s10] 원문: "피고인이 그 매매를 중개한" -/
  f2 : w.dealRole = some .intermediary

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ BrokerageAct w ∧ (w.charge = some .unregistered ∨ w.charge = some .overFee → ¬ Violation w) := by
  have ho := not_objectOk_of w hf.f1 (by simp [Obj.Covered])
  have hb := not_brokerageAct_of_object w ho
  refine ⟨hb, ?_⟩
  rintro (hc | hc) <;> simp only [Violation, hc]
  · exact fun v => hb v.2.2.1
  · exact fun v => ho v.2.1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .movableStructure
    dealRole := some .intermediary }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Brokerage.Cases.C2008Do9427
