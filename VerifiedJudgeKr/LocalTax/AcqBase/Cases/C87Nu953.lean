import VerifiedJudgeKr.LocalTax.AcqBase.Rules

/-!
# 대법원 1988-01-12 선고 87누953 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1988-01-12_87누953.md` (sha256 `4d4e5469785329f1…`).
문장 대장: `docs/acq10/ledger/87누953.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.AcqBase.Cases.C87Nu953

namespace I1

/-!
## 쟁점 87누953-1 — hold-out(사후 검증)

법원의 결론: 처분(신고)이 삼은 과세표준이 적법하다
[s32] 원문: "그 취득세 및 등록세의 과세표준액은 사실상 취득가액인 위 도급금액에 의하여야 한다고 판단한 조치는 정당하고"

이 판결이 스스로 세운 법리로 증명함: regardless_of_report
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법(1984.8.8. 법률 제3752호로 개정되기 전의 것) 제111조" -/
  f1 : w.lawBefore = some 3752
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s10] 원문: "위 도급금액을 이 사건 건물의 사실상의 취득가액으로 보고 이를 과세표준으로 삼아 추가로 이 사건 취득세등의 부과처분을 하였다" -/
  f3 : w.basis = some .actual
  /-- [s32] 원문: "도급금액이 위 소외회사의 법인장부에 의하여 입증된 이상" -/
  f4 : w.corpBooks = some true
  /-- [s10] 원문: "원고가 이 사건 건물을 그 판시와 같은 경위로 신축 취득하고" -/
  f5 : w.cause = some .construction

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s32] 원문: "원고와 소외 홍진종합건설주식회사사이의 판시 도급계약에 의한 도급금액이 위 소외회사의 법인장부에 의하여 입증된 이상" -/
  a1 : w.booksProve

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ActualBaseOk w := by
  refine actualBaseOk_intro w .corpBooks hf.f3 ?_ ?_ ?_ ?_ (by decide) (by decide)
  · simp [OldRegime, lawOff, hf.f1]
  · exact ⟨by simp [lawOn, hf.f1], hf.f4, ha.a1⟩
  · simp [Para5Excluded, Gratuitous, IsExchange, lawOn, hf.f1, hf.f5]
  · simp [SimpleExchange, IsExchange, hf.f5]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 3752
    basis := some .actual
    corpBooks := some true
    cause := some .construction
    booksProve := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.AcqBase.Cases.C87Nu953
