import VerifiedJudgeKr.Civil.ProvisionalCancel.Rules

/-!
# 대법원 2004-12-10 선고 2004다54725 (가압류취소)

원문: precedent-kr `민사/대법원/대법원_2004-12-10_2004다54725.md` (sha256 `ba960b3b57109cc4…`).
문장 대장: `docs/prov288/ledger/2004다54725.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ProvisionalCancel.Cases.C2004Da54725

namespace I1

/-!
## 쟁점 2004다54725-1 — 보정용

법원의 결론: 취소를 구할 이익이 없다
[s11] 원문: "신청인으로서는 이 사건 가압류결정의 취소를 구할 이익이 없게 되었음에도"

이 판결이 스스로 세운 법리로 증명함: collection_ends, merged_finished
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "위 채권을 추심한 다음 2004. 5. 24. 추심신고를 하였으며, 이에 대하여 집행법원은 추심금의 충당관계를 조사한 다음 일부 변제가 된 경우로 보아 집행력 있는 정본에 그 취지를 부기한 다음 이를 피신청인에게 반환하는 조치를 취하기까지 한 사실" -/
  f1 : w.stage = some .collected

theorem holding (w : World) (hf : Findings w) : NoInterest w := by
  simp [NoInterest, hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    stage := some .collected }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ProvisionalCancel.Cases.C2004Da54725
