import VerifiedJudgeKr.PIT.CapitalAsset.Rules

/-!
# 대법원 2012-10-11 선고 2010두20164 (법인세등부과처분취소·주민세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2012-10-11_2010두20164_20171_20188_20195.md` (sha256 `cbd2de255256cb99…`).
문장 대장: `docs/pit94/ledger/2010두20164.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.CapitalAsset.Cases.C2010Du20164

namespace I1

/-!
## 쟁점 2010두20164-1 — 보정용

법원의 결론: 결론을 내지 않았다(파기환송 등)
[s18] 원문: "원심판결을 파기하고, 사건을 다시 심리·판단하게 하기 위하여 원심법원에 환송"

**미증명** (court_undetermined): 법원은 시행령 제132조 제10항이 유효하다고만 판단하고 나머지 상고이유 판단을 생략한 채 파기환송했다. 원고의 주식이 자산비율 요건 등을 갖춰 과세대상인지는 결론 내지 않았고 그 사실 문장도 없다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "구 법인세법 제93조 제7호에 근거한 것으로서 유효하다고 할 것이다" -/
  a1 : w.decreeValid

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeValid := True }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.CapitalAsset.Cases.C2010Du20164
