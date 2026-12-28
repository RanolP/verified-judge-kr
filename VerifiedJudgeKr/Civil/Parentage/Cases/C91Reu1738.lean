import VerifiedJudgeKr.Civil.Parentage.Rules

/-!
# 서울고등법원 1992-04-14 선고 91르1738 (친생자관계부존재확인)

원문: precedent-kr `가사/하급심/서울고등법원_1992-04-14_91르1738.md` (sha256 `0211e05d94bb8ae7…`).
문장 대장: `docs/parent847/ledger/91르1738.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Parentage.Cases.C91Reu1738

namespace I1

/-!
## 쟁점 91르1738-1 — hold-out(사후 검증)

법원의 결론: 그 소(청구)는 허용되지 않는다
[s20] 원문: "원고의 이 사건의 소를 제기할 수 있는 권리는 이제 소멸되었다고 봄이 상당하다"

**미증명** (rule_gap): 법원은 원고가 30여 년 동안 소를 내지 않고 양친자관계를 묵인했으므로 신의칙상 실효(실권)의 법리로 소권이 소멸했다고 했다. 규칙은 소권 남용·실효를 다루지 않는다고 밝히고 있다. 규칙으로는 살아 있는 자를 상대로 한 소라 기간 제한이 없다는 것(기간 경과가 아님)만 나온다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "피고와 소외인 사이에 친생자관계부존재확인을 구하고 있고" -/
  f1 : w.suit = some .nonParentage
  /-- [s19] 원문: "원고는 소외인의 남동생으로서" -/
  f2 : w.plaintiff = some .third
  /-- [s16] 원문: "피고 또한 이 두 사람을 부모로 모시면서" -/
  f3 : w.defendant = some .livingParty
  /-- [s16] 원문: "1990.9.19. 소외인이 사망할 때까지" -/
  f4 : w.parentAlive = some false
  /-- [s16] 원문: "돌아가신 이후에는 그 제사를 모시고 있다" -/
  f5 : w.childAlive = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ Untimely w := by
  rintro (h | ⟨c, d, f, L, hc, _⟩ | ⟨e, f, hc, _⟩)
  · simp [OldDenialUntimely, hf.f1] at h
  · simp [clockOf, hf.f1, hf.f3] at hc
  · simp [clockOf, hf.f1, hf.f3] at hc

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    suit := some .nonParentage,
    plaintiff := some .third,
    defendant := some .livingParty,
    parentAlive := some false,
    childAlive := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Parentage.Cases.C91Reu1738
