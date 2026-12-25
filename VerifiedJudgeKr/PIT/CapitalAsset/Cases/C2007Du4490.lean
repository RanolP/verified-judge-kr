import VerifiedJudgeKr.PIT.CapitalAsset.Rules

/-!
# 대법원 2008-05-08 선고 2007두4490 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2008-05-08_2007두4490.md` (sha256 `27c89265ac32b5c4…`).
원심: 서울고등법원 2007-01-25 선고 2006누16559, precedent-kr `세무/하급심/서울고등법원_2007-01-25_2006누16559.md` (sha256 `e84217bfe6fb26b5…`).
제1심: 서울행정법원 2006-06-22 선고 2005구합34725, precedent-kr `세무/하급심/서울행정법원_2006-06-22_2005구합34725.md` (sha256 `58624481ffaf28f2…`).
문장 대장: `docs/pit94/ledger/2007두4490.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.CapitalAsset.Cases.C2007Du4490

namespace I1

/-!
## 쟁점 2007두4490-1 — 보정용

법원의 결론: 그 과세는 위법하다
[s10] 원문: "‘주식 등’에 ‘신주인수권’이 포함된 것으로 볼 수 없다고 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: enumeration
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(2000. 12. 29. 법률 제6292호로 개정되기 전의 것) 제94조 제3호" -/
  f1 : w.lawBefore = some 6292
  /-- [s10] 원문: "이 사건 신주인수권의 각 양도" -/
  f2 : w.asset = some .preemptiveRight
  /-- [m1] 원문: "구 소득세법 시행령(1999. 12. 31. 대통령령 제16664호로 개정되기 전의 것) 제157조 제4항" -/
  f3 : w.decreeBefore = some 16664
  /-- [제1심 서울행정법원 2006-06-22 선고 2005구합34725 · b13] 원문: "1999년 현재 한국증권거래소에 상장된 법인인 주식회사 코리아써키트"
  상급심에서 파기·배척되지 않음: 원심(a16)이 제1심 이유를 그대로 인용했고, 상고이유는 신주인수권이 상장주식 조항의 주식 등에 드는지만 다투었으며(s10) 대법원은 상장 여부를 달리 보지 않았다. -/
  f4 : w.listing = some .exchange

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "신주인수권은 법률적, 경제적으로 주주로서의 권리를 표창하는 주식과 동일한 것으로 보기는 어려우므로" -/
  a1 : ¬ w.sameAsShare

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Taxable w := by
  intro h
  have hs : ¬ ShareItem w := by
    intro h
    rcases h with h | ⟨_, h | ⟨_, h⟩ | ⟨_, h⟩⟩
    · simp [hf.f2] at h
    · exact ha.a1 h
    · exact h ⟨16664, hf.f3, by omega⟩
    · exact h ⟨6292, hf.f1, by omega⟩
  rcases h with h | h | h | h | h | h
  · simp [LandCharge, hf.f2] at h
  · simp [RightCharge, hf.f2] at h
  · simp [RelocationCharge, hf.f2] at h
  · exact hs h.1
  · simp [OldKosdaqCharge, hf.f2] at h
  · simp [UnlistedShareCharge, hf.f4] at h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 6292
    asset := some .preemptiveRight
    decreeBefore := some 16664
    listing := some .exchange }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.CapitalAsset.Cases.C2007Du4490
