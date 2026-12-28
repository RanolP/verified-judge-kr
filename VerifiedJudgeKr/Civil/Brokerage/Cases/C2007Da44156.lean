import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2007-11-15 선고 2007다44156 (손해배상(기)등)

원문: precedent-kr `민사/대법원/대법원_2007-11-15_2007다44156.md` (sha256 `102644646eab5394…`).
문장 대장: `docs/broker33/ledger/2007다44156.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2007Da44156

namespace I1

/-!
## 쟁점 2007다44156-1 — 보정용

법원의 결론: 제30조에 따른 손해배상책임(공제금 지급책임)이 없다. 민법상 책임은 따로 본다
[s20] 원문: "법 제19조 제1항에 의한 손해배상책임을 물을 수는 없다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: broker_only
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "중개업자나 그 보조원이 아닌" -/
  f1 : w.defendant = some .nonBroker

theorem holding (w : World) (hf : Findings w) : ¬ BrokerLiable w := by
  exact not_brokerLiable_of w hf.f1 (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    defendant := some .nonBroker }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2007다44156-2 — 보정용

법원의 결론: 주의의무 위반이 없다
[s51] 원문: "중개업자로서의 선량한 관리자의 주의와 신의성실 의무를 다하였다고 봄이 상당하고, 거기서 더 나아가 위 피고들에게 이 사건 매도증서가 위조되었을 가능성이 높다는 취지의 문서감정서와 위 탄원서의 제출 사실 및 독립당사자참가신청 사실까지 확인·설명할 의무가 있다거나 그와 같은 의무 위반으로 인하여 원고에게 손해를 발생하게 하였다고 보기는 어렵다"

**미증명** (vocab_gap): 순환: 소송자료의 제출 사실까지 확인·설명할 의무가 있는지가 바로 다투어진 점인데, 규칙은 그 사항이 설명할 사항인지에 관한 평가(dutyItem)를 그대로 요구한다. 의무 위반이 없다는 결론에는 다른 모습의 위반이 없다는 평가(otherBreach의 부정)도 필요한데 그것도 결론 자체다
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s49] 원문: "이를 쉽게 확인할 수도 없다는 점" -/
  f1 : w.item = some .other
  /-- [s34] 원문: "토지소송이 토지사기단에 의한 소송사기라는 내용의 탄원서가 제출된 사실을 매수인인 원고에게" -/
  f2 : w.clientSide = some .acquirer

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ w.dutyItem → ¬ ExplanationBreach w := by
  intro h b
  have d := b.1
  simp only [DutyItem, hf.f1] at d
  exact h d

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := some .other
    clientSide := some .acquirer }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.Brokerage.Cases.C2007Da44156
