import VerifiedJudgeKr.NTS.Refund.Rules

/-!
# 대법원 2026-09-02 선고 2026두30077 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2026-09-02_2026두30077.md` (sha256 `73bddcb26ee37983…`).
문장 대장: `docs/nts45/ledger/2026두30077.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Refund.Cases.C2026Du30077

namespace I1

/-!
## 쟁점 2026두30077-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s49] 원문: "원심은 이 사건 용지매매계약이 적법하게 해제되었는지, 이로써 이 사건 연부이자에 관한 원고와 PFV 간의 약정 및 이 사건 연부이자의 소득 실현이 어떠한 영향을 받는지 등에 관하여 심리ㆍ판단하지 아니한 채"

**미증명** (court_undetermined): 법원은 용지매매계약의 해제가 후발적 사유가 되어 연부이자 소득이 실현되지 않은 것으로 확정되었는지 결론을 내지 않았다. '해제가 적법하게 이루어짐으로써 연부이자 약정 역시 소급적으로 실효된다면'이라는 가정 아래 법리만 밝히고(s47, s48), 해제가 적법한지와 연부이자 약정·소득 실현에 미치는 영향을 원심이 심리하지 않았다는 이유로 2011 사업연도 부분을 파기환송했다(s49, s50). 또 이 사건은 부과처분 취소소송에서 후발적 사유를 주장한 것이어서 경정청구(청구일, 청구권자)에 관한 구절이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s49] 원문: "피고가 이 사건 연부이자를 원고의 2011 사업연도 익금에 산입한 것" -/
  f1 : w.taxYear = some 2011

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxYear := some 2011 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Refund.Cases.C2026Du30077
