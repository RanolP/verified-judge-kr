import VerifiedJudgeKr.PIT.Transfer.Rules

/-!
# 대법원 1986-09-09 선고 85누657 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1986-09-09_85누657.md` (sha256 `3275d47fcacda497…`).
문장 대장: `docs/pit88/ledger/85누657.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Transfer.Cases.C85Nu657

namespace I1

/-!
## 쟁점 85누657-1 — hold-out(사후 검증)

법원의 결론: 과세대상인 양도가 있다
[s9] 원문: "임의경매절차에 의하여 이 사건 부동산에 대한 경락허가 결정이 확정되고 그 대금이 완납된 것이라면 양도소득세 과세대상인 양도에 해당된다고 볼 것"

이 판결이 스스로 세운 법리로 증명함: no_private_undo
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "이 사건 부동산" -/
  f1 : w.asset = some .realEstate
  /-- [s7] 원문: "채권자인 위 소외인이 1982.1.13경 대구지방법원 안동지원에 이 사건 부동산에 관한 임의경매신청을 하여 같은해 5.4 그 자신이 이를 경락대금 30,000,000원에 경락" -/
  f2 : w.form = some .auction
  /-- [s7] 원문: "이 사건 부동산이라 한다)을 소유하던중" -/
  f3 : w.taxpayerOwned = true
  /-- [s7] 원문: "동 소외인은 위 금원을 지급받는 즉시 원고에게 이 사건 부동산에 관하여 경료된 위 경락으로 인한 소유권이전등기 및 위 추가담보물에 경료된 근저당권설정등기의 각 말소등기절차를 이행하는 등 내용의 법정화해를 하였고" -/
  f4 : w.undo = .laterAgreement
  /-- [s7] 원문: "소유하던중 1980.8.26 소외 김명화에게 채권최고액을 금15,000,000원으로 한 근저당권설정등기를 설정하여 준" -/
  f5 : w.disposer = .owner

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "이건 경락이 유효한 이상" -/
  a1 : ¬ w.takingFlawed
  /-- [s9] 원문: "이건 경락이 유효한 이상" -/
  a2 : ¬ Ineffective w

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Transfer w := by
  refine ⟨⟨by simp [InScope, hf.f1], by simp [Onerous, hf.f2, hf.f3]⟩, ?_, ?_, ?_⟩
  · simp [Undone, hf.f4, ha.a1]
  · intro h; rcases h with h | h
    · exact ha.a2 (Or.inr ⟨_, h⟩)
    · exact ha.a2 h.1
  · simp [TrustDefeats, hf.f5]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := some .realEstate
    form := some .auction
    taxpayerOwned := true
    undo := .laterAgreement }

theorem consistent : Findings model ∧ Assessments model := by
  constructor <;> constructor <;> simp [model, World.base, Ineffective]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Transfer.Cases.C85Nu657
