import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 1986-09-09 선고 85누586 (부가가치세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1986-09-09_85누586.md` (sha256 `0bbc5d313b712f60…`).
문장 대장: `docs/vat6/ledger/85누586.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C85Nu586

namespace I1

/-!
## 쟁점 85누586-1 — hold-out(사후 검증)

법원의 결론: 재화의 공급이 아니다
[s16] 원문: "이 사건 원단제조납품거래는 용역의 공급에 해당한다"

**미증명** (rule_gap): 다툼은 염료·수지·봉제사를 부담한 가공이 주요자재 부담 가공(재화)인지 단순 임가공(용역)인지다. 주요자재 여부를 사실에서 정하는 기준이 규칙에 없고, '부수되는 재화'라는 판단을 원인 값(processingClientMaterial)으로 받으면 그 판단이 곧 결론이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "원사를 제공받아 염료, 수지, 봉제사등을 부담하여" -/
  f1 : w.object = some .movable

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .movable }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C85Nu586
