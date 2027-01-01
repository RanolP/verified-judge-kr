import VerifiedJudgeKr.Gift.CapitalDeal.Rules

/-!
# 대법원 2009-08-20 선고 2007두7949 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2009-08-20_2007두7949.md` (sha256 `7b1c920b3ac727d2…`).
원심: 서울고등법원 2007-03-28 선고 2006누18678, precedent-kr `세무/하급심/서울고등법원_2007-03-28_2006누18678.md` (sha256 `9290cb091a16525d…`).
문장 대장: `docs/gift38/ledger/2007두7949.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.CapitalDeal.Cases.C2007Du7949

namespace I1

/-!
## 쟁점 2007두7949-1 — 보정용

법원의 결론: 그 과세(또는 다툼 있는 요건)는 적법하다
[s16] 원문: "원고들의 주장을 배척한 것은 정당"

이 판결이 스스로 세운 법리로 증명함: payment_date
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "이 사건 증자에 따른 이익의 계산방법" -/
  f1 : w.basis = some .capIncrease
  /-- [원심 서울고등법원 2007-03-28 선고 2006누18678 · a12] 원문: "제3자 배정방식으로 유상증자하기로 하는 내용의 결의"
  상급심에서 파기·배척되지 않음: 원심이 다툼 없는 사실 등으로 인정한 처분 경위이고, 상고이유는 기준일이 이사회 결의일이어야 하는지(법리)와 소급과세만 다투었다 -/
  f2 : w.thirdPartyAllot = true
  /-- [원심 서울고등법원 2007-03-28 선고 2006누18678 · a15] 원문: "위 주금납입일 전 2월이 되는 날부터 주금납입일 전날까지의 동신에스엔티의 1주당 코스닥 평균종가를 기준으로"
  상급심에서 파기·배척되지 않음: 원심이 다툼 없는 사실 등으로 인정한 처분 경위이고, 상고이유는 기준일이 이사회 결의일이어야 하는지(법리)와 소급과세만 다투었다 -/
  f3 : w.valBase = some .paymentDate

theorem holding (w : World) (hf : Findings w) : w.exceptional ∨ PaymentDateRight w := by
  by_cases he : w.exceptional
  · exact Or.inl he
  · exact Or.inr ⟨hf.f1, hf.f3, Or.inl ⟨hf.f2, Or.inr he⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .capIncrease
    thirdPartyAllot := true
    valBase := some .paymentDate }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.CapitalDeal.Cases.C2007Du7949
