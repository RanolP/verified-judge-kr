import VerifiedJudgeKr.PIT.Unfair.Rules

/-!
# 대법원 2017-12-22 선고 2014두44847 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-12-22_2014두44847.md` (sha256 `f2e08a7caf987dba…`).
문장 대장: `docs/pit101/ledger/2014두44847.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Unfair.Cases.C2014Du44847

namespace I1

/-!
## 쟁점 2014두44847-1 — 검증용(사후 검증)

법원의 결론: 처분이 위법하다(부인 요건 불충족 또는 시가 산정 위법)
[s66] 원문: "원심의 위와 같은 판단에 상고이유 주장과 같이"

**미증명** (rule_gap): 위법 부분은 순자산가액이 음수일 때의 평가(0원 의제 불가) 쟁점인데 규칙에 보충적 평가의 계산이 없다. 특수관계는 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(2009. 12. 31. 법률 제9897호로 개정되기 전의 것) 제101조 제1항" -/
  f1 : w.basis = .art101
  /-- [s18] 원문: "2005. 3. 31." -/
  f2 : w.actDate = some 20050331
  /-- [s18] 원문: "1주당 10원(이하 ‘이 사건 양도가액’이라고 한다)에 양도" -/
  f3 : w.deal = .sale
  /-- [s18] 원문: "1주당 10원" -/
  f4 : w.price = 10
  /-- [s18] 원문: "럭키생명보험 주식회사" -/
  f5 : w.income = .transfer
  /-- [s20] 원문: "4촌 부계혈족" -/
  f6 : w.kin = some (.paternal 4)

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : IncomeCovered w ∧ Related w := by
  exact ⟨by simp [IncomeCovered, hf.f1, hf.f5], Or.inl ⟨.paternal 4, hf.f6, by simp [IsKin]⟩⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .art101
    actDate := some 20050331
    deal := .sale
    price := 10
    income := .transfer
    kin := some (.paternal 4) }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Unfair.Cases.C2014Du44847
