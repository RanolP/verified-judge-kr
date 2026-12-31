import VerifiedJudgeKr.Property.StateUse.Rules

/-!
# 대법원 2014-07-10 선고 2012두23358 (변상금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2014-07-10_2012두23358.md` (sha256 `1055266d652eaa60…`).
문장 대장: `docs/stateprop72/ledger/2012두23358.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Property.StateUse.Cases.C2012Du23358

namespace I1

/-!
## 쟁점 2012두23358-1 — 검증용(사후 검증)

법원의 결론: 부과한 자에게 부과 권한이 있다
[s16] 원문: "피고의 이 사건 처분은 권한이 있는 자에 의한 처분으로서 적법하다"

**미증명** (rule_gap): 순환: 행정재산의 관리를 위탁받은 피고에게 변상금 부과 권한이 있는지가 다툰 점이다. 국유재산법은 일반재산의 수탁자만 적는다. 이 판결은 구 철도산업발전기본법과 위탁계약에서 권한을 끌어냈는데 그 법은 이 영역 밖이다. levierEmpowered로 받으면 결론을 전제로 받는 것이다. 같은 날의 2012두26791도 같은 말을 하지만 두 판결 모두 그 사건 토지에 관해 여러 사정을 종합한 적용 문장(s15)이고, 대행 범위에서 관리청으로 본다는 조문(제19조 제3항)은 철도에 관한 법률의 적용에 관한 것이어서 국유재산법의 변상금까지 바로 끌어내지 못한다. 위탁 계약이 있으면 권한이 옮겨 간다고 규칙으로 적으면 다툰 결론을 옮긴 것이 된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 국유재산법(2011. 3. 30. 법률 제10485호로 개정되기 전의 것) 제72조 제1항" -/
  f1 : w.regime = .state
  /-- [s14] 원문: "국토해양부장관과 피고는 구 철도기본법 제23조 제4항에 따라 철도자산의 효율적이고 체계적인 관리를 위하여 국토해양부장관이 피고에게 이 사건 토지들을 비롯한 철도자산의 관리를 위탁하는 내용의 이 사건 관리위탁 계약(을 제1호증)을 체결한 사실" -/
  f2 : w.levier = some .entrustedAdmin

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    levier := some .entrustedAdmin }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Property.StateUse.Cases.C2012Du23358
