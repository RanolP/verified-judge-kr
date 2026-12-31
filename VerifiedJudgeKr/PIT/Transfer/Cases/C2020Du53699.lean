import VerifiedJudgeKr.PIT.Transfer.Rules

/-!
# 대법원 2021-04-08 선고 2020두53699 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2021-04-08_2020두53699.md` (sha256 `606c0f1fe0293e07…`).
문장 대장: `docs/pit88/ledger/2020두53699.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Transfer.Cases.C2020Du53699

namespace I1

/-!
## 쟁점 2020두53699-1 — 검증용(사후 검증)

법원의 결론: 과세대상인 양도가 있다
[s26] 원문: "법리 등을 오해하여 판결 결과에 영향을 미친 잘못"

이 판결이 스스로 세운 법리로 증명함: auction, recourse_lost
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "이 사건 토지" -/
  f1 : w.asset = some .realEstate
  /-- [s19] 원문: "근저당권을 실행하기 위한 경매절차에서 매각" -/
  f2 : w.form = some .auction
  /-- [s22] 원문: "물상보증인인 원고가 담보로 제공한 이 사건 토지" -/
  f3 : w.taxpayerOwned = true
  /-- [s21] 원문: "주식회사 마아테크놀러지에 대하여 2020. 6. 30. 파산이 선고되었다" -/
  f4 : w.laterEvent = some .debtorBankrupt

theorem holding (w : World) (hf : Findings w) : TransferMet w ∧ ¬ BasisMoved w := by
  exact ⟨⟨by simp [InScope, hf.f1], by simp [Onerous, hf.f2, hf.f3]⟩, by simp [BasisMoved, hf.f4]⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := some .realEstate
    form := some .auction
    taxpayerOwned := true
    laterEvent := some .debtorBankrupt }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Transfer.Cases.C2020Du53699
