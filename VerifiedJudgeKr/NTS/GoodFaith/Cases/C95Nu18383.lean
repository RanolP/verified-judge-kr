import VerifiedJudgeKr.NTS.GoodFaith.Rules

/-!
# 대법원 1997-03-20 선고 95누18383 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-03-20_95누18383.md` (sha256 `82384d5a3649c266…`).
문장 대장: `docs/nts15/ledger/95누18383.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.GoodFaith.Cases.C95Nu18383

namespace I1

/-!
## 쟁점 95누18383-1 — hold-out(사후 검증)

법원의 결론: 원칙 위반이 아니다
[s22] 원문: "신의성실의 원칙이나 금반언의 원칙에 위반되는 것이라 할 수는 없다"

이 판결이 스스로 세운 법리로 증명함: later_contest_deed, mismatched_registration
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "토지거래에 관한 규제를 잠탈하기 위하여 매도자와의 사이에 증여증서를 작성하고 이를 원인증서로 하여 소유권이전등기를 한 후, 피고의 이 사건 증여세부과처분에 대하여 이 사건 토지를 매수취득한 것이고 증여받은 것은 아니라고 주장하여 다투는 것" -/
  f1 : w.betrayalGrounds = [.evasiveRegistration, .laterContest]

theorem holding (w : World) (hf : Findings w) : ¬ TaxpayerBreach w := by
  exact no_taxpayer_of_harmless w (by simp [hf.f1, Conduct.harmless])

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    betrayalGrounds := [.evasiveRegistration, .laterContest] }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.GoodFaith.Cases.C95Nu18383
