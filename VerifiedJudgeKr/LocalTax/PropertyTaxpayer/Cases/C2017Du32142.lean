import VerifiedJudgeKr.LocalTax.PropertyTaxpayer.Rules

/-!
# 대법원 2019-10-31 선고 2017두32142 (종합부동산세부과처분취소청구)

원문: precedent-kr `세무/대법원/대법원_2019-10-31_2017두32142.md` (sha256 `126d060b5b357bff…`).
문장 대장: `docs/prop107/ledger/2017두32142.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.PropertyTaxpayer.Cases.C2017Du32142

namespace I1

/-!
## 쟁점 2017두32142-1 — 검증용(사후 검증)

법원의 결론: 지목된 사람이 납세의무자다(파기환송은 그 방향)
[s33] 원문: "신탁관계가"

**미증명** (rule_gap): 판결은 원고 앞 소유권이전등기가 없어 원고와 조합원 사이에 신탁관계가 없다고만 했고(합산 단위 다툼), 원고가 어떤 갈래로 납세의무자인지는 원심의 "실질적 위탁자"에 기댄다. 실질적 위탁자를 납세의무자로 하는 규칙이 조문에도 판결문 일반 법리에도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s27] 원문: "과세기준일인 2013. 6. 1." -/
  f1 : w.taxDate = 20130601
  /-- [s13] 원문: "각 소유권이전등기 및 신탁등기를 마쳤다" -/
  f2 : w.trustRegistered = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxDate := 20130601
    trustRegistered := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.PropertyTaxpayer.Cases.C2017Du32142
