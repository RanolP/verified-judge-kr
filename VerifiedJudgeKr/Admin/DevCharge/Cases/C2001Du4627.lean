import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 2003-03-14 선고 2001두4627 (개발부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2003-03-14_2001두4627.md` (sha256 `3b2bb53d556faed4…`).
문장 대장: `docs/devcharge5/ledger/2001두4627.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C2001Du4627

namespace I1

/-!
## 쟁점 2001두4627-1 — 보정용

법원의 결론: 실제 매입가액으로 개시시점 지가를 산정한다(또는 다툰 요건을 갖췄거나 다툰 금액이 매입가액에 든다)
[s11] 원문: "위 토지들에 대한 개시시점지가는 위 매입가액을 기준으로 산정함이 옳다"

이 판결이 스스로 세운 법리로 증명함: price_unconstitutional
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "원고들이 이 사건 토지 중 위 부동산목록 ① 내지 ⑤ 기재 토지들을 ㉤란 기재와 같은 매입가액으로 각 매수한 사실을 인정하였는바, 기록에 비추어 살펴보니, 원심의 이러한 사실인정은 옳고" -/
  f1 : w.priceShown = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "이 사건 개발사업이 종료될 당시의 법률인 구 개발이익환수에관한법률(1997. 8. 30. 법률 제5409호로 개정되기 전의 것, 이하 ‘구법’이라 한다)이라고 한 것은 정당하고" -/
  a1 : w.priceRegime = some .y1993

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ActualPriceBase w := by
  exact ⟨hf.f1, by simp [ha.a1]⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    priceRegime := some .y1993
    priceShown := some true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C2001Du4627
