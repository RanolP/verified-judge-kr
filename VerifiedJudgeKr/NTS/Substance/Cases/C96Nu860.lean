import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 1997-02-11 선고 96누860 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-02-11_96누860.md` (sha256 `1868b9780cc4dc35…`).
문장 대장: `docs/nts14/ledger/96누860.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C96Nu860

namespace I2

/-!
## 쟁점 96누860-2 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s11] 원문: "심리를 제대로 다하지 아니하였거나"

**미증명** (court_undetermined): 기준시가에 의한 양도차익(또는 세액) 금액이 판결문에 없어 실지양도가액을 넘는지 비교할 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "금 113,375,000원" -/
  f1 : w.actualTransferPrice = some 113375000
  /-- [s10] 원문: "1991. 9. 18." -/
  f2 : w.date = some 19910918

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    actualTransferPrice := some 113375000,
    date := some 19910918 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.Substance.Cases.C96Nu860
