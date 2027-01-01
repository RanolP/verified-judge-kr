import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 1994-03-22 선고 93누17690 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1994-03-22_93누17690.md` (sha256 `381387a1b2804c48…`).
문장 대장: `docs/metro13/ledger/93누17690.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C93Nu17690

namespace I1

/-!
## 쟁점 93누17690-1 — hold-out(사후 검증)

법원의 결론: 중과한다(중과 처분이 적법하다)
[s8] 원문: "원고 회사가 이전촉진권역 내에서 본점의 사업용 부동산을 취득한 경우에 해당하여 지방세법 제112조 제3항에 규정된 취득세 중과대상이 된다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: hq_department
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법(1993.12.27. 법률 제4611호로 개정되기 전의 것)" -/
  f1 : w.lawBefore = some 4611
  /-- [s7] 원문: "피고가 지방세법 제112조 제3항을 적용하여 취득세를 중과세한 이 사건 부과처분" -/
  f2 : w.basis = .headOffice
  /-- [s7] 원문: "피고가 지방세법 제112조 제3항을 적용하여 취득세를 중과세한 이 사건 부과처분" -/
  f3 : w.tax = .acquisition
  /-- [s7] 원문: "원고 회사가 1992.1.23. 수도권정비계획법 제8조의 규정에 의한 이전촉진권역 내에 있는 이 사건 부동산을 취득한 사실" -/
  f4 : w.acqDate = some 19920123
  /-- [s7] 원문: "연락사무소를 서울시내에 설치하기 위하여 매입한 이 사건 부동산" -/
  f5 : w.propPlace = some .seoul
  /-- [s7] 원문: "수출업무와 은행업무를 처리하는 연락사무소를 서울시내에 설치하기 위하여 매입한 이 사건 부동산에는 본점의 3개 부서 중 하나인 경리부가 입주하여 경리부 차장의 책임하에 직원 8명이 상주하면서 주로 은행업무, 거래처로부터 물품인수증을 받아오는 업무를 취급하고 있는 사실" -/
  f6 : w.hqUse = some .department

theorem holding (w : World) (hf : Findings w) : Heavy w := by
  simp only [Heavy, hf.f2]
  refine ⟨hf.f3, ⟨?_, 19920123, ?_, by decide⟩, Or.inl hf.f5, by simp [hf.f6], Or.inl (Or.inl ?_)⟩
  · simp [lawHas, hf.f1]
  · simp [taxDate, hf.f3, hf.f4]
  · simp [lawLacks, hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4611
    basis := .headOffice
    tax := .acquisition
    acqDate := some 19920123
    propPlace := some .seoul
    hqUse := some .department }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C93Nu17690
