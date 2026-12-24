import VerifiedJudgeKr.NTS.PenaltyKind.Rules

/-!
# 대법원 2001-10-26 선고 2000두7520 (환급거부처분등취소)

원문: precedent-kr `세무/대법원/대법원_2001-10-26_2000두7520.md` (sha256 `3dcc65f9d400d570…`).
문장 대장: `docs/nts47/ledger/2000두7520.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.PenaltyKind.Cases.C2000Du7520

namespace I3

/-!
## 쟁점 2000두7520-3 — 보정용

법원의 결론: 위법
[s77] 원문: "이 사건 자산매매는 사업의 양도에 해당하지 아니하므로"

**미증명** (rule_gap): 가산세의 당부가 "자산매매가 부가가치세법상 사업의 양도인가"에 전부 달려 있다. 그 성격 규정(s72, "사업을 양도받은 것으로 보기에는 부족")을 전제로 받으면 결론을 받는 것과 같고, 고용승계·동일성 등 사업양도 요건을 사실에서 판정하는 규칙은 이 영역에 없다. s56의 매입세액 불인정 사유는 과세관청의 처분 이유다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s56] 원문: "신고불성실가산세 5,734,000,000원을 부과" -/
  f1 : w.kind = some .filingDefault

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .filingDefault }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.NTS.PenaltyKind.Cases.C2000Du7520
