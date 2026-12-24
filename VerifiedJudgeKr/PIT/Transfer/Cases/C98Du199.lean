import VerifiedJudgeKr.PIT.Transfer.Rules

/-!
# 대법원 2000-10-27 선고 98두199 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2000-10-27_98두199.md` (sha256 `1d963315f711fd9c…`).
문장 대장: `docs/pit88/ledger/98두199.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Transfer.Cases.C98Du199

namespace I1

/-!
## 쟁점 98두199-1 — 보정용

법원의 결론: 과세대상인 양도가 있다
[s9] 원문: "원심의 사실인정 및 판단은 앞서 본 법리에 따른 것으로서 정당"

이 판결이 스스로 세운 법리로 증명함: settlement
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "이 사건 토지의 2분의 1 지분" -/
  f1 : w.asset = some .realEstate
  /-- [s9] 원문: "소송상 화해가 성립되었고" -/
  f2 : w.form = some .settlement

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "명의신탁하였다는 점" -/
  a1 : ¬ w.nameRecoveryOnly
  /-- [s9] 원문: "무상으로 증여하였다는 점에 관하여는" -/
  a2 : ¬ w.substantivelyGratuitous

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : TransferMet w := by
  simp [Transfer, TransferPre2011, TransferMet, InScope, Onerous, BurdenedDebtPart, Undone, VoidDefeats, TrustDefeats, hf.f1, hf.f2, ha.a1, ha.a2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := some .realEstate
    form := some .settlement
    nameRecoveryOnly := False
    substantivelyGratuitous := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Transfer.Cases.C98Du199
