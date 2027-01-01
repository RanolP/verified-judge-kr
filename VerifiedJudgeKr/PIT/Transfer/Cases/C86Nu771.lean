import VerifiedJudgeKr.PIT.Transfer.Rules

/-!
# 대법원 1987-04-28 선고 86누771 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-04-28_86누771.md` (sha256 `03e51b583b20d8a3…`).
문장 대장: `docs/pit88/ledger/86누771.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Transfer.Cases.C86Nu771

namespace I1

/-!
## 쟁점 86누771-1 — hold-out(사후 검증)

법원의 결론: 과세대상인 양도가 있다
[s11] 원문: "원심의 위와 같은 판단은 정당"

이 판결이 스스로 세운 법리로 증명함: contribution_time, onerous_examples
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "원고소유의 이 사건 토지" -/
  f1 : w.asset = some .realEstate
  /-- [s11] 원문: "동업계약을 체결함과 동시에 원고소유의 이 사건 토지를 출자한 것" -/
  f2 : w.form = some .partnershipContribution
  /-- [s11] 원문: "1981.6.1자로 소외 곽재훈 및 윤영한 외 4인과 사이에 연립주택의 신축 및 분양의 동업계약을 체결함과 동시에 원고소유의 이 사건 토지를 출자한 것" -/
  f3 : w.contributedOn = some 19810601

theorem holding (w : World) (hf : Findings w) : TransferMet w ∧ ContributionDate w = some 19810601 := by
  exact ⟨⟨by simp [InScope, hf.f1], by simp [Onerous, hf.f2]⟩, by simp [ContributionDate, hf.f2, hf.f3]⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := some .realEstate
    form := some .partnershipContribution
    contributedOn := some 19810601 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Transfer.Cases.C86Nu771
