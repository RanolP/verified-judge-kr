import VerifiedJudgeKr.Gift.PublicInterest.Rules

/-!
# 대법원 2014-10-15 선고 2012두22706 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2014-10-15_2012두22706.md` (sha256 `aba942bb35c8741c…`).
문장 대장: `docs/gift48/ledger/2012두22706.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.PublicInterest.Cases.C2012Du22706

namespace I1

/-!
## 쟁점 2012두22706-1 — 보정용

법원의 결론: 그 과세(또는 다툼 있는 요건)는 적법하다
[s16] 원문: "원고들의 주장을 배척한 원심의 판단은 정당"

이 판결이 스스로 세운 법리로 증명함: unawareness_no_excuse
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "2009. 4. 22. 사망" -/
  f1 : w.inheritanceDate = some 20090422
  /-- [s11] 원문: "2010. 2. 27. 위 요청에 기하여" -/
  f2 : w.performDate = some 20100227
  /-- [s12] 원문: "원고들이 이 사건 주식의 존재를 몰랐다는 사정" -/
  f3 : w.excuse = some .unawareOfAsset
  /-- [s12] 원문: "공익신탁을 인수하였다고 볼 만한 자료가 없" -/
  f4 : w.trustPermit = some false

theorem holding (w : World) (hf : Findings w) : ¬ (TimelyRoute w ∨ TrustRoute w) := by
  intro h
  rcases h with ⟨i, p, hi, hp, hd⟩ | h
  · rw [hf.f1] at hi; cases hi
    rw [hf.f2] at hp; cases hp
    rcases hd with hd | hd
    · exact absurd hd (by decide)
    · rw [hf.f3] at hd; cases hd
  · unfold TrustRoute at h; rw [hf.f4] at h; cases h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    inheritanceDate := some 20090422
    performDate := some 20100227
    excuse := some .unawareOfAsset
    trustPermit := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.PublicInterest.Cases.C2012Du22706
