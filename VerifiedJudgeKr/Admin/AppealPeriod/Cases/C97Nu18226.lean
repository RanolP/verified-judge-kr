import VerifiedJudgeKr.Admin.AppealPeriod.Rules

/-!
# 대법원 1998-02-24 선고 97누18226 (택지초과소유부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1998-02-24_97누18226.md` (sha256 `aaa0c8a2e33fbb0a…`).
문장 대장: `docs/admappeal27/ledger/97누18226.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.AppealPeriod.Cases.C97Nu18226

namespace I1

/-!
## 쟁점 97누18226-1 — 검증용(사후 검증)

법원의 결론: 심판청구가 청구기간 안에 있었다(또는 기간이 지나지 않았다)
[s10] 원문: "원고가 이 사건 부과처분이 있음을 안 날은 1993. 9. 5.이라 하여 그 때부터 기산하여 행정심판 청구기간이 지나갔는지 여부를 따졌는바, 원심의 조치는 정당하고"

이 판결이 스스로 세운 법리로 증명함: known_means_actual
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "소외인이 1993. 8. 30. 그 곳에서 이 사건 택지초과소유부담금 납부고지서를 수령하고 같은 해 9. 5. 원고에게 이를 교부한 사실을 인정하고" -/
  f1 : w.known = some (.received 19930830 .guard)

theorem holding (w : World) (hf : Findings w) : ¬ ReceiptKnown w := by
  simp [ReceiptKnown, hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    known := some (.received 19930830 .guard) }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.AppealPeriod.Cases.C97Nu18226
