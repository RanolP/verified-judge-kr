import VerifiedJudgeKr.LocalTax.PropertyTaxpayer.Rules

/-!
# 대법원 2012-12-13 선고 2010두4964 (종합토지세등 부과처분 취소)

원문: precedent-kr `세무/대법원/대법원_2012-12-13_2010두4964.md` (sha256 `7abb00159a041046…`).
문장 대장: `docs/prop107/ledger/2010두4964.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.PropertyTaxpayer.Cases.C2010Du4964

namespace I1

/-!
## 쟁점 2010두4964-1 — 보정용

법원의 결론: 지목된 사람이 납세의무자다(파기환송은 그 방향)
[s12] 원문: "사실상 소유자에 해당한다"

**미증명** (rule_gap): 원인무효 등기 명의자가 점유·사용하는 동안에도 소유자로서 권능 행사 여부와 관계없이 진정 소유자가 사실상 소유자라는 명제가 이 사건 적용 문단에만 있고 일반 법리로 적혀 있지 않다. 진정 소유자 확정을 곧 사실상 소유로 받는 규칙을 만들지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "2003년도 및 2004년도 각 종합토지세와 2005년도 내지 2007년도 각 토지분 재산세" -/
  f1 : 20030101 ≤ w.taxDate ∧ w.taxDate ≤ 20071231
  /-- [s11] 원문: "이 사건 토지는" -/
  f2 : w.kind = some .land

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxDate := 20060601
    kind := some .land }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.PropertyTaxpayer.Cases.C2010Du4964
