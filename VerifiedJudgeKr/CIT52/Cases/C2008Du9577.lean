import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2011-03-24 선고 2008두9577 (소득금액 변동통지 처분취소)

원문: precedent-kr `세무/대법원/대법원_2011-03-24_2008두9577.md` (sha256 `ad9e38856ec656ff…`).
문장 대장: `docs/cit52/ledger/2008두9577.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2008Du9577

namespace I1_Ga

/-!
## 쟁점 2008두9577-1-가 — 보정용

법원의 결론: 부당행위계산으로 부인한다
[s16] 원문: "이와 같은 원심의 판단은 정당한 것으로 수긍할 수 있고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "구 법인세법(2007. 12. 31. 법률 제8831호로 개정되기 전의 것, 이하 같다) 제52조" -/
  f1 : w.lawBefore = some 8831
  /-- [s18] 원문: "구 법인세법 시행령(2001. 12. 31. 대통령령 제17457호로 개정되기 전의 것, 이하 같다)" -/
  f2 : w.decreeBefore = some 17457
  /-- [s13] 원문: "합계 98억 5,250만 원(이하 ‘이 사건 거래가액’이라 한다)에 매수하였는데" -/
  f3 : w.form = .purchase
  /-- [s13] 원문: "이 사건 주식을 1주당 56,300원" -/
  f4 : w.price = 56300
  /-- [s12] 원문: "LG LCD의 주식 합계 175,000주" -/
  f5 : w.qty = 175000
  /-- [s13] 원문: "비상장주식인 이 사건 주식" -/
  f6 : w.asset = .unlistedShare
  /-- [s12] 원문: "구 LG전자는 1999. 7. 8." -/
  f7 : w.actDate = 19990708

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "법인세법상 특수관계자인" -/
  a1 : Related w
  /-- [s17] 원문: "이 사건 주식의 시가는 1주당 45,100원" -/
  a2 : Market w 45100
  /-- [s14] 원문: "이 사건 거래는 경제적 합리성이 결여된 비정상적인 행위로서" -/
  a3 : ¬ w.rational

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Denied w := by
  refine ⟨ha.a1, ?_, ha.a3⟩
  simp only [TypeMet, hf.f3]
  refine Or.inl ⟨45100, ha.a2, by simp [hf.f4], ?_⟩
  simp [GapOk, ThresholdOff, decreeLacks, hf.f2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 8831
    decreeBefore := some 17457
    form := .purchase
    price := 56300
    qty := 175000
    asset := .unlistedShare
    actDate := 19990708
    tiesFromTaxpayer := [.officerOrEmployee]
    comparables := [{ amount := 45100 }]
    comparableFit := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩, ⟨Or.inl ⟨.officerOrEmployee, by simp [model, World.base], by simp [TieQualifies]⟩, .comparable { amount := 45100 } ⟨by simp [model, World.base], rfl, trivial⟩, ?_⟩⟩
  simp [model, World.base]

#assert_no_extra_axioms consistent

end I1_Ga

end VJK.CIT52.Cases.C2008Du9577
