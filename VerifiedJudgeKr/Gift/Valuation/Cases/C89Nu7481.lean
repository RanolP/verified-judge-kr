import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 1990-03-27 선고 89누7481 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-03-27_89누7481.md` (sha256 `b709186878a27e14…`).
문장 대장: `docs/inh60/ledger/89누7481.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C89Nu7481

namespace I1

/-!
## 쟁점 89누7481-1 — hold-out(사후 검증)

법원의 결론: 과세관청의 평가방법이 적법하다
[s9] 원문: "옳다고 하지 않을 수 없고 이를 비난하는 논지는 이유없다"

이 판결이 스스로 세운 법리로 증명함: pledge_until_transfer
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "상속세법 제9조 제4항" -/
  f1 : w.act = some .old
  /-- [s9] 원문: "원고들 명의의 소유권이전등기(증여)가 이루어지기 직전까지" -/
  f2 : w.cause = .gift
  /-- [s9] 원문: "원고들 명의의 소유권이전등기가 바로 그날에 그 등기에 앞서 같은 부동산 위에 있던 근저당권설정등기를 말소하고" -/
  f3 : w.pledge = some (.goneBefore 0)

theorem holding (w : World) (hf : Findings w) : PledgedProperty w := by
  have ho : OldLaw w := by simp [OldLaw, hf.f1]
  exact ⟨Or.inl ho, _, hf.f3, ho, hf.f2, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    cause := .gift
    pledge := some (.goneBefore 0) }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C89Nu7481
