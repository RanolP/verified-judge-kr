import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 2008-03-13 선고 2007두22382 (개발부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2008-03-13_2007두22382.md` (sha256 `accda49526bd745b…`).
원심: 서울고등법원 2007-10-05 선고 2007누4317, precedent-kr `일반행정/하급심/서울고등법원_2007-10-05_2007누4317.md` (sha256 `3ec6441f6648af05…`).
문장 대장: `docs/devcharge5/ledger/2007두22382.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C2007Du22382

namespace I1

/-!
## 쟁점 2007두22382-1 — 보정용

법원의 결론: 실제 매입가액으로 개시시점 지가를 산정한다(또는 다툰 요건을 갖췄거나 다툰 금액이 매입가액에 든다)
[s12] 원문: "원심이 위 나머지 토지들의 경우 위 시행령상의 ‘부과개시시점 이전에 매입한 경우’에 해당한다고 본 판단은 결과적으로 옳은 것이므로"

이 판결이 스스로 세운 법리로 증명함: contract_before
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "부과개시시점인 2003. 6. 25. 이전에 매매계약이 체결되어" -/
  f1 : w.contractBefore = some true
  /-- [s12] 원문: "그 계약에서 약정한 금액대로 매매대금이 지급되었고" -/
  f2 : w.paidAsAgreed = some true
  /-- [원심 서울고등법원 2007-10-05 선고 2007누4317 · a63] 원문: "이익환수법 제10조 제3항 단서 제5호에 의한 시행령 제9조 제5항 제1호"
  상급심이 수긍함: [s12] "원심이 위 나머지 토지들의 경우 위 시행령상의 ‘부과개시시점 이전에 매입한 경우’에 해당한다고 본 판단은 결과적으로 옳은 것이므로" -/
  f3 : w.priceRegime = some .enumerated
  /-- [원심 서울고등법원 2007-10-05 선고 2007누4317 · a67] 원문: "잔금을 송금한 내역도 위 매매계약서의 기재 내용과 일치하는 점, 원고는 위 매매계약서의 매매대금을 기준으로 이 사건 2차 개발토지의 취득에 따른 취득세, 등록세 등 제세공과금을 납부한 점 등 변론에 나타난 제반사정을 종합하면, 원고가 이 사건 2차 개발토지를 매수하면서 그 토지소유자들과 작성한 매매계약서는 진정성립이 인정된다"
  상급심이 수긍함: [s12] "원심이 위 나머지 토지들의 경우 위 시행령상의 ‘부과개시시점 이전에 매입한 경우’에 해당한다고 본 판단은 결과적으로 옳은 것이므로" -/
  f4 : w.priceShown = some true
  /-- [원심 서울고등법원 2007-10-05 선고 2007누4317 · a67] 원문: "원고는 위 매매계약서의 매매대금을 기준으로 이 사건 2차 개발토지의 취득에 따른 취득세, 등록세 등 제세공과금을 납부한 점"
  상급심이 수긍함: [s12] "원심이 위 나머지 토지들의 경우 위 시행령상의 ‘부과개시시점 이전에 매입한 경우’에 해당한다고 본 판단은 결과적으로 옳은 것이므로" -/
  f5 : w.taxBase = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "그 매입가액은 정상적인 거래가격이라고 객관적으로 인정되므로" -/
  a1 : w.normalPrice

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ActualPriceBase w := by
  refine ⟨hf.f4, ?_⟩
  simp only [hf.f3]
  exact Or.inr (Or.inr (Or.inr (Or.inr ⟨Or.inl ⟨Or.inr ⟨hf.f1, Or.inl hf.f2⟩, hf.f5⟩, ha.a1⟩)))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    contractBefore := some true
    paidAsAgreed := some true
    priceRegime := some .enumerated
    priceShown := some true
    taxBase := some true
    normalPrice := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C2007Du22382
