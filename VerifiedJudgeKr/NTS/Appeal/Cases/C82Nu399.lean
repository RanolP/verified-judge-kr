import VerifiedJudgeKr.NTS.Appeal.Rules

/-!
# 대법원 1982-12-14 선고 82누399 (법인세부과취소)

원문: precedent-kr `세무/대법원/대법원_1982-12-14_82누399.md` (sha256 `6a832346472ac2a3…`).
문장 대장: `docs/nts55/ledger/82누399.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Appeal.Cases.C82Nu399

namespace I1

/-!
## 쟁점 82누399-1 — hold-out(사후 검증)

법원의 결론: 전심·기간 요건을 갖추어 적법하다(다투어진 요건만 판단한 쟁점은 그 요건을 갖추었다)
[s9] 원문: "이건 심사청구기간은 원고가 새로운 납세고지서를 교부받은 1980.9.8을 기준으로 하여 산정할 것이라고 판시한 것은 정당하고"

**미증명** (no_facts): 판결문은 심사청구기간의 기산일(새 납세고지서를 교부받은 1980. 9. 8.)만 판단했고 심사청구를 한 날을 적지 않았다. 청구일이 없어 ClaimTimely w .review(기산일부터 60일 안)를 계산할 수 없다. 기산일은 당초 납세고지의 철회라는 법원 판단에 달려 있어(World에 철회를 옮길 어휘가 없다) 판단 전제 DispNoticed로만 받았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "피고가 원고에 대한 원판시 법인세 등을 부과함에 있어" -/
  f1 : w.tax = .national

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "이건 심사청구기간은 원고가 새로운 납세고지서를 교부받은 1980.9.8을 기준으로 하여 산정할 것이라고 판시한 것은 정당하고" -/
  a1 : DispNoticed w 19800908

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispNotice := some 19800908 }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl⟩, ⟨Or.inl rfl⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Appeal.Cases.C82Nu399
