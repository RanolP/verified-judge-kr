import VerifiedJudgeKr.CIT.DomesticSource.Rules

/-!
# 대법원 2018-11-29 선고 2018두38376 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2018-11-29_2018두38376.md` (sha256 `d740641f9c82ba19…`).
문장 대장: `docs/cit93/ledger/2018두38376.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.DomesticSource.Cases.C2018Du38376

namespace I1

/-!
## 쟁점 2018두38376-1 — 검증용(사후 검증)

법원의 결론: 과세(원천징수 포함)가 적법하지 않다
[s43] 원문: "원심의 판단에는 한·헝가리 조세조약 제10조 제2항의 수익적 소유자의 의미"

이 판결이 스스로 세운 법리로 증명함: beneficial_owner, substance
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "배당금(이하 ‘이 사건 배당 소득’이라고 한다)을 지급하면서" -/
  f1 : w.asserted = .dividend
  /-- [s9] 원문: "이하 ‘한·헝가리 조세조약’이라고 한다" -/
  f2 : w.claimed = some .hungary
  /-- [s9] 원문: "헝가리국 소재 법인인 코닝 헝가리 데이터 서비스" -/
  f3 : w.recipientState = some .hungary

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s37] 원문: "한·헝가리 조세조약의 거주자로서" -/
  a1 : w.liable
  /-- [s37] 원문: "타인에게 이전할 법적 또는 계약상의 의무를 부담한 바 없이" -/
  a2 : ¬ w.obligedToPass
  /-- [s40] 원문: "명의와 실질 간에 괴리가 있다고 볼 수 없다" -/
  a3 : ¬ w.nominalLacksControl

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Taxable .territorial w := by
  refine not_taxable_of_shield ⟨.hungary, hf.f2, ⟨Or.inl ⟨Or.inl (fun d => ha.a3 d.1), hf.f3, fun _ => ha.a2⟩, Or.inl ha.a1⟩, ?_⟩
  simp [Relief, TreatyExcluded, hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asserted := .dividend
    claimed := some .hungary
    recipientState := some .hungary
    liable := True
    obligedToPass := False
    nominalLacksControl := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.DomesticSource.Cases.C2018Du38376
