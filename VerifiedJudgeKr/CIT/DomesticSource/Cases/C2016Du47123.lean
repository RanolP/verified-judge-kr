import VerifiedJudgeKr.CIT.DomesticSource.Rules

/-!
# 대법원 2016-11-24 선고 2016두47123 (법인세경정거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2016-11-24_2016두47123.md` (sha256 `277cdd259af3c38a…`).
문장 대장: `docs/cit93/ledger/2016두47123.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.DomesticSource.Cases.C2016Du47123

namespace I1

/-!
## 쟁점 2016두47123-1 — 검증용(사후 검증)

법원의 결론: 과세(원천징수 포함)가 적법하지 않다
[s10] 원문: "원심의 위와 같은 판단은 정당하다"

**미증명** (rule_gap): 법원의 판단 하나가 곧 결론이라 전제로 받으면 순환이 된다. 인도지연 감액이 손해배상금인지 선박가격의 차감인지는 계약 해석 판단 하나이고 그것이 곧 결론이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "이 사건 금액이 구 법인세법 제93조 제11호 (나)목" -/
  f1 : w.asserted = .penalty

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asserted := .penalty }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.DomesticSource.Cases.C2016Du47123
