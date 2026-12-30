import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 대법원 1998-12-09 선고 98도3282 (특정경제범죄가중처벌등에관한법률위반(사기)(일부인정된죄명:사기·사기방조)·폭력행위등처벌에관한법률위반(일부인정된죄명:공갈미수·협박)·부정수표단속법위반(일부인정된죄명:부정수표단속법위반방조)·단기금융업법위반(일부인정된죄명:단기금융업법위반방조)·폭력행위등처벌에관한법률위반·부정수표단속법위반·유가증권위조·위조유가증권행사·사기(인정된죄명:특정경제범죄가중처벌등에관한법률위반(사기)·사문서위조·위조사문서행사·사기)

원문: precedent-kr `형사/대법원/대법원_1998-12-09_98도3282.md` (sha256 `26a0e37e40a8cbf5…`).
문장 대장: `docs/agg3/ledger/98도3282.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C98Do3282

namespace I1

/-!
## 쟁점 98도3282-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s25] 원문: "제3조 제1항 제2호 소정의 금 5억 원이 되는지를 살펴보았어야 함에도 불구하고"

**미증명** (court_undetermined): 법원은 할인으로 실제 받은 현금만 이득액으로 보고 지급기일까지 채무이행을 연기받은 이익은 산출할 수 없어 합산에서 빼야 한다고 한 뒤(s18, s24), 그 합계가 5억 원이 되는지 살펴보지 않은 원심을 파기환송했다(s25).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s25] 원문: "특정경제범죄가중처벌등에관한법률 제3조 제1항 제2호" -/
  f1 : w.law = .property
  /-- [s19] 원문: "특정경제범죄가중처벌등에관한법률위반(상습사기)" -/
  f2 : w.base = some .habitual
  /-- [s16] 원문: "원심 판시의 수표나 어음이 지급기일에 결제되지 않으리라는 점을 예견하였거나 지급기일에 지급될 수 있다는 확신이 없으면서도 그러한 내용을 수취인에게 고지하지 아니하고 이를 속여서 할인을 받은 사실" -/
  f3 : w.multi = some true
  /-- [s4] 원문: "1998. 9. 14. 선고" -/
  f4 : w.lowerOn = some 19980914

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : OneCrime w := by
  exact Or.inr ⟨hf.f3, Or.inl hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .habitual
    multi := some true
    lowerOn := some 19980914 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.AmountTier.Cases.C98Do3282
