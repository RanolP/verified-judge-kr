import VerifiedJudgeKr.PIT.Unfair.Rules

/-!
# 대법원 2011-01-13 선고 2008두4770 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2011-01-13_2008두4770.md` (sha256 `2e534c6230f03723…`).
문장 대장: `docs/pit101/ledger/2008두4770.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Unfair.Cases.C2008Du4770

namespace I1

/-!
## 쟁점 2008두4770-1 — 보정용

법원의 결론: 부당행위계산 부인 처분이 적법하다
[s14] 원문: "원심의 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: listed_market
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "제101조 제1항" -/
  f1 : w.basis = .art101
  /-- [s13] 원문: "2002. 5. 13." -/
  f2 : w.actDate = some 20020513
  /-- [s13] 원문: "원고의 동생 소외 2에게" -/
  f3 : w.kin = some .sibling
  /-- [s13] 원문: "3,450원(이하 ‘이 사건 양도가격’이라 한다)에 양도한 사실" -/
  f4 : w.deal = .sale
  /-- [s13] 원문: "3,450원" -/
  f5 : w.price = 3450
  /-- [s13] 원문: "상장법인인 소외 1 주식회사" -/
  f6 : w.asset = .listedShare
  /-- [s13] 원문: "이 사건 주식’이라 한다)를 신고대량매매를 통하여" -/
  f7 : w.income = .transfer
  /-- [s13] 원문: "평균액 3,892원에 할증률 20%의 최대주주 할증가액을 가산한 4,760원" -/
  f8 : w.listedValuation = some 4760

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "경제적 합리성을 무시한 비정상적인 거래에 해당하므로" -/
  a1 : ¬ w.rational

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Denied w := by
  refine ⟨?_, ha.a1⟩
  refine ⟨by simp [IncomeCovered, hf.f1, hf.f7], Or.inl ⟨.sibling, hf.f3, trivial⟩, ?_⟩
  simp only [TypeMet, hf.f1, hf.f4]
  exact ⟨4760, .listed 4760 hf.f6 hf.f8, by rw [hf.f5]; decide, Or.inr (Or.inr (by rw [hf.f5]; decide))⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .art101
    actDate := some 20020513
    kin := some .sibling
    deal := .sale
    price := 3450
    asset := .listedShare
    income := .transfer
    listedValuation := some 4760
    rational := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Unfair.Cases.C2008Du4770
