import VerifiedJudgeKr.Gift.LowHigh.Rules

/-!
# 대법원 1987-01-20 선고 86누318 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-01-20_86누318.md` (sha256 `a00107a76056bede…`).
문장 대장: `docs/gift35/ledger/86누318.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.LowHigh.Cases.C86Nu318

namespace I2

/-!
## 쟁점 86누318-2 — hold-out(사후 검증)

법원의 결론: 과세할 수 없다(처분이 위법하다)
[s13] 원문: "양도인과 양수인(원고)과 사이에 친한 사실이 객관적으로 명백하다고 볼 증거가 없고 도리어 판시와 같은 사유를 들어 특히 친한 관계에 있지 아니하였다고 판단한 조치를 정당하게 수긍할 수 있고"

이 판결이 스스로 세운 법리로 증명함: close_friend_burden
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법(1981.12.31 법률 제3474호로 개정된 것) 제34조의2" -/
  f1 : w.article = .ita34_2
  /-- [s13] 원문: "양도인과 양수인(원고)과 사이에" -/
  f2 : w.direction = .lowPurchase
  /-- [s8] 원문: "소외인과 원고가 동일 직장관계로 인하여 친한 사실이 객관적으로 명백한 특수관계에 있음을 전제로 하는 피고의 이 사건 부과처분" -/
  f3 : w.grounds = [.reverse .acquaintance]
  /-- [s8] 원문: "원고와 소외인이 위 소외회사에 근무하기는 하였으나" -/
  f4 : Tie.acquaintance ∈ w.ties

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "원고와 소외인이 위 소외회사에 근무하기는 하였으나 위 소외인은 한때 위 소외 회사의 성남공장에 근무하다가 나중에 원고가 근무하는 본사로 전근이 되었고, 그들 상호간에 자주 업무연락을 한다거나 만나는 사이가 아니어서 서로 아는 처지에 불과할 뿐" -/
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
    grounds := [.reverse .acquaintance]
    ties := [.acquaintance]
    friendShown := some [.workplace] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.LowHigh.Cases.C86Nu318
