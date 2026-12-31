import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 1998-09-04 선고 98두7565 (개발부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1998-09-04_98두7565.md` (sha256 `05b63cba1b5a23dd…`).
문장 대장: `docs/devcharge5/ledger/98두7565.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C98Du7565

namespace I1

/-!
## 쟁점 98두7565-1 — 보정용

법원의 결론: 실제 매입가액으로 개시시점 지가를 산정한다(또는 다툰 요건을 갖췄거나 다툰 금액이 매입가액에 든다)
[s12] 원문: "그 가액을 기준으로 부과개시시점지가를 산정하여야 할 것인데도"

이 판결이 스스로 세운 법리로 증명함: price_unconstitutional
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "기록에 의하면 그 신고한 매입가액이 인정된다" -/
  f1 : w.priceShown = some true
  /-- [m1] 원문: "개발이익환수에관한법률(1993. 6. 11. 법률 제4563호로 개정된 것) 제10조 제3항" -/
  f2 : w.priceRegime = some .y1993
  /-- [s12] 원문: "사인으로부터 매입하였던 원심 판시 제1토지 내지 제9토지" -/
  f3 : w.acquisition = some .privateSale

theorem holding (w : World) (hf : Findings w) : ActualPriceBase w := by
  simp [ActualPriceBase, hf.f1, hf.f2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    priceShown := some true
    priceRegime := some .y1993
    acquisition := some .privateSale }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C98Du7565
