import VerifiedJudgeKr.CIT.Interest.Rules

/-!
# 대법원 2010-03-25 선고 2007두18017 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2010-03-25_2007두18017.md` (sha256 `e778529028ba4dd7…`).
문장 대장: `docs/cit28/ledger/2007두18017.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Interest.Cases.C2007Du18017

namespace I1

/-!
## 쟁점 2007두18017-1 — 보정용

법원의 결론: 손금불산입 대상 자산(차입금)에 해당한다
[s26] 원문: "해당한다고 판단한 것은 정당하고"

**미증명** (rule_gap): 차입금 과다법인의 임대전용 부동산(구 법 제18조의3 제2항 제3호, 구 규칙 제18조 제21항 제8호: 임대 + 임대법인이 연면적 10% 이상 직접 사용하지 않음) 요건 규칙이 없다. 다툼은 무상사용이 "임대"에 드는지이고, 판결문에는 직접 사용 비율이나 차입금 과다 사실 문장도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s26] 원문: "원고 배달센터에게 무상으로 사용하게 한 부분" -/
  f1 : w.ground = .otherListed

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := .otherListed }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Interest.Cases.C2007Du18017
