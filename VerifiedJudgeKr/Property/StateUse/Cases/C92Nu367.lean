import VerifiedJudgeKr.Property.StateUse.Rules

/-!
# 대법원 1992-09-22 선고 92누367 (변상금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1992-09-22_92누367.md` (sha256 `72237ac84b167878…`).
문장 대장: `docs/stateprop72/ledger/92누367.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Property.StateUse.Cases.C92Nu367

namespace I1

/-!
## 쟁점 92누367-1 — 검증용(사후 검증)

법원의 결론: 변상금 부과 대상이 아니다
[s10] 원문: "새로운 계약을 체결함이 없이 이를 계속 사용한 경우에는 그 적용이 없다 할 것이다"

**미증명** (no_facts): 적용된 국유재산법 제51조 제1항의 문언(만료 뒤 계속 점유한 자를 대상으로 적었는지)을 적은 구절이 없다. s10은 조항의 취지를 해석한 것이고 그것이 바로 다툰 점의 답이어서 expiryClause = some false의 출처로 쓰지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "국유재산법 제51조 제1항" -/
  f1 : w.regime = .state
  /-- [s10] 원문: "당초에는 국가로부터 대부받거나 유상사용허가를 받아 점유 사용하였으나 그 계약기간이 만료된 후 새로운 계약을 체결함이 없이 이를 계속 사용한" -/
  f2 : w.permit = some .expired
  /-- [s7] 원문: "1988.1.1.부터 1989.11.16.까지 계속 점유 사용하여 온 사실" -/
  f3 : w.useFrom = some 19880101
  /-- [s7] 원문: "1988.1.1.부터 1989.11.16.까지 계속 점유 사용하여 온 사실" -/
  f4 : w.useTo = some 19891116
  /-- [s7] 원문: "원고 회사의 공장용지의 일부로 점유해 오면서" -/
  f5 : w.use = some .direct

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.expiryClause ≠ some true → ¬ Liable w := by
  intro hne ⟨_, _, hu⟩
  simp only [Unpermitted, hf.f2, ExpiryCovered, hf.f1] at hu
  cases hc : w.expiryClause with
  | none =>
    simp only [hc, hf.f3] at hu
    obtain ⟨d, hd, hle⟩ := hu
    cases hd
    exact absurd hle (by decide)
  | some b =>
    simp only [hc] at hu
    subst hu
    exact hne hc

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    permit := some .expired
    useFrom := some 19880101
    useTo := some 19891116
    use := some .direct }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Property.StateUse.Cases.C92Nu367
