import VerifiedJudgeKr.NTS.Penalty.Rules

/-!
# 대법원 1993-05-25 선고 92누14816 (등록세가산세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1993-05-25_92누14816.md` (sha256 `df2d5a8b143b6f0e…`).
문장 대장: `docs/nts48/ledger/92누14816.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Penalty.Cases.C92Nu14816

namespace I2

/-!
## 쟁점 92누14816-2 — hold-out(사후 검증)

법원의 결론: 가산세 부과가 적법하다(면제할 정당한 사유가 없다)
[s13] 원문: "원심의 인정 판단은 정당하여 수긍이 되고"

**미증명** (rule_gap): 다툼: 과세대상·과세표준이 확정되지 않았다는 사정이 정당한 사유인가. 판결문에서 결론을 가르는 것은 정당한 사유에 관한 이 사건 판단 자체뿐이고, 그보다 낮은 사실·판단에서 결론을 끌어내는 일반 법리가 없다. 그 판단을 전제로 받으면 순환이다. 원심의 "명확히 구별되어 있었다"·"신고하는 데 지장이 있다고 볼 수 없다"에서 정당한 사유 없음을 끌어내는 일반 법리가 없다. 위반 사실만 부분 증명한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "1990.5.23. 같은 해 3. 30.자 수용을 원인으로 원고 앞으로 소유권이전등기를 경료한 사실" -/
  f1 : w.registeredOn = some 19900523
  /-- [s13] 원문: "같은 해 6.29.에야 비로소 이를 신고납부한" -/
  f2 : w.paidOn = some 19900629

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Breach w := by
  exact Or.inr (Or.inr ⟨19900523, 19900629, hf.f1, hf.f2, by decide⟩)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    registeredOn := some 19900523
    paidOn := some 19900629 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.Penalty.Cases.C92Nu14816
