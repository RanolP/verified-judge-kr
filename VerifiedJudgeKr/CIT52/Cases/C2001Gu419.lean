import VerifiedJudgeKr.CIT52.Rules

/-!
# 서울행정법원 2001-07-24 선고 2001구419 (법인세부과처분취소)

원문: precedent-kr `세무/하급심/서울행정법원_2001-07-24_2001구419.md` (sha256 `5517405cdc427a51…`).
문장 대장: `docs/cit52/ledger/2001구419.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2001Gu419

namespace I1

/-!
## 쟁점 2001구419-1 — hold-out(사후 검증)

법원의 결론: 부당행위계산으로 부인한다
[s30] 원문: "원고의 소외 회사 발행의 신주인수는 특수관계자로부터 자산을 시가를 초과하여 매입함으로써 조세의 부담을 부당히 감소시킨 부당행위계산의 부인대상 행위에 해당한다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 법인세법(1998. 12. 28. 법률 제5581호로 전문 개정되기 전의 것) 제20조" -/
  f1 : w.lawBefore = some 5581
  /-- [m1] 원문: "구 법인세법시행령(1998. 12. 31. 대통령령 제15970호로 전문 개정되기 전의 것) 제46조 제2항" -/
  f2 : w.decreeBefore = some 15970
  /-- [s20] 원문: "10억 원(100,000주×10,000원/주)의 신주를 인수하고" -/
  f3 : w.form = .newShare
  /-- [s29] 원문: "원고 및 소외 회사가 법인 주주를 포함하여 동일인 내지 가족 등이 발행주식 총수의 100분의 30 이상을 출자하고 있는 특수관계자로서" -/
  f4 : ∃ r, 300 ≤ r ∧ Tie.investee (some r) ∈ w.tiesFromTaxpayer
  /-- [s28] 원문: "원고가 납입한 신주인수대금은 주당 10,000원이었던 점" -/
  f5 : w.price = 10000
  /-- [s21] 원문: "비상장주식인 소외 회사의 1주당 평가액은 0원이었다" -/
  f6 : w.asset = .unlistedShare
  /-- [s28] 원문: "구 상속세및증여세법(1998. 12. 28. 법률 제5582호로 개정되기 전의 것) 제63조, 같은법시행령(1998. 12. 31. 대통령령 제15193호로 개정되기 전의 것) 제54조의 규정을 준용하여 평가한 신주의 평가액은 0이었던 반면" -/
  f7 : w.supplementary = some 0
  /-- [s10] 원문: "1996. 7. 23. 10억 원(액면가 10,000원, 100,000주)" -/
  f8 : 19960723 ≤ w.actDate

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s28] 원문: "원고의 이 사건 신주인수는 특수관계자로부터 시가를 초과하여 자산을 고가로 매입한 경우에 해당함은 분명하다" -/
  a1 : AboveAny w
  /-- [s29] 원문: "건전한 사회통념이나 상관행에 비추어 경제적 합리성을 무시한 비정상적인 거래행위" -/
  a2 : ¬ w.rational

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Denied w := by
  obtain ⟨r, hr, hm⟩ := hf.f4
  refine ⟨Or.inl ⟨_, hm, Or.inl (Or.inr (Or.inl ⟨hr, by simp [decreeHas, hf.f2], Or.inr (Nat.le_trans (by decide : (19920101 : Nat) ≤ 19960723) hf.f8)⟩))⟩, ?_, ha.a2⟩
  simp only [TypeMet, hf.f3]
  exact ⟨ha.a1, Or.inl (by simp [OldLaw, hf.f1])⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5581
    decreeBefore := some 15970
    form := .newShare
    tiesFromTaxpayer := [.investee (some 300)]
    price := 10000
    asset := .unlistedShare
    supplementary := some 0
    supplementaryLawful := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, ⟨300, by decide, by simp [model, World.base]⟩, rfl, rfl, rfl, by decide⟩, ⟨⟨0, .supplementary 0 (fun c h => by simp [ComparableOk, model, World.base] at h) (Or.inl rfl) rfl trivial, by decide⟩, by simp [model, World.base]⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C2001Gu419
