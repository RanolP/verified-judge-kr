import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 1997-12-12 선고 97누7851 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-12-12_97누7851.md` (sha256 `9ab4fde6b52a9d66…`).
문장 대장: `docs/metro13/ledger/97누7851.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C97Nu7851

namespace I3

/-!
## 쟁점 97누7851-3 — hold-out(사후 검증)

법원의 결론: 중과하지 않는다
[s19] 원문: "이 사건 토지의 일부가 다른 업종에 겸용하는 경우에 해당하여 등록세 중과 대상이 된다고 할 수는 없다고 판단하였는바, 기록과 앞서 본 법리에 비추어 살펴보면, 원심의 위와 같은 인정판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: hotel_annex
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m14] 원문: "구 지방세법(1993. 12 27. 법률 제4611호로 개정되기 전의 것) 제138조 제1항" -/
  f1 : w.lawBefore = some 4611
  /-- [m16] 원문: "구 지방세법시행령(1988. 12. 31. 대통령령 제12573호로 개정되기 전의 것) 제101조 제1항 제7호" -/
  f2 : w.decreeBefore = some 12573
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.decreeAsOf = none
  /-- [s19] 원문: "등록세 중과 대상이 된다고 할 수는 없다고 판단하였는바" -/
  f4 : w.tax = .registration
  /-- [s19] 원문: "원고가 부산광역시장으로부터 이 사건 관광호텔의 면적, 객실수 등과 함께 나이트클럽, 사우나 등을 관광호텔 부대시설로 하여 그 종류, 면적 등에 대하여도 관광진흥법에 의한 사업계획변경승인을 받았던 점" -/
  f5 : w.industry = some .hotel
  /-- [s19] 원문: "원고가 부산광역시장으로부터 이 사건 관광호텔의 면적, 객실수 등과 함께 나이트클럽, 사우나 등을 관광호텔 부대시설로 하여 그 종류, 면적 등에 대하여도 관광진흥법에 의한 사업계획변경승인을 받았던 점" -/
  f6 : w.useMode = some .hotelAnnex

theorem holding (w : World) (hf : Findings w) : ExemptUse w := by
  refine ⟨?_, by simp [hf.f5, hf.f6]⟩
  simp only [ExemptIndustry, hf.f5]
  exact ⟨Or.inr ⟨12573, hf.f2, by decide⟩, Or.inl (by simp [decreeLacks, hf.f2])⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4611
    decreeBefore := some 12573
    industry := some .hotel
    useMode := some .hotelAnnex }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.LocalTax.Metro.Cases.C97Nu7851
