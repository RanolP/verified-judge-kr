import VerifiedJudgeKr.Property.StateUse.Rules

/-!
# 대법원 1988-02-23 선고 87누1046 (국유재산변상금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1988-02-23_87누1046.md` (sha256 `75d7b746a3bc64f4…`).
문장 대장: `docs/stateprop72/ledger/87누1046.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Property.StateUse.Cases.C87Nu1046

namespace I1

/-!
## 쟁점 87누1046-1 — 검증용(사후 검증)

법원의 결론: 항고소송의 대상인 행정처분이다
[s13] 원문: "행정소송의 대상이 되는 행정처분이라고 보아야 할 것이다"

이 판결이 스스로 세운 법리로 증명함: levy_is_disposition
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "국유재산법 제51조에 근거하여 국유재산사용 변상금부과처분을 한 이 사건" -/
  f1 : w.act = some .levySurcharge

theorem holding (w : World) (hf : Findings w) : AdminAct w := by
  exact Or.inl hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .levySurcharge }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Property.StateUse.Cases.C87Nu1046
