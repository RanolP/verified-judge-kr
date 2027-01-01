import VerifiedJudgeKr.PIT.Transfer.Rules

/-!
# 대법원 1997-05-07 선고 96누16704 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-05-07_96누16704.md` (sha256 `beb7d6ff705f9687…`).
문장 대장: `docs/pit88/ledger/96누16704.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Transfer.Cases.C96Nu16704

namespace I1

/-!
## 쟁점 96누16704-1 — hold-out(사후 검증)

법원의 결론: 과세대상인 양도가 있다
[s9] 원문: "이 사건 토지 지분의 교환이 토지의 합병을 위한 것이었다 하더라도 이는 양도소득세 과세대상이 되는 자산의 양도에 해당한다고 판단한 것은 정당"

이 판결이 스스로 세운 법리로 증명함: merge_exchange
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "이 사건 토지 지분" -/
  f1 : w.asset = some .realEstate
  /-- [s9] 원문: "이 사건 토지 지분의 교환" -/
  f2 : w.form = some .exchange

theorem holding (w : World) (hf : Findings w) : TransferMet w ∧ (w.exchangePurpose = some .mergeParcels → MergeExchange w) := by
  exact ⟨⟨by simp [InScope, hf.f1], by simp [Onerous, hf.f2]⟩, fun h => ⟨hf.f2, h⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := some .realEstate
    form := some .exchange }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Transfer.Cases.C96Nu16704
