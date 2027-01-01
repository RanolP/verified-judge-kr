import VerifiedJudgeKr.NTS.Refund.Rules

/-!
# 대법원 2025-11-13 선고 2025두34152 (종합소득세경정거부처분취소[횡령금 추징 및 피해법인에의 환부가 종합소득세에 관한 후발적 경정청구사유에 해당하는지 문제된 사건])

원문: precedent-kr `세무/대법원/대법원_2025-11-13_2025두34152.md` (sha256 `544064ffdfd2b71c…`).
문장 대장: `docs/nts45/ledger/2025두34152.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Refund.Cases.C2025Du34152

namespace I1

/-!
## 쟁점 2025두34152-1 — 검증용(사후 검증)

법원의 결론: 경정청구가 적법하지 않다(쟁점이 된 요건을 갖추지 못했다)
[s23] 원문: "이러한 원심의 판단에 상고이유 주장과 같이 과세대상인 위법소득 및 구 국세기본법 제45조의2 제2항 등에서 정한 후발적 경정청구사유 등에 관한 법리를 오해한 잘못이 없다"

이 판결이 스스로 세운 법리로 증명함: embezzlement, embezzlement_restored
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "추징보전명령 및 위 형사판결 확정에 따른 본압류 이전이 각기 이루어져 추징금의 납부가 완료되었고 피해자인 위 회사들의 청구로 환부 결정이 내려진 사실" -/
  f1 : w.event = .embezzlementRestored
  /-- [s22] 원문: "원고가 실질적으로 운영하던 판시 10개 회사들의 돈을 횡령하였다는 업무상횡령 범행으로 기소되어 형사재판에서 부패재산몰수법 제6조 제1항 등에 따라 횡령금을 추징하는 내용의 유죄판결을 선고받아 그 판결이 그대로 확정된 사실" -/
  f2 : w.controllerInvolved = some true
  /-- [s22] 원문: "소득금액변동통지에 따라 이미 납부한 세액의 감액경정을 청구한 사실" -/
  f3 : w.incomeDisposed = some true
  /-- [s22] 원문: "소득금액변동통지에 따라 이미 납부한 세액의 감액경정을 청구한 사실" -/
  f4 : w.subject = .tax

theorem holding (w : World) (hf : Findings w) : ¬ w.exceptional → ¬ SubsequentOk w := by
  intro hx
  apply not_subsequent_of_not_ground
  simp only [Ground, hf.f1]
  exact fun h => hx (h.2 ⟨hf.f2, hf.f3⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    event := .embezzlementRestored
    controllerInvolved := some true
    incomeDisposed := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Refund.Cases.C2025Du34152
