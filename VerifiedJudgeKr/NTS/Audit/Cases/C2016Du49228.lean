import VerifiedJudgeKr.NTS.Audit.Rules

/-!
# 대법원 2016-12-27 선고 2016두49228 (배당소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2016-12-27_2016두49228.md` (sha256 `907a373a8872d71b…`).
문장 대장: `docs/nts81/ledger/2016두49228.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS81.Cases.C2016Du49228

namespace I1

/-!
## 쟁점 2016두49228-1 — 검증용(사후 검증)

법원의 결론: 그 처분(조사결정)은 위법하다
[s10] 원문: "하자가 중대·명백하여 무효이고"

이 판결이 스스로 세운 법리로 증명함: wait_void
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "국세기본법 제81조의15 제1항 제2호" -/
  f1 : w.citesArt81_15 = true
  /-- [s10] 원문: "과세전적부심사를 청구할 수 있는 기간이 경과하지 아니하여 원고가 과세전적부심사 청구를 하기도 전에 이루어진" -/
  f2 : w.reviewStage = some .beforeClaimDeadline
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.waitRaised = none

theorem holding (w : World) (hf : Findings w) : WaitDefect w := by
  refine ⟨Or.inr hf.f1, ⟨_, hf.f2, by decide⟩, fun g hg => ?_⟩
  rw [hf.f3] at hg
  cases hg

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    citesArt81_15 := true
    reviewStage := some .beforeClaimDeadline }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS81.Cases.C2016Du49228
