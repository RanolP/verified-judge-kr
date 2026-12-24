import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 1991-11-08 선고 91누2786 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1991-11-08_91누2786.md` (sha256 `1596b3c4e8e613a6…`).
문장 대장: `docs/vat26/ledger/91누2786.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C91Nu2786

namespace I3

/-!
## 쟁점 91누2786-3 — hold-out(사후 검증)

법원의 결론: 면세 대상이다
[s15] 원문: "이 점에 관한 주장도 이유있다"

**미증명** (rule_gap): 바둑대회 주관이 시행령 제36조 제3항의 '영리를 목적으로 하지 아니하는 … 기타 이와 유사한 행사'인지가 곧 다툼이다. 단체가 비영리라는 사실만으로 행사의 종류를 정하는 기준이 조문·법리에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "문화공보부장관의 허가 아래 기도문화의 발전과 바둑의 보급, 전문기사와 아마기사의 양성 등을 목적으로 설립된 비영리문화단체이고" -/
  f1 : w.authorityApproved = true
  /-- [s14] 원문: "원심이 인정한 바와 같이 원고가 각종 바둑대회를 주관해 준 행위" -/
  f2 : w.activity = .tournamentHosting

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    authorityApproved := true
    activity := .tournamentHosting }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.VAT.Exempt.Cases.C91Nu2786
