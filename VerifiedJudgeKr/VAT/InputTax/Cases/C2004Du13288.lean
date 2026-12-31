import VerifiedJudgeKr.VAT.InputTax.Rules

/-!
# 대법원 2006-10-27 선고 2004두13288 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-10-27_2004두13288.md` (sha256 `739df1d14d8b55bb…`).
문장 대장: `docs/vat17/ledger/2004두13288.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.InputTax.Cases.C2004Du13288

namespace I1

/-!
## 쟁점 2004두13288-1 — 보정용

법원의 결론: 매입세액을 공제하지 않는다
[s11] 원문: "원심의 이러한 사실인정 및 판단은 정당하여 수긍할 수 있고"

이 판결이 스스로 세운 법리로 증명함: gambling_nontaxable, nontaxable_apportion
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "고객으로부터 카지노시설물 입장의 대가로 받는 입장료수입" -/
  f1 : Revenue.admission ∈ w.revenues
  /-- [s10] 원문: "카지노시설물에 입장한 고객이 도박을 하기 위해 건 돈에서 고객이 받아간 돈을 제외한 도박수입" -/
  f2 : Revenue.gamblingNet ∈ w.revenues

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "과세사업과 비과세사업에 공통으로 사용되어 실지 귀속을 구분할 수 없는 공통매입세액이므로" -/
  a1 : w.indivisible

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : MixedNonTaxable w := by
  exact ⟨ha.a1, ⟨.admission, hf.f1, rfl⟩, ⟨.gamblingNet, hf.f2, rfl⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    indivisible := True
    revenues := [.admission, .gamblingNet] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.InputTax.Cases.C2004Du13288
