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

법원의 결론: 손해배상책임(공제금 지급책임)이 없다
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

**미증명** (rule_conflict): 규칙은 권리관계(소송을 포함한다)에 관한 사항이면 언제나 확인·설명할 사항으로 두고, 취득하려는 의뢰인에게 설명하지 않았으면 위반으로 본다. 피고들은 문서감정서·탄원서의 제출 사실 등을 몰랐다고 인정되어(s41) 이를 설명하지 않은 셈이므로 규칙대로면 위반이 된다. 법원은 소송 관계인의 도움 없이 쉽게 확인할 수 없는 사항까지 설명할 의무는 없고 변호사의 설명을 듣고 판결문·감정서를 보게 한 것으로 의무를 다했다고 보았는데, 규칙에 이 한계가 없다
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s41] 원문: "토지소송에서 이 사건 매도증서가 위조되었을 가능성이 높다는 취지의 문서감정서가 제출된 점" -/
  f1 : w.item = some .rights
  /-- [s34] 원문: "토지소송이 토지사기단에 의한 소송사기라는 내용의 탄원서가 제출된 사실을 매수인인 원고에게" -/
  f2 : w.clientSide = some .acquirer

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := some .rights
    clientSide := some .acquirer }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.Brokerage.Cases.C2007Da44156
