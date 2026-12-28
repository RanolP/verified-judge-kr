import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 2014-02-21 선고 2013다29813 (임금)

원문: precedent-kr `민사/대법원/대법원_2014-02-21_2013다29813.md` (sha256 `2287127216614939…`).
문장 대장: `docs/cba32/ledger/2013다29813.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C2013Da29813

namespace I1

/-!
## 쟁점 2013다29813-1 — 검증용(사후 검증)

법원의 결론: 문제 된 날에 단체협약이 효력이 있다
[s16] 원문: "이 사건 단체협약의 노동조합 전임자에 대한 급여지급 조항이 2010. 7. 1. 이후에도 계속 효력을 갖는다고 본 것은 정당하고"

**미증명** (no_facts): 판결문에 이 사건 단체협약의 체결일, 유효기간, 자동연장조항의 내용, 새 협약의 미체결, 해지 통고의 유무를 인정한 구절이 없다. 자동연장조항과 만료를 말하는 s13·s14는 일반 법리다. 또 다툰 점은 2010. 1. 1. 법률 제9930호 부칙 제3조 단서로 전임자 급여 조항이 유지되는지인데 규칙에 이 부칙이 없다(rule_gap도 있다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "노동조합 전임자에 대한 급여지급 조항" -/
  f1 : w.clause = some .unionOfficer

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    clause := some .unionOfficer }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.CollectiveAgreement.Cases.C2013Da29813
