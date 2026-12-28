import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 2005-03-11 선고 2003다27429 (퇴직금)

원문: precedent-kr `민사/대법원/대법원_2005-03-11_2003다27429.md` (sha256 `46acf02f40edce3f…`).
문장 대장: `docs/cba32/ledger/2003다27429.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C2003Da27429

namespace I1

/-!
## 쟁점 2003다27429-1 — 검증용(사후 검증)

법원의 결론: 단체협약의 방식과 체결권한 요건을 갖췄다
[s25] 원문: "위 부속합의서는 단체협약으로서 유효하게 성립한 것이라고 보아야 할 것이다"

**미증명** (rule_gap): 1997. 12. 24.의 협약에 양쪽 대표자가 기명 옆에 서명만 하고 날인하지 않았다. 규칙 SignOk는 서명만 있는 경우를 2007. 7. 1.부터 체결한 협약에만 인정하고 그 전의 것은 정하지 않는다. 법원은 서명날인을 요구하던 때에도 체결당사자와 최종 의사가 확인되면 '기명 옆에 서명만 하였다 하더라도 이를 무효라고 할 것은 아니다'(s23)라고 했으나 이 법리가 규칙에 없다. 서면성과 양쪽 대표자의 체결권한은 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s27] 원문: "피고 회사 노동조합이 1997. 12. 24. 피고 회사와 사이에 한" -/
  f1 : w.concludedOn = some 19971224
  /-- [s16] 원문: "3개 조문으로 된 단협 보충협약 부속합의서(이하 ‘이 사건 부속합의서’라 한다)를 작성하고" -/
  f2 : w.written = some true
  /-- [s16] 원문: "피고 회사의 대표이사 및 위 소외 1이 서명하였는바(날인은 하지 아니하였다.)" -/
  f3 : w.unionSign = some .signOnly
  /-- [s16] 원문: "피고 회사의 대표이사 및 위 소외 1이 서명하였는바(날인은 하지 아니하였다.)" -/
  f4 : w.employerSign = some .signOnly
  /-- [s22] 원문: "피고 회사 대표이사와 노동조합의 대표자가" -/
  f5 : w.unionSigner = some .representative
  /-- [s22] 원문: "피고 회사 대표이사와 노동조합의 대표자가" -/
  f6 : w.employerSigner = some .representative

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.written = some true ∧ (∃ s, w.unionSigner = some s ∧ SignerOk s) ∧ (∃ s, w.employerSigner = some s ∧ SignerOk s) := by
  exact ⟨hf.f2, ⟨_, hf.f5, Or.inl rfl⟩, ⟨_, hf.f6, Or.inl rfl⟩⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    concludedOn := some 19971224
    written := some true
    unionSign := some .signOnly
    employerSign := some .signOnly
    unionSigner := some .representative
    employerSigner := some .representative }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.CollectiveAgreement.Cases.C2003Da27429
