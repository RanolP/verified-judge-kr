import VerifiedJudgeKr.Gift.LowHigh.Rules

/-!
# 대법원 1992-07-28 선고 92누5546 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-07-28_92누5546.md` (sha256 `53bca6071375ba02…`).
문장 대장: `docs/gift35/ledger/92누5546.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.LowHigh.Cases.C92Nu5546

namespace I1

/-!
## 쟁점 92누5546-1 — hold-out(사후 검증)

법원의 결론: 과세할 수 없다(처분이 위법하다)
[s9] 원문: "원심의 위 인정판단은 위에서 본 법리에 비추어 정당하고"

이 판결이 스스로 세운 법리로 증명함: close_friend_burden
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "상속세법 제34조의2 제1항" -/
  f1 : w.article = .ita34_2
  /-- [s9] 원문: "두 사람이 동일직장관계에 있는 사실은 인정할 수 있으나" -/
  f2 : Tie.acquaintance ∈ w.ties
  /-- [s9] 원문: "두 사람이 동일직장관계 등으로 인하여 서로 주식을 현저히 저렴한 가격으로 양수도 할 만큼 친한 사실이 객관적으로 명백하다는 점에 대하여 이를 인정할 증거가 없다는 이유로 이 사건 과세처분이 위법하다고 판단" -/
  f3 : w.grounds = [.direct .acquaintance]

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "두 사람이 동일직장관계에 있는 사실은 인정할 수 있으나 나아가 두 사람이 동일직장관계 등으로 인하여 서로 주식을 현저히 저렴한 가격으로 양수도 할 만큼 친한 사실이 객관적으로 명백하다는 점에 대하여 이를 인정할 증거가 없다" -/
  a1 : w.friendShown = some [.workplace]

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Unlawful w := by
  refine ⟨Or.inl hf.f1, by simp [hf.f3], ?_⟩
  intro g hg
  simp [hf.f3] at hg
  subst hg
  exact Or.inr ⟨hf.f1, _, ha.a1, by simp⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    article := .ita34_2
    grounds := [.direct .acquaintance]
    ties := [.acquaintance]
    friendShown := some [.workplace] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.LowHigh.Cases.C92Nu5546
