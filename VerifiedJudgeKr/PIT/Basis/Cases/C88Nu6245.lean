import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1990-01-23 선고 88누6245 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-01-23_88누6245.md` (sha256 `85264f9d5244c00f…`).
문장 대장: `docs/pit96/ledger/88누6245.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C88Nu6245

namespace I1

/-!
## 쟁점 88누6245-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s21] 원문: "피고가 취득 및 양도당시의 기준시가에 의하여 양도차익을 결정한 데에 아무런 위법이 없다는 취지로 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: own_statement
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.transferDate = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.lawAsOf = none
  /-- [s21] 원문: "피고가 취득 및 양도당시의 기준시가에 의하여 양도차익을 결정한" -/
  f4 : w.assessed = .standard
  /-- [s21] 원문: "원고가 이 사건 건물을 양도하고서도" -/
  f5 : w.asset = .realty
  /-- [s20] 원문: "제출한 원가보고서(을 제4호증)는 위 건물을 신축하는데 어떤 항목의 비용이 얼마 들었다는 원고의 주장내용을 기재한 것에 불과하고 그 지급사실을 확인할 수 있는 서류가 아니므로" -/
  f6 : w.acqDoc = some .ownStatement

theorem holding (w : World) (hf : Findings w) : ¬ FilingGround w := by
  refine not_filing_of_unprovable w ?_ (.acqDoc _ hf.f6)
  intro ⟨_, h⟩
  simp [LawHas, Has, hf.f1, hf.f2, hf.f3] at h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    acqDoc := some .ownStatement }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C88Nu6245
