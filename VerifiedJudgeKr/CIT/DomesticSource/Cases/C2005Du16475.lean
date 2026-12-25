import VerifiedJudgeKr.CIT.DomesticSource.Rules

/-!
# 대법원 2008-01-18 선고 2005두16475 (법인세원천세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2008-01-18_2005두16475.md` (sha256 `b2eb0b1dcb9e7f91…`).
문장 대장: `docs/cit93/ledger/2005두16475.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.DomesticSource.Cases.C2005Du16475

namespace I1

/-!
## 쟁점 2005두16475-1 — 보정용

법원의 결론: 과세(원천징수 포함)가 적법하지 않다
[s16] 원문: "위와 같은 원심판단은 정당한 것으로 수긍이 가고"

**미증명** (rule_gap): 법원의 판단 하나가 곧 결론이라 전제로 받으면 순환이 된다. 장비를 지급자가 빌려 쓴 것인지(임대·사용) 서비스를 받은 것인지가 쟁점이고, 법원의 답(s13 "이를 사용하게 한 것이라고 볼 수는 없다")이 곧 결론이다. 점유·통제 주체가 외국법인이라는 사실에서 그 답을 끌어내는 일반 법리는 판결에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "법률 제7005호로 개정되기 전의 것" -/
  f1 : w.lawBefore = some 7005
  /-- [s13] 원문: "통신위성이나 해저케이블 등의 점유와 관리, 통신위성의 관제 및 케이블 또는 인터넷망을 통제·운용하는 주체는 그 통신위성의 추적관제소를 운용하거나 케이블 등을 수리·유지·관리하고 있는 해외통신위성사업자들과 해외통신사업자들" -/
  f2 : w.object = .equipment

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 7005
    object := .equipment }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.DomesticSource.Cases.C2005Du16475
