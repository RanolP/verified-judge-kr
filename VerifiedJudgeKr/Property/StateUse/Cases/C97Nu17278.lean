import VerifiedJudgeKr.Property.StateUse.Rules

/-!
# 대법원 2000-03-10 선고 97누17278 (국유재산변상금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2000-03-10_97누17278.md` (sha256 `a2860002ca96dfe4…`).
문장 대장: `docs/stateprop72/ledger/97누17278.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Property.StateUse.Cases.C97Nu17278

namespace I1

/-!
## 쟁점 97누17278-1 — 검증용(사후 검증)

법원의 결론: 부과 대상이고, 다툰 제외 사유에 해당하지 않는다
[s10] 원문: "권원이 없이 이 사건 건물을 사용·수익한 것이 된다는 취지인 원심의 판단 또한 옳다"

**미증명** (vocab_gap): 순환: 종전 임대차와 유익비상환청구권이 점유를 정당화하는지가 다툰 점이다. ¬ Justified w를 얻으려면 "사용·수익할 권원이 없다"는 결론을 ¬ otherJustified로 받아야 한다. 종전 소유자와의 임대차·유익비 사실을 옮길 어휘도, 그것이 국가에 대항하지 못한다는 규칙도 없다. 부분 증명은 원고가 국유 건물을 쓰고 있고 사용허가가 없다는 본문 요건만 말한다. 다툰 점(종전 소유자와의 임대차·유익비상환청구권이 점유를 정당화하는지)은 증명하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "국유재산법 제51조 제1항" -/
  f1 : w.regime = .state
  /-- [s8] 원문: "국유재산인 이 사건 대지 중 297㎡와 이 사건 건물" -/
  f2 : w.property = some .stateOwned
  /-- [s9] 원문: "국유재산인 이 사건 건물에서 스탠드바를 경영하면서 이를 사용·수익하고 있고" -/
  f3 : w.use = some .direct
  /-- [s9] 원문: "원고가 아무런 사용·수익허가 없이 국유재산인 이 사건 건물에서" -/
  f4 : w.permit = some .never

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
    permit := some .never }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Property.StateUse.Cases.C97Nu17278
