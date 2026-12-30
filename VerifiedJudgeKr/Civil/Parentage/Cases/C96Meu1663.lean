import VerifiedJudgeKr.Civil.Parentage.Rules

/-!
# 대법원 1997-02-25 선고 96므1663 (친생자관계부존재확인등)

원문: precedent-kr `가사/대법원/대법원_1997-02-25_96므1663.md` (sha256 `7d2eb983897e7395…`).
문장 대장: `docs/parent847/ledger/96므1663.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Parentage.Cases.C96Meu1663

namespace I1

/-!
## 쟁점 96므1663-1 — 보정용

법원의 결론: 그 소(청구)는 허용되지 않는다
[s27] 원문: "친생자관계부존재확인을 구하는 이 사건 소가 부적법하다고 판단한 원심의 조치는 정당하고"

이 판결이 스스로 세운 법리로 증명함: burden_apart, denial_only
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s27] 원문: "친생자관계부존재확인을 구하는 이 사건 소" -/
  f1 : w.suit = some .nonParentage
  /-- [s20] 원문: "위 혼인 중에 포태하여 1990. 12. 25. 출생한 자" -/
  f2 : w.conception = some .inMarriage
  /-- [s24] 원문: "외관상 명백한 사정이 있었다는 점에 관한 아무런 주장입증이 없을 뿐 아니라" -/
  f3 : w.living = some .noneShown
  /-- [s24] 원문: "그 밖에 달리 위 친생자의 추정을 깨뜨릴 아무런 사정도 없다는 것이다" -/
  f4 : w.broken = some false
  /-- [s18] 원문: "1983. 11. 22. 혼인신고를 마친 법률상 부부" -/
  f5 : w.marriedOn = some 19831122
  /-- [s18] 원문: "1994. 6. 20. 협의이혼신고를 마쳤으나" -/
  f6 : w.marriageEnded = some 19940620
  /-- [s20] 원문: "1990. 12. 25. 출생한 자" -/
  f7 : w.childBorn = some 19901225

theorem holding (w : World) (hf : Findings w) : WrongAction w := by
  exact ⟨Or.inl hf.f1, presumed_of w hf.f2 (Or.inr (Or.inr hf.f3)), hf.f4, Or.inr (Or.inr ⟨19940620, 19901225, hf.f6, hf.f7, Or.inl (by decide)⟩)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    suit := some .nonParentage
    conception := some .inMarriage
    living := some .noneShown
    broken := some false
    marriedOn := some 19831122
    marriageEnded := some 19940620
    childBorn := some 19901225 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Parentage.Cases.C96Meu1663
