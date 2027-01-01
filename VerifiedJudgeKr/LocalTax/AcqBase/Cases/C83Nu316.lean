import VerifiedJudgeKr.LocalTax.AcqBase.Rules

/-!
# 대법원 1984-07-10 선고 83누316 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1984-07-10_83누316.md` (sha256 `00f75d085a471c04…`).
원심: 서울고등법원 1983-05-10 선고 82구321, precedent-kr `세무/하급심/서울고등법원_1983-05-10_82구321.md` (sha256 `d871322398786d43…`).
문장 대장: `docs/acq10/ledger/83누316.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.AcqBase.Cases.C83Nu316

namespace I1

/-!
## 쟁점 83누316-1 — hold-out(사후 검증)

법원의 결론: 처분(신고)이 삼은 과세표준이 적법하다
[s15] 원문: "그 취득세과세표준액은 사실상의 취득가액에 의하여야 한다고 판단한 원심의 조치는 정당하고"

이 판결이 스스로 세운 법리로 증명함: regardless_of_report
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s15] 원문: "원고작성의 건설가계정장부" -/
  f3 : w.corpBooks = some true
  /-- [원심 서울고등법원 1983-05-10 선고 82구321 · a20] 원문: "1981.7.16. 서울특별시장으로부터 사실상 완공하여 가사용 승인이 있었음은 앞서 본 바와 같으므로 이건 건물은 위 가사용 승인일자에 사실상 준공되었다고 봄이 상당할 것이고"
  상급심에서 파기·배척되지 않음: 원심이 가사용승인일을 취득일로 인정한 판단이다. 상고이유는 신고 없는 장부가액 과세와 발전설비만 다투었고 상고는 기각됐다(s23-s24). -/
  f4 : w.acqDate = 19810716
  /-- [원심 서울고등법원 1983-05-10 선고 82구321 · a10] 원문: "원고작성의 건설가계정장부상 취득가액인 금6,282,776,428원을 과세표준으로 하여"
  상급심에서 파기·배척되지 않음: 처분의 내용으로 당사자 사이에 다툼 없는 사실 -/
  f5 : w.basis = some .actual
  /-- [원심 서울고등법원 1983-05-10 선고 82구321 · a10] 원문: "상가 및 지하주차장 건물(이하 이건 건물이라 한다) 신축을 위한 건축허가를 득하고"
  상급심에서 파기·배척되지 않음: 신축 취득은 당사자 사이에 다툼 없는 경위. 상고는 과세표준과 과세대상만 다투었고 기각 -/
  f6 : w.cause = some .construction

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "원고작성의 건설가계정장부에 의하여 그 취득가액이 입증된 이상" -/
  a1 : w.booksProve

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ActualBaseOk w := by
  have ho : OldRegime w := by simp only [OldRegime, lawOff, hf.f1, hf.f4]; decide
  have h : lawOn w 2593 19730401 := by simp only [lawOn, hf.f1, hf.f4]; decide
  have hx : ¬ Para5Excluded w := by simp [Para5Excluded, Gratuitous, IsExchange, lawOn, hf.f1, hf.f4, hf.f6]
  have hs : ¬ SimpleExchange w := by simp [SimpleExchange, IsExchange, hf.f6]
  exact actualBaseOk_intro w .corpBooks hf.f5 ho ⟨h, hf.f3, ha.a1⟩ hx hs (by decide) (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    corpBooks := some true
    booksProve := True
    acqDate := 19810716
    basis := some .actual
    cause := some .construction }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.AcqBase.Cases.C83Nu316
