import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 1984-09-25 선고 84누457 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1984-09-25_84누457.md` (sha256 `b4720348a932f8b8…`).
문장 대장: `docs/nts14/ledger/84누457.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C84Nu457

namespace I1

/-!
## 쟁점 84누457-1 — hold-out(사후 검증)

법원의 결론: 과세처분이 위법하다
[s14] 원문: "그 한도내에서 실질과세의 원칙에 반하는 위법한 처분"

이 판결이 스스로 세운 법리로 증명함: gain_cap
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "기준시가에 의하여 평가한 양도차익 금 48,553,772원" -/
  f1 : w.assessedGain = some 48553772
  /-- [s13] 원문: "이 사건 부동산의 실제 양도가액을 금 35,373,000원이라고 확정" -/
  f2 : w.actualTransferPrice = some 35373000

theorem holding (w : World) (hf : Findings w) : GainExceedsActualPrice w := by
  exact ⟨48553772, 35373000, hf.f1, hf.f2, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    assessedGain := some 48553772,
    actualTransferPrice := some 35373000 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Substance.Cases.C84Nu457
