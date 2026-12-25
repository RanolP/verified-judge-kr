import VerifiedJudgeKr.CIT.DomesticSource.Rules

/-!
# 대법원 2018-11-15 선고 2017두33008 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2018-11-15_2017두33008.md` (sha256 `053b290b4bec8150…`).
문장 대장: `docs/cit93/ledger/2017두33008.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.DomesticSource.Cases.C2017Du33008

namespace I1

/-!
## 쟁점 2017두33008-1 — 검증용(사후 검증)

법원의 결론: 과세(원천징수 포함)가 적법하지 않다
[s44] 원문: "이러한 원심의 판단에는 한·헝가리 조세조약 제12조 제1항의 수익적 소유자의 의미"

이 판결이 스스로 세운 법리로 증명함: beneficial_owner, substance
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "사용료(이하 ‘이 사건 사용료’라고 한다)를 지급하였다" -/
  f1 : w.asserted = .royalty
  /-- [s10] 원문: "이하 ‘한·헝가리 조세조약’이라고 한다" -/
  f2 : w.claimed = some .hungary
  /-- [s9] 원문: "헝가리국 소재 법인인 바이어컴 인터내셔널 헝가리 케이에프티" -/
  f3 : w.recipientState = some .hungary

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s38] 원문: "한·헝가리 조세조약의 거주자로서" -/
  a1 : w.liable
  /-- [s38] 원문: "타인에게 이전할 법적 또는 계약상의 의무를 부담한 바 없이" -/
  a2 : ¬ w.obligedToPass
  /-- [s40] 원문: "사용료 소득을 실질적으로 지배·관리하였다고 봄이 타당하다" -/
  a3 : ¬ w.nominalLacksControl

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Taxable .territorial w := by
  refine not_taxable_of_shield ⟨.hungary, hf.f2, ⟨Or.inl ⟨Or.inl (fun d => ha.a3 d.1), hf.f3, fun _ => ha.a2⟩, Or.inl ha.a1⟩, ?_⟩
  simp [Relief, TreatyExcluded, hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asserted := .royalty
    claimed := some .hungary
    recipientState := some .hungary
    liable := True
    obligedToPass := False
    nominalLacksControl := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.DomesticSource.Cases.C2017Du33008
