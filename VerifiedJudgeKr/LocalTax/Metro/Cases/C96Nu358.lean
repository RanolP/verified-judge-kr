import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 1997-02-28 선고 96누358 (등록세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-02-28_96누358.md` (sha256 `951ef4c579b8e8a9…`).
문장 대장: `docs/metro13/ledger/96누358.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C96Nu358

namespace I1

/-!
## 쟁점 96누358-1 — hold-out(사후 검증)

법원의 결론: 중과한다(중과 처분이 적법하다)
[s10] 원문: "이 사건 부동산이 위 '대도시' 내에 소재하고 있는 이상, 원고가 이 사건 부동산의 등기에 관하여 감면받을 수 있는 세액은 위 일반세율의 5배를 중과하여 산정한 등록세의 50/100이라고 할 것임에도"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (10개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "구 지방세법(1993. 6. 11. 법률 제4561호로 개정되기 전의 것)" -/
  f1 : w.lawBefore = some 4561
  /-- [m1] 원문: "구 지방세법시행령(1993. 3. 6. 대통령령 제13870호로 개정되기 전의 것) 제101조" -/
  f2 : w.decreeBefore = some 13870
  /-- [s7] 원문: "구 지방세법 제138조 제1항 제3호 소정의 '대도시' 내에서의 법인의 설립에 따른 부동산등기에 해당하는 것으로 보고 1993. 3. 17." -/
  f3 : w.tax = .registration
  /-- [s7] 원문: "구 지방세법 제138조 제1항 제3호 소정의 '대도시' 내에서의 법인의 설립에 따른 부동산등기에 해당하는 것으로 보고 1993. 3. 17." -/
  f4 : w.basis = .metroCorp
  /-- [s7] 원문: "구 지방세법 제138조 제1항 제3호 소정의 '대도시' 내에서의 법인의 설립에 따른 부동산등기에 해당하는 것으로 보고 1993. 3. 17." -/
  f5 : w.eventKind = .establishment
  /-- [s7] 원문: "1991. 8. 8. 경기도 오산시 (주소 생략)을 본점소재지로 하여 설립되었고" -/
  f6 : w.eventDate = some 19910808
  /-- [s7] 원문: "1991. 8. 8. 경기도 오산시 (주소 생략)을 본점소재지로 하여 설립되었고" -/
  f7 : w.eventPlace = some .capital
  /-- [s7] 원문: "1992. 12. 30. 오산시 (주소 생략) 공장용지 5,670㎡ 및 그 지상건물(이하 위 부동산 모두를 합하여 이 사건 부동산이라고 한다)을 대금 8억 4,000만 원에 취득하여" -/
  f8 : w.acqDate = some 19921230
  /-- [s7] 원문: "1992. 12. 30. 오산시 (주소 생략) 공장용지 5,670㎡ 및 그 지상건물(이하 위 부동산 모두를 합하여 이 사건 부동산이라고 한다)을 대금 8억 4,000만 원에 취득하여 다음날인 같은 해 12. 31. 원고 명의로 소유권이전등기를 마치고" -/
  f9 : w.regDate = some 19921231
  /-- [s10] 원문: "이 사건 부동산이 위 '대도시' 내에 소재하고 있는 이상" -/
  f10 : w.propPlace = some .capital

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "그가 취득한 이 사건 부동산이 당해 사업을 영위하기 위하여 창업일로부터 2년 이내에 취득한 사업용 재산이라고 하더라도" -/
  a1 : w.related

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Heavy w := by
  have hon : ∀ n d, n < 13870 → d ≤ 19921231 → On w n d := by
    intro n d hn hd
    refine ⟨?_, Or.inl ⟨19921231, ?_, hd⟩⟩
    · simp [decreeHas, hf.f2, hn]
    · simp [taxDate, hf.f3, hf.f9]
  have hm : InMetro w .capital := Or.inr (hon 9274 19790101 (by decide) (by decide))
  simp only [Heavy, hf.f4]
  refine ⟨?_, ⟨.capital, hf.f10, hm, ?_⟩, Or.inl (Or.inr (Or.inl ⟨⟨hf.f4, hf.f3⟩, hon 11751 19850826 (by decide) (by decide), ⟨19910808, 19921230, hf.f6, hf.f8, by decide, by decide⟩, ha.a1⟩))⟩
  · simp only [TriggerMet, hf.f5]
    exact ⟨.capital, hf.f7, hm⟩
  · intro h
    have h1 := h.1
    rw [hf.f5] at h1
    cases h1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4561
    decreeBefore := some 13870
    eventDate := some 19910808
    eventPlace := some .capital
    acqDate := some 19921230
    regDate := some 19921231
    propPlace := some .capital
    related := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C96Nu358
