import VerifiedJudgeKr.Gift.CapitalDeal.Rules

/-!
# 대법원 2015-09-10 선고 2013두22437 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2015-09-10_2013두22437.md` (sha256 `016a043753af7903…`).
원심: 서울고등법원 2013-09-27 선고 2013누11422, precedent-kr `세무/하급심/서울고등법원_2013-09-27_2013누11422.md` (sha256 `14a83693912bbe61…`).
제1심: 서울행정법원 2013-03-22 선고 2012구합37210, precedent-kr `세무/하급심/서울행정법원_2013-03-22_2012구합37210.md` (sha256 `9df30d69c5b64272…`).
문장 대장: `docs/gift38/ledger/2013두22437.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.CapitalDeal.Cases.C2013Du22437

namespace I1

/-!
## 쟁점 2013두22437-1 — 검증용(사후 검증)

법원의 결론: 그 과세(또는 다툼 있는 요건)는 적법하다
[s16] 원문: "원고들의 주장을 배척한 것은 정당"

이 판결이 스스로 세운 법리로 증명함: payment_date
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "상증세법 제39조 제1항 제1호를 적용할 때" -/
  f1 : w.basis = some .capIncrease
  /-- [제1심 서울행정법원 2013-03-22 선고 2012구합37210 · b10] 원문: "제3자 배정방식 유상증자를 실시한다"
  상급심에서 파기·배척되지 않음: 원심 a10이 제1심 이유를 그대로 인용했고 다툼 없는 사실이다. 상고이유는 기준일이 이사회 결의일이어야 하는지(법리)만 다투었다 -/
  f2 : w.thirdPartyAllot = true
  /-- [제1심 서울행정법원 2013-03-22 선고 2012구합37210 · b15] 원문: "이 사건 주식의 주금납입일 전 2월이 되는 2005. 10. 2.부터 주금납입일 전날인 2005. 12. 1.까지의 최종시세가액 평균액으로 증자후 1주당 평가가액을 재계산하여"
  상급심에서 파기·배척되지 않음: 원심 a10이 제1심 이유를 그대로 인용했고 다툼 없는 사실이다. 상고이유는 기준일이 이사회 결의일이어야 하는지(법리)만 다투었다 -/
  f3 : w.valBase = some .paymentDate
  /-- [제1심 서울행정법원 2013-03-22 선고 2012구합37210 · b12] 원문: "2005. 12. 2. 1주당 1,750원을 납입하고"
  상급심에서 파기·배척되지 않음: 원심 a10이 제1심 이유를 그대로 인용했고 다툼 없는 사실이다. 상고이유는 기준일이 이사회 결의일이어야 하는지(법리)만 다투었다 -/
  f4 : w.giftDate = some 20051202

theorem holding (w : World) (hf : Findings w) : PaymentDateRight w := by
  exact ⟨hf.f1, hf.f3, Or.inl ⟨hf.f2, Or.inl ⟨_, Or.inl hf.f4, by decide⟩⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .capIncrease
    thirdPartyAllot := true
    valBase := some .paymentDate
    giftDate := some 20051202 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.CapitalDeal.Cases.C2013Du22437
