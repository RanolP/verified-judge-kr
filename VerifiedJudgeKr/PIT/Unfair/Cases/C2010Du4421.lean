import VerifiedJudgeKr.PIT.Unfair.Rules

/-!
# 대법원 2011-01-27 선고 2010두4421 (양도 소득세 부과처분 취소)

원문: precedent-kr `세무/대법원/대법원_2011-01-27_2010두4421.md` (sha256 `ad4f88979d0dcedf…`).
문장 대장: `docs/pit101/ledger/2010두4421.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Unfair.Cases.C2010Du4421

namespace I1

/-!
## 쟁점 2010두4421-1 — 보정용

법원의 결론: 부당행위계산 부인 처분이 적법하다
[s66] 원문: "원고의 이 사건 청구를 배척한 것은 결론에 있어서는 정당"

이 판결이 스스로 세운 법리로 증명함: listed_market, no_purpose_needed
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [m9] 원문: "제101조" -/
  f1 : w.basis = .art101
  /-- [s54] 원문: "2001. 6. 12." -/
  f2 : w.actDate = some 20010612
  /-- [s54] 원문: "자신의 형이자 대성산업의 지배주주인" -/
  f3 : w.kin = some .sibling
  /-- [s55] 원문: "시간외 대량매매를 통해 당일의 한국증권거래소 최종시세가액인 1주당 27,600원에 매각" -/
  f4 : w.deal = .sale
  /-- [s55] 원문: "1주당 27,600원" -/
  f5 : w.price = 27600
  /-- [s45] 원문: "상장법인인 대성산업 주식회사" -/
  f6 : w.asset = .listedShare
  /-- [s55] 원문: "대성산업의 주식 489,710주를" -/
  f7 : w.income = .transfer
  /-- [s61] 원문: "대성산업의 주식은 1주당 34,803원" -/
  f8 : w.listedValuation = some 34803

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s64] 원문: "합리적인 경제인이 취할 정상적인 거래로 볼 수 없어" -/
  a1 : ¬ w.rational

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Denied w := by
  refine ⟨?_, ha.a1⟩
  refine ⟨by simp [IncomeCovered, hf.f1, hf.f7], Or.inl ⟨.sibling, hf.f3, trivial⟩, ?_⟩
  simp only [TypeMet, hf.f1, hf.f4]
  exact ⟨34803, .listed 34803 hf.f6 hf.f8, by rw [hf.f5]; decide, Or.inr (Or.inr (by rw [hf.f5]; decide))⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .art101
    actDate := some 20010612
    kin := some .sibling
    deal := .sale
    price := 27600
    asset := .listedShare
    income := .transfer
    listedValuation := some 34803
    rational := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Unfair.Cases.C2010Du4421
