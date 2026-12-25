import VerifiedJudgeKr.PIT.Transfer.Rules

/-!
# 대법원 2000-10-27 선고 98두13492 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2000-10-27_98두13492.md` (sha256 `0a9bbabca24a1cde…`).
문장 대장: `docs/pit88/ledger/98두13492.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Transfer.Cases.C98Du13492

namespace I1

/-!
## 쟁점 98두13492-1 — 보정용

법원의 결론: 과세대상인 양도가 아니다
[s11] 원문: "법리를 오해하여 판결 결과에 영향을 미친 위법"

**미증명** (rule_gap): 다툼은 제1차 계약의 합의해제가 실제 해제인지 매수인 지위를 바꾸기 위한 방편인지, 그 계약이 허가 없이 무효인지였다(s7, s8, s10). undo = agreedRescission을 받으면 앞의 판단을 전제로 정한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s6] 원문: "이 사건 토지" -/
  f1 : w.asset = some .realEstate
  /-- [s6] 원문: "매도한다는 계약" -/
  f2 : w.form = some .sale

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : InScope w := by
  simp [InScope, hf.f1]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := some .realEstate
    form := some .sale }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Transfer.Cases.C98Du13492
