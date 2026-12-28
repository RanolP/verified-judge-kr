import VerifiedJudgeKr.Property.StateUse.Rules

/-!
# 대법원 2010-02-11 선고 2009두12730 (도로점용료부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2010-02-11_2009두12730.md` (sha256 `6d21e748aeb752f0…`).
문장 대장: `docs/stateprop72/ledger/2009두12730.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Property.StateUse.Cases.C2009Du12730

namespace I1

/-!
## 쟁점 2009두12730-1 — 검증용(사후 검증)

법원의 결론: 점용료의 기준 토지가 그르다
[s13] 원문: "이 사건 토지는 이 사건 도로에 대한 점용료 산정을 위한 기준토지가 될 수 없다고 할 것이다"

**미증명** (vocab_gap): 순환: 주유소 부지가 진출입로 점용의 주된 사용 목적과 같거나 비슷한 용도인지(refSimilarUse)가 바로 다툰 점이다. 그 부정을 판단 전제로 받지 않았다. 부지는 주유소 부지로, 도로는 차량 진출입로로 쓰인다는 사실은 있으나 두 용도를 견주는 어휘·규칙이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "구 도로법" -/
  f1 : w.regime = .road
  /-- [m5] 원문: "구 서울특별시 도로점용허가 및 점용료 징수조례(2008. 3. 12. 서울특별시조례 제4610호로 개정되기 전의 것) 제3조 [별표 1]" -/
  f2 : w.refRule = some .nearby

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ w.refSimilarUse → RefWrong w := by
  intro h
  simp only [RefWrong, hf.f2]
  exact Or.inr h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    regime := .road
    refRule := some .nearby }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Property.StateUse.Cases.C2009Du12730
