import VerifiedJudgeKr.CIT.DomesticSource.Rules

/-!
# 대법원 2012-10-11 선고 2010두20164 (법인세등부과처분취소·주민세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2012-10-11_2010두20164_20171_20188_20195.md` (sha256 `cbd2de255256cb99…`).
문장 대장: `docs/cit93/ledger/2010두20164.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.DomesticSource.Cases.C2010Du20164

namespace I1

/-!
## 쟁점 2010두20164-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s18] 원문: "원심판결을 파기하고, 사건을 다시 심리·판단하게"

**미증명** (court_undetermined): 대법원은 부동산주식 시행령 규정이 위임 범위 안이라 유효하다고만 판단하고 파기환송했다(나머지 상고이유 판단 생략). 처분의 적법 여부는 정하지 않았고, 판결에는 부동산 비율 수치도 없다. 규칙은 위임입법의 유효성을 판단하지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "이 사건 시행령 규정을 근거로 삼은 이 사건 법인세 및 주민세 각 부과처분" -/
  f1 : w.asserted = .realEstateShare

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asserted := .realEstateShare }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.DomesticSource.Cases.C2010Du20164
