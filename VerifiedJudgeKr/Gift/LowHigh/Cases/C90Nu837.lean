import VerifiedJudgeKr.Gift.LowHigh.Rules

/-!
# 대법원 1990-04-10 선고 90누837 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-04-10_90누837.md` (sha256 `d8cb818f962ed201…`).
문장 대장: `docs/gift35/ledger/90누837.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.LowHigh.Cases.C90Nu837

namespace I1

/-!
## 쟁점 90누837-1 — hold-out(사후 검증)

법원의 결론: 과세할 수 없다(처분이 위법하다)
[s9] 원문: "이러한 원심판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: close_friend_burden
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "상속세법 제34조의2 제1항" -/
  f1 : w.article = .ita34_2
  /-- [s9] 원문: "소외 1, 소외 2이 원고에게 이 사건 주식을 양도할 때" -/
  f2 : w.direction = .lowPurchase
  /-- [s9] 원문: "원고와 같은 직장에 없었을 뿐 아니라 원고와 친한 사실이 객관적으로 명백하다고 인정할 만한 증거도 없었으므로 원고가 위 소외인들과 특수관계에 있는 자임을 전제로 한 이 사건 증여세부과처분" -/
  f3 : w.grounds = [.direct .acquaintance]

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "원고와 같은 직장에 없었을 뿐 아니라 원고와 친한 사실이 객관적으로 명백하다고 인정할 만한 증거도 없었으므로" -/
  a1 : w.friendShown = some []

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
    friendShown := some [] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.LowHigh.Cases.C90Nu837
