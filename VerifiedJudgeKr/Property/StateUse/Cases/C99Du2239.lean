import VerifiedJudgeKr.Property.StateUse.Rules

/-!
# 대법원 2000-10-13 선고 99두2239 (국유재산무단사용변상금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2000-10-13_99두2239.md` (sha256 `39369940df83102d…`).
문장 대장: `docs/stateprop72/ledger/99두2239.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Property.StateUse.Cases.C99Du2239

namespace I1

/-!
## 쟁점 99두2239-1 — 검증용(사후 검증)

법원의 결론: 납부고지에 산출 근거가 없어 위법하다
[s10] 원문: "부과·고지상의 절차를 위반하였음을 이유로 하여 이 사건 처분의 취소를 명한 원심의 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: notice_basis
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 국유재산법시행령(1997. 10. 1. 대통령령 제15487호로 개정되기 전의 것)" -/
  f1 : w.regime = .state
  /-- [s8] 원문: "위 납입고지서나 사전통지서의 어디에도 위 변상금의 산출근거에 대하여는 이를 명시하지 아니하였으므로" -/
  f2 : w.basisShown = some false

theorem holding (w : World) (hf : Findings w) : NoticeDefect w := by
  exact ⟨Or.inl hf.f1, hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basisShown := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Property.StateUse.Cases.C99Du2239
