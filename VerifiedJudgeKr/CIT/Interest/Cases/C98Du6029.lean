import VerifiedJudgeKr.CIT.Interest.Rules

/-!
# 대법원 2000-02-08 선고 98두6029 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2000-02-08_98두6029.md` (sha256 `d0db975ae0f7bf48…`).
문장 대장: `docs/cit28/ledger/98두6029.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Interest.Cases.C98Du6029

namespace I1

/-!
## 쟁점 98두6029-1 — 보정용

법원의 결론: 손금불산입 대상에 해당하지 않는다
[s15] 원문: "같은 취지의 원심 판단은 정당하고"

**미증명** (no_facts): 문제된 사업연도를 말하는 문장이 판결문 전체에 없다(매각일 1990. 12. 27.만 있다). 사용제한 규칙은 사업연도가 있어야 적용된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "1989. 12. 5." -/
  f1 : w.acquired = some 19891205
  /-- [s11] 원문: "1990. 5. 8." -/
  f2 : w.restrictedFrom = some 19900508

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "그 취득 목적대로 사용하는 것은 사실상 불가능하게 된 것이나 다름없다" -/
  a1 : w.blocksPurpose

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    acquired := some 19891205
    restrictedFrom := some 19900508
    blocksPurpose := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Interest.Cases.C98Du6029
