import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 1996-10-25 선고 96도2022 (상법위반·공정증서원본불실기재·불실기재공정증서원본행사·특정경제범죄가중처벌등에관한법률위반(증재등))

원문: precedent-kr `형사/대법원/대법원_1996-10-25_96도2022.md` (sha256 `054e654d0a9d9293…`).
문장 대장: `docs/confisc48/ledger/96도2022.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C96Do2022

namespace I1

/-!
## 쟁점 96도2022-1 — 검증용(사후 검증)

법원의 결론: 이 피고인에게 이 몫의 몰수·추징을 할 수 없다
[s19] 원문: "피고인에 대하여 위 금 9,000만 원까지 추징을 명한 제1심의 조치는 잘못이라고 판단하고"

**미증명** (vocab_gap): 근거 조항을 옮길 수 없다. 사건명은 특정경제범죄가중처벌등에관한법률위반(증재등)이고 형법의 뇌물죄가 없어, 추징의 근거는 형법 제134조가 아니라 특정경제범죄법의 몰수·추징 조항일 가능성이 크다. 본문은 적용 조항을 말하지 않고 참조조문(m1)만 형법 제134조를 든다. Basis에는 특정경제범죄법이 없다. 같은 금액을 돌려준 몫이 받은 사람에게 귀속된다는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "금 1억 원을 뇌물의 취지로 교부한 사실은 인정할 수 있으나" -/
  f1 : w.side = some .giver
  /-- [s16] 원문: "통장으로 분산 입금시켜 두었다가" -/
  f2 : w.state = some .gone
  /-- [s18] 원문: "명의의 통장으로 그 중 합계 금 9,000만 원을 입금한 사실을 인정할 수 있을 뿐" -/
  f3 : w.flow = some .returnedEquivalent

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : TakerKeeps w := by
  simp [TakerKeeps, hf.f3]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    side := some .giver
    state := some .gone
    flow := some .returnedEquivalent }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.Confiscation.Cases.C96Do2022
