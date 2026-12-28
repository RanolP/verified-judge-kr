import VerifiedJudgeKr.Property.StateUse.Rules

/-!
# 대법원 2008-05-15 선고 2005두11463 (변상금추가부과고지처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2008-05-15_2005두11463.md` (sha256 `65823edb299c37bb…`).
문장 대장: `docs/stateprop72/ledger/2005두11463.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Property.StateUse.Cases.C2005Du11463

namespace I1

/-!
## 쟁점 2005두11463-1 — 보정용

법원의 결론: 부과 대상이고, 다툰 제외 사유에 해당하지 않는다
[s31] 원문: "원심의 위와 같은 사실인정과 판단은 옳고, 거기에 상고이유의 주장과 같은 선의점유자의 과실취득권에 관한 법리오해나 채증법칙 위배의 위법이 있다고 할 수 없다"

**미증명** (vocab_gap): 순환: 선의점유자로서 수익할 권리가 있어 변상금 의무가 없는지가 다툰 점이다. 그 배척을 ¬ otherJustified로 받으면 결론을 전제로 받는 것이다. 선의점유자의 과실취득권을 옮길 어휘와 규칙이 없다. 부분 증명은 원고가 점유했고 대부계약·사용허가가 없다는 본문 요건만 말한다. 다툰 점(선의점유자의 수익할 권리로 변상금 의무가 없어지는지)은 증명하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s31] 원문: "국유재산법 제51조 제1항에 따라" -/
  f1 : w.regime = .state
  /-- [s30] 원문: "이 사건 각 토지 및 건물을 물납받아 새로이 소유자로 된 국가" -/
  f2 : w.property = some .stateOwned
  /-- [s31] 원문: "그 때로부터 점유ㆍ사용한 부분" -/
  f3 : w.use = some .direct
  /-- [s30] 원문: "대부계약을 체결하거나 국가나 피고로부터 사용ㆍ수익허가 등을 받은 바 없으므로" -/
  f4 : w.permit = some .never
  /-- [s30] 원문: "국가로부터 관리ㆍ처분에 관한 사무를 위탁받은 피고" -/
  f5 : w.levier = some .entrusted

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Occupies w ∧ Unpermitted w := by
  refine ⟨?_, ?_⟩
  · simp [Occupies, hf.f3]
  · simp [Unpermitted, hf.f4]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    property := some .stateOwned
    use := some .direct
    permit := some .never
    levier := some .entrusted }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Property.StateUse.Cases.C2005Du11463
