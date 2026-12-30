import VerifiedJudgeKr.Civil.CoOwnership.Rules

/-!
# 대법원 2020-07-23 선고 2017다249295 (공유물분할)

원문: precedent-kr `민사/대법원/대법원_2020-07-23_2017다249295.md` (sha256 `b0584d87c4c7eeac…`).
문장 대장: `docs/coown265/ledger/2017다249295.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CoOwnership.Cases.C2017Da249295

namespace I1

/-!
## 쟁점 2017다249295-1 — 검증용(사후 검증)

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정되지 않는다
[s16] 원문: "비록 상속재산분할의 효력이 상속이 개시된 때로 소급한다 하더라도, 이는 변론종결 후에 발생한 사유에 해당한다"

**미증명** (rule_gap): 변론종결 뒤의 지분 변동(상속재산분할심판의 소급효)이 공유물분할 재판에 미치는 영향은 규칙에 없다. 결론은 기판력과 변론종결 후 승계인 법리(s9, s16, s17)로 정해졌다. '합의가 이루어지지 않았다'(s11)는 원고가 소를 낸 이유로 적힌 것이어서 agreementReached = some false로 옮기지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "이 사건 부동산은 원고와 피고들의 공유인데" -/
  f1 : w.claimantCoOwner = some true
  /-- [s11] 원문: "이 사건 부동산은 원고와 피고들의 공유인데" -/
  f2 : w.party = some .coOwner

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimantCoOwner := some true
    party := some .coOwner }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CoOwnership.Cases.C2017Da249295
