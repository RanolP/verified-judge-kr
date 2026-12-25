import VerifiedJudgeKr.PIT.Transfer.Rules

/-!
# 대법원 2015-08-27 선고 2013두12652 (양도소득세등부과처분)

원문: precedent-kr `세무/대법원/대법원_2015-08-27_2013두12652.md` (sha256 `5413ddf13a0722e9…`).
문장 대장: `docs/pit88/ledger/2013두12652.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Transfer.Cases.C2013Du12652

namespace I1

/-!
## 쟁점 2013두12652-1 — 검증용(사후 검증)

법원의 결론: 과세대상인 양도가 있다
[s13] 원문: "주식의 양도가 위와 같은 환매로 인하여 없어진 것처럼 취급할 수 없다"

**미증명** (rule_gap): 다툼은 약정에 따른 주식 재매수가 당초 매매의 해제·대금조정(원상회복)인지 새로운 매매(환매)인지였다(s9, s13). undo = repurchase를 사실로 받으면 그 성격 판단을 전제로 정한다. 당초 매매의 요건만 증명한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "2007. 3. 20." -/
  f1 : w.date = some 20070320
  /-- [s8] 원문: "대표이사 겸 대주주인 원고" -/
  f2 : w.asset = some .taxableShare
  /-- [s8] 원문: "주식양수도 계약을 체결" -/
  f3 : w.form = some .sale

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : InScope w ∧ Onerous w := by
  simp [InScope, Onerous, hf.f1, hf.f2, hf.f3]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    date := some 20070320
    asset := some .taxableShare
    form := some .sale }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Transfer.Cases.C2013Du12652
