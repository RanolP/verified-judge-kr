import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 1993-08-27 선고 93누7518 (개발부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1993-08-27_93누7518.md` (sha256 `906af35912459fea…`).
문장 대장: `docs/devcharge5/ledger/93누7518.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C93Nu7518

namespace I1

/-!
## 쟁점 93누7518-1 — 보정용

법원의 결론: 실제 매입가액으로 개시시점 지가를 산정한다(또는 다툰 요건을 갖췄거나 다툰 금액이 매입가액에 든다)
[s30] 원문: "입증된 매입가격에 의하여 개발착수시점의 부과대상 토지의 가액을 산정할 수 있다고 본 점에서 당원과 결론을 같이 하고"

이 판결이 스스로 세운 법리로 증명함: bought_after_start, price_old_decree_void
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s26] 원문: "원심에서의 소송중에 실지 매입가격을 입증하였으므로" -/
  f1 : w.priceShown = some true
  /-- [m1] 원문: "구 개발이익환수에관한법률 제10조 제3항" -/
  f2 : w.priceRegime = some .y1989

theorem holding (w : World) (hf : Findings w) : ActualPriceBase w := by
  simp [ActualPriceBase, hf.f1, hf.f2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    priceShown := some true
    priceRegime := some .y1989 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C93Nu7518
