import VerifiedJudgeKr.CIT.DomesticSource.Rules

/-!
# 대법원 1987-06-09 선고 85누880 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-06-09_85누880.md` (sha256 `385c0e3fc29061f1…`).
문장 대장: `docs/cit93/ledger/85누880.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.DomesticSource.Cases.C85Nu880

namespace I1

/-!
## 쟁점 85누880-1 — hold-out(사후 검증)

법원의 결론: 과세(원천징수 포함)가 적법하지 않다
[s13] 원문: "이 사건 과세처분을 위법하다고 판단한 조처는 정당하고"

**미증명** (rule_gap): 법원의 판단 하나가 곧 결론이라 전제로 받으면 순환이 된다. 다툼은 캐링차지가 국내에 있는 자산(손해배상청구권)에 관련된 것인지다. 관련 자산을 "국외의 원면"으로 옮기면 캐링차지가 채무불이행 배상이 아니라 수입계약에서 생긴다는 법원의 답(s16)이 사실에 담긴다. s9-s12의 법리는 캐링차지 한 가지에 대한 결론이라 이 판결만의 규칙을 만들어야 한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "캐링차지로 지급하였다" -/
  f1 : w.asserted = .assetDamages

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asserted := .assetDamages }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.DomesticSource.Cases.C85Nu880
