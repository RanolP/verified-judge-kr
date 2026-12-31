import VerifiedJudgeKr.CIT.Timing.Rules

/-!
# 대법원 2017-10-12 선고 2017두169 (경정청구거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-10-12_2017두169.md` (sha256 `1258d55f03c9eed7…`).
문장 대장: `docs/cit40/ledger/2017두169.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Timing.Cases.C2017Du169

namespace I2

/-!
## 쟁점 2017두169-2 — 검증용(사후 검증)

법원의 결론: 처분(귀속 판단)이 위법하다
[s28] 원문: "원고의 상고이유 주장은 이유 있다"

이 판결이 스스로 세운 법리로 증명함: retainedReversal
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "이 사건 주식매수선택권 비용 전부를 손금에 산입하여 달라는 취지로 경정청구를 하였으나, 피고는 이를 거부하는 이 사건 처분" -/
  f1 : w.disp = false
  /-- [s15] 원문: "기업회계기준에 따라 주식보상비용(장기미지급비용)으로 인식하였으나, 법인세 과세표준을 계산함에 있어서는 이를 손금에 산입하지 아니하고 손금불산입(유보)으로 세무조정을 하였다" -/
  f2 : w.retainedLiability = true
  /-- [s17] 원문: "2007. 10. 1. 엘지카드 주식회사에 사업을 양도하면서 기업회계상 부채로 계상되어 있던 잔여 2,931,736,175원의 장기미지급비용(이하 ‘이 사건 양도액’이라고 한다)도 함께 양도하였다" -/
  f3 : w.goneByTransfer = true

theorem holding (w : World) (hf : Findings w) : StruckX w := by
  exact Or.inr ⟨hf.f1, Or.inr (.retainedReversal hf.f2 hf.f3)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    disp := false
    retainedLiability := true
    goneByTransfer := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.Timing.Cases.C2017Du169
