import VerifiedJudgeKr.NTS.Refund.Rules

/-!
# 대법원 2015-07-16 선고 2014두5514 (종합소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2015-07-16_2014두5514.md` (sha256 `8f4cd37c6a0c64ba…`).
문장 대장: `docs/nts45/ledger/2014두5514.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Refund.Cases.C2014Du5514

namespace I1

/-!
## 쟁점 2014두5514-1 — 검증용(사후 검증)

법원의 결론: 경정청구의 적법 요건(쟁점이 된 요건)을 갖췄다
[s16] 원문: "그 후 추징과 같은 위법소득에 내재되어 있던 경제적 이익의 상실가능성이 현실화되는 후발적 사유가 발생하여 소득이 실현되지 아니하는 것으로 확정됨으로써 당초 성립하였던 납세의무가 그 전제를 잃게 되었으므로"

이 판결이 스스로 세운 법리로 증명함: forfeiture
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "특정범죄가중처벌등에관한법률위반(뇌물)죄로 처벌을 받으면서 위 합계 8,800만 원의 추징을 명하는 판결을 선고받은 후 그 항소와 상고가 기각되어 판결이 확정되자 2011. 2. 16. 추징금 8,800만 원을 모두 납부한 사실" -/
  f1 : w.event = .forfeiture
  /-- [s15] 원문: "2011. 2. 16. 추징금 8,800만 원을 모두 납부한 사실" -/
  f2 : w.eventDate = some 20110216
  /-- [s15] 원문: "2012. 9. 1. 원고에게 2008년 귀속 종합소득세를 부과하는 이 사건 처분을 한 사실" -/
  f3 : w.determined = true
  /-- [s15] 원문: "2008년 귀속 종합소득세" -/
  f4 : w.taxYear = some 2008

theorem holding (w : World) (hf : Findings w) : Ground w := by
  have _ := hf.f2
  have _ := hf.f3
  have _ := hf.f4
  simp only [Ground, hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    event := .forfeiture
    eventDate := some 20110216
    determined := true
    taxYear := some 2008 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Refund.Cases.C2014Du5514
