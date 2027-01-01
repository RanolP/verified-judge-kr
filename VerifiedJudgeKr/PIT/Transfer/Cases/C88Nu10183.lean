import VerifiedJudgeKr.PIT.Transfer.Rules

/-!
# 대법원 1989-06-27 선고 88누10183 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1989-06-27_88누10183.md` (sha256 `69f9ed26f9b70286…`).
문장 대장: `docs/pit88/ledger/88누10183.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Transfer.Cases.C88Nu10183

namespace I1

/-!
## 쟁점 88누10183-1 — hold-out(사후 검증)

법원의 결론: 과세대상인 양도가 있다
[s11] 원문: "위 부동산의 양도는 자산의 유상양도로서 양도소득세의 과세대상이 된다고 판단한 것은 정당"

이 판결이 스스로 세운 법리로 증명함: alimony
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "이 사건 부동산" -/
  f1 : w.asset = some .realEstate
  /-- [s11] 원문: "협의이혼을 하면서 이에 따른 위자료로 원판시의 이 사건 부동산을 양도하기로 합의한 후 그 다음날 소외인에게 소유권이전등기를 경료한 사실" -/
  f2 : w.form = some .alimony

theorem holding (w : World) (hf : Findings w) : TransferMet w := by
  exact ⟨by simp [InScope, hf.f1], by simp [Onerous, hf.f2]⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := some .realEstate
    form := some .alimony }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Transfer.Cases.C88Nu10183
