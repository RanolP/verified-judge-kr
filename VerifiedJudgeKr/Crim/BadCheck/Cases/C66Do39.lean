import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 1966-02-22 선고 66도39 (부정수표단속법위반)

원문: precedent-kr `형사/대법원/대법원_1966-02-22_66도39.md` (sha256 `23bee706f0633836…`).
문장 대장: `docs/badcheck2/ledger/66도39.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C66Do39

namespace I1

/-!
## 쟁점 66도39-1 — hold-out(사후 검증)

법원의 결론: 그 조항의 죄가 성립한다(제2조 제4항의 소추조건은 따로 본다)
[s8] 원문: "부도가 될지도 모른다는 미필적인 범의가 있었다고 볼 것이라고 단정한 것은 상당하고"

**미증명** (other): 순환: 부도의 미필적 고의가 다툰 점인데, 예견했다는 것은 법원의 결론 구절로만 받을 수 있다. 규칙에는 자금 사정에서 예견을 끌어내는 부분이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "4월중에 발행한 선일자수표" -/
  f1 : w.act = some .delivered
  /-- [s8] 원문: "제시하여 자금부족으로 부도된것도 있고" -/
  f2 : w.refusal = some .shortFunds

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Issued w ∧ w.refusal = some .shortFunds := by
  exact ⟨hf.f1, hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .delivered
    refusal := some .shortFunds }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C66Do39
