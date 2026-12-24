import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 2010-11-25 선고 2009두19564 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2010-11-25_2009두19564.md` (sha256 `ffb938dc828b0b62…`).
문장 대장: `docs/nts14/ledger/2009두19564.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C2009Du19564

namespace I1

/-!
## 쟁점 2009두19564-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s13] 원문: "사실상 누구에게 귀속되었는지를 판단하였어야 한다"

**미증명** (court_undetermined): 합의·매수대금 부담·양도대금 수령을 심리하라며 파기환송했다. s10·s12의 합의 내용은 "그 주장과 같이"라는 가정이라 사실이 아니다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고가 매수인으로 결정되어" -/
  f1 : .holder ∈ w.titled
  /-- [s9] 원문: "2002. 11. 29. 매각대금을 납부" -/
  f2 : w.date = some 20021129

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    titled := [.holder],
    date := some 20021129 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Substance.Cases.C2009Du19564
