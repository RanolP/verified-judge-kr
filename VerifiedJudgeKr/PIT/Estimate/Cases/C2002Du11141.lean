import VerifiedJudgeKr.PIT.Estimate.Rules

/-!
# 대법원 2004-06-25 선고 2002두11141 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2004-06-25_2002두11141.md` (sha256 `f4bf0c86b5351007…`).
문장 대장: `docs/pit80/ledger/2002두11141.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Estimate.Cases.C2002Du11141

namespace I2

/-!
## 쟁점 2002두11141-2 — 보정용

법원의 결론: 과세(쟁점에 관한 처분·원심)를 지지한다
[s13] 원문: "원심의 위와 같은 인정과 판단은 수긍할 수 있고"

**미증명** (rule_gap): 조문은 장부·증빙이 "없거나 중요한 부분이 미비 또는 허위"인 때를 요구한다. 인정사실은 일부 증빙의 조작과 멸실이고, 그것이 중요한 부분의 미비·허위에 이르는지를 가르는 일반 법리가 판결에 없다. "실지조사 불가능"은 결론의 정의라 전제로 받지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "허위의 증빙자료를 만들어 이를 제출한 사실" -/
  f1 : w.evidenceFabricated = true
  /-- [s12] 원문: "이 사건 처분과 관련된 많은 증빙자료가 이미 사라지고 없어서" -/
  f2 : w.evidenceLost = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    evidenceFabricated := true
    evidenceLost := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.Estimate.Cases.C2002Du11141
