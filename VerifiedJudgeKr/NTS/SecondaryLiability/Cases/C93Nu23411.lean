import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1994-03-11 선고 93누23411 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1994-03-11_93누23411.md` (sha256 `7cec72d322f12a54…`).
문장 대장: `docs/nts39/ledger/93누23411.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C93Nu23411

namespace I1

/-!
## 쟁점 93누23411-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s19] 원문: "채증법칙을 위반하여 사실관계의 인정을 그릇친 잘못이 있다고 아니할 수 없으므로"

**미증명** (court_undetermined): 대법원은 원고 1이 납세의무성립일 전인 1992. 3. 15. 주식을 전부 양도했다는 주장을 원심이 배척한 것이 채증법칙 위반이라고 하여 파기환송했을 뿐, 원고 1이 성립일 현재 주주가 아니었다고(또는 과점주주라고) 확정하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 국세기본법 (1993.12.31. 법률 제4672호로 개정되기 전의 것) 제39조 제2호" -/
  f1 : w.lawBefore = some 4672
  /-- [s7] 원문: "이 사건 부가가치세 납세의무성립일인 1992.3.31." -/
  f2 : w.accrualDate = 19920331
  /-- [s11] 원문: "소외 회사의 총 발행주식 1만주를 원고들과 소외 1등 4인이 판시와 같은 비율로 나누어 보유하고 있다는 내용이 기재되어 있음은 분명하다" -/
  f3 : w.role = .shareholder

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Pre1993 w ∧ EligibleRole w ∧ Thr51 w := by
  exact ⟨by simp [Pre1993, hf.f1], Or.inl hf.f3, by simp [Thr51, hf.f1]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4672
    accrualDate := 19920331
    role := .shareholder }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 93누23411-2 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s19] 원문: "채증법칙을 위반하여 사실관계의 인정을 그릇친 잘못이 있다고 아니할 수 없으므로"

**미증명** (court_undetermined): 대법원은 원고 2, 원고 3이 형식상 주주에 불과하다는 주장에 맞는 증언을 원심이 합리적 이유 없이 배척한 것이 채증법칙 위반이라고 하여 파기환송했다. 감사 등기만으로 '운영을 실질적으로 지배할 수 있는 위치에 있었다고 단정할 수는 없다'고 했을 뿐 형식상 주주라고 확정하지 않았으므로 w.nominal을 판단 전제로 받을 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 국세기본법 (1993.12.31. 법률 제4672호로 개정되기 전의 것) 제39조 제2호" -/
  f1 : w.lawBefore = some 4672
  /-- [s7] 원문: "이 사건 부가가치세 납세의무성립일인 1992.3.31." -/
  f2 : w.accrualDate = 19920331
  /-- [s16] 원문: "소외 회사의 설립당시의 주주명부상에 위 원고들이 소외 회사 주식 각 500주의 주주로 등재되어 있음을 쉽게 알 수 있기는 하나" -/
  f3 : w.role = .shareholder

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Pre1993 w ∧ EligibleRole w ∧ Thr51 w := by
  exact ⟨by simp [Pre1993, hf.f1], Or.inl hf.f3, by simp [Thr51, hf.f1]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4672
    accrualDate := 19920331
    role := .shareholder }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.SecondaryLiability.Cases.C93Nu23411
