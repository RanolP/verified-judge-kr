import VerifiedJudgeKr.Civil.Parentage.Rules

/-!
# 대법원 2000-08-22 선고 2000므292 (친생자관계부존재확인)

원문: precedent-kr `가사/대법원/대법원_2000-08-22_2000므292.md` (sha256 `1ae21a106ee85686…`).
문장 대장: `docs/parent847/ledger/2000므292.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Parentage.Cases.C2000Meu292

namespace I1

/-!
## 쟁점 2000므292-1 — 보정용

법원의 결론: 그 소(청구)는 허용되지 않는다
[s11] 원문: "친생자관계부존재확인을 구하는 이 사건 소는 부적법하다고 하지 않을 수 없다"

이 판결이 스스로 세운 법리로 증명함: burden_apart, denial_only
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "친생자관계부존재확인을 구하는 이 사건 소" -/
  f1 : w.suit = some .nonParentage
  /-- [s10] 원문: "피고 2는 소외 망인이 혼인 중에 포태하여 1957. 7. 21. 출생한 자" -/
  f2 : w.conception = some .inMarriage
  /-- [s10] 원문: "동거의 결여로 피고 1의 자를 포태할 수 없다는 것이 외관상 명백한 사정이 있었다는 점에 관한 아무런 주장·입증이 없을 뿐 아니라" -/
  f3 : w.living = some .noneShown
  /-- [s10] 원문: "달리 친생추정을 깨뜨릴 아무런 사정도 없음을 알 수 있다" -/
  f4 : w.broken = some false
  /-- [s10] 원문: "1953. 8. 25. 혼인신고를 마친" -/
  f6 : w.marriedOn = some 19530825
  /-- [s10] 원문: "1957. 7. 21. 출생한 자" -/
  f7 : w.childBorn = some 19570721
  /-- [s10] 원문: "소외 망인(이 사건 소 제기 이후인 1999. 5. 26. 사망)은 1953. 8. 25. 혼인신고를 마친 법률상 부부로 있었고" -/
  f8 : w.marriageEnded = some 19990526

theorem holding (w : World) (hf : Findings w) : WrongAction w := by
  exact ⟨Or.inl hf.f1, presumed_of w hf.f2 (Or.inr (Or.inr hf.f3)), hf.f4, Or.inr (Or.inr ⟨19990526, 19570721, hf.f8, hf.f7, Or.inl (by decide)⟩)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    suit := some .nonParentage
    conception := some .inMarriage
    living := some .noneShown
    broken := some false
    marriedOn := some 19530825
    childBorn := some 19570721
    marriageEnded := some 19990526 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Parentage.Cases.C2000Meu292
