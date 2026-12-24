import VerifiedJudgeKr.CIT.Disposition.Rules

/-!
# 대법원 1993-05-25 선고 92누7771 (갑종근로소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1993-05-25_92누7771.md` (sha256 `fcce41315d268bfd…`).
문장 대장: `docs/cit67/ledger/92누7771.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Disposition.Cases.C92Nu7771

namespace I1

/-!
## 쟁점 92누7771-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s14] 원문: "심리를 다하지 아니하였거나 이유에 모순이 있는 것이 아니면"

**미증명** (court_undetermined): 미결산계정 금액이 토지 취득자금 등으로 쓰였는지(귀속불명인지)를 환송심에 남겼다. 법원의 귀속불명 문장은 "원고가 명백히 밝히지 못하는 이상"이라는 조건부다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "결산시에 미결산계정자산으로 처리한 금액" -/
  f1 : w.booking = some .unexplainedAsset
  /-- [s7] 원문: "대표이사 소외 5에 대한" -/
  f2 : w.position = some .registeredRep
  /-- [s7] 원문: "대표이사 소외 5에 대한 인정상여로 처분" -/
  f3 : w.disposed = some .bonus

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    booking := some .unexplainedAsset
    position := some .registeredRep
    disposed := some .bonus }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Disposition.Cases.C92Nu7771
