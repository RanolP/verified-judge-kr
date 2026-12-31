import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 1998-09-22 선고 98두5859 (개발부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1998-09-22_98두5859.md` (sha256 `8d9bcbb69eeed739…`).
문장 대장: `docs/devcharge5/ledger/98두5859.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C98Du5859

namespace I1

/-!
## 쟁점 98두5859-1 — 보정용

법원의 결론: 실제 매입가액으로 개시시점 지가를 산정한다(또는 다툰 요건을 갖췄거나 다툰 금액이 매입가액에 든다)
[s8] 원문: "위 토지들에 대한 개시시점지가는 위 가액을 기준으로 산정함이 옳다"

이 판결이 스스로 세운 법리로 증명함: price_unconstitutional
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "실제 매입가액은 원고가 신고한 가액인, 목록1 기재의 토지들은 합계 금 7,976,036,500원, 목록2 기재의 토지들은 합계 금 6,992,910,000원이라는 것이므로" -/
  f1 : w.priceShown = some true
  /-- [m1] 원문: "구 개발이익환수에관한법률(1995. 12. 29. 법률 제5108호로 개정되기 전의 것) 제10조 제3항" -/
  f2 : w.priceRegime = some .y1989 ∨ w.priceRegime = some .y1993

theorem holding (w : World) (hf : Findings w) : ActualPriceBase w := by
  rcases hf.f2 with h | h <;> simp [ActualPriceBase, hf.f1, h]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    priceShown := some true
    priceRegime := some .y1993 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C98Du5859
