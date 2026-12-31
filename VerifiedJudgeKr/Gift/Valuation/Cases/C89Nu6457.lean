import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 1990-01-25 선고 89누6457 (상속세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-01-25_89누6457.md` (sha256 `a9f9017850d52f29…`).
문장 대장: `docs/inh60/ledger/89누6457.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C89Nu6457

namespace I1

/-!
## 쟁점 89누6457-1 — hold-out(사후 검증)

법원의 결론: 과세관청의 평가방법이 위법하다
[s15] 원문: "원심이 위와 같은 취지에서 이 사건 근저당권설정등기가 원인무효이므로 그 채권최고액을 상속재산의 가액으로 볼 수 없다고 한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: void_pledge
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "상속세법 제9조 제4항" -/
  f1 : w.act = some .old
  /-- [s15] 원문: "그 채권최고액을 상속재산의 가액으로 볼 수 없다" -/
  f2 : w.cause = .inheritance

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "이 사건 근저당권설정등기가 원인무효이므로" -/
  a1 : w.pledgeVoid

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ ClaimValueApplies w := by
  exact fun h => h.2.1 ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    cause := .inheritance
    pledge := some .standing
    pledgeVoid := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C89Nu6457
