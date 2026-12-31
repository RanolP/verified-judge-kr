import VerifiedJudgeKr.PIT.Withholding.Rules

/-!
# 대법원 2018-12-27 선고 2016두42883 (법인세징수및부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2018-12-27_2016두42883.md` (sha256 `bec8002330bd6525…`).
문장 대장: `docs/pit127/ledger/2016두42883.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Withholding.Cases.C2016Du42883

namespace I1

/-!
## 쟁점 2016두42883-1 — 검증용(사후 검증)

법원의 결론: 처분(또는 그 쟁점 부분)은 적법하다
[s12] 원문: "이 사건 사용료 소득에 대하여 위 조세협약을 적용할 수 없다고 본 결론은 정당하고"

**미증명** (rule_gap): 쟁점은 IV IL이 도관이고 IV US가 실질귀속자인지다. 지배·관리와 조세회피 목적의 종합 판단이 곧 다툼이어서 규칙을 만들지 않았다.
-/

end I1

namespace I2

/-!
## 쟁점 2016두42883-2 — 검증용(사후 검증)

법원의 결론: 처분(또는 그 쟁점 부분)은 위법하다
[s22] 원문: "나머지 사용료에 대응하는 부분은 위법하다고 판단한 것은 정당하고"

**미증명** (other): 이 판결의 법리(미국법인의 국내 미등록 특허권 대가는 한·미 조세조약상 국내원천소득이 될 수 없다)는 대법원 2025. 9. 18. 선고 2021두59908 전원합의체 판결이 2016두42883 판결을 들어 변경했다. 변경된 법리로는 특허기술이 국내 제조·판매에 사실상 쓰인 대가인지에 따라 결론이 달라지는데 그 인정사실이 없다. 폐기된 법리로 결론을 끌어내지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "미국법인인 Intellectual Ventures Global Licensing, L.L.C" -/
  f1 : w.payeeUsLaw = true
  /-- [s22] 원문: "국내에 등록된 특허권의 사용료에 해당하는 부분만 구 법인세법 제93조 제9호가 정한 외국법인의 국내원천소득에 해당하고 나머지 사용료는" -/
  f2 : w.patentUnregisteredInKorea = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    payeeUsLaw := true
    patentUnregisteredInKorea := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.Withholding.Cases.C2016Du42883
