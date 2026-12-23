import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 1979-06-26 선고 79다586 (손해배상)

원문: precedent-kr `민사/대법원/대법원_1979-06-26_79다586.md` (sha256 `2e513a5c028e4ac0…`).
문장 대장: `docs/tort766/ledger/79다586.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C79Da586

namespace I2

/-!
## 쟁점 79다586-2 — hold-out(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s17] 원문: "이 사건 손해배상청구권의 소멸시효가 완성되었다고 보지 아니한 원심판단결론을 정당하다 시인되고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "그 판시공무원의 그 판시와 같은 토지대장등본 또는 가옥대장 등본 발급에 관한 불법행위" -/
  f1 : w.basis = .tort
  /-- [s14] 원문: "이 사건 소가 제기되었음이 기록상 명백한 1976.6.21" -/
  f2 : w.claimDate = some 19760621
  /-- [s12] 원문: "토지대장이나 가옥대장의 비치·관리업무는 피고군의 사무였다고 판단하고 있는 바" -/
  f3 : w.debtor = .localGov

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s17] 원문: "이 사건의 피고로 될 가해자를 안 것이 이 사건 소의 제기일 부터 역산하여 3년 이전임을 단정할만한 아무런 자료가 없으니" -/
  a1 : ∀ k, w.knewOn k → 19730621 ≤ k

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ ShortLapsed w := by
  refine not_short_of_knew w 19760621 hf.f2 ?_
  intro k hk
  exact le_addYears_of_le (ha.a1 k hk) (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 19760621
    debtor := .localGov }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C79Da586
