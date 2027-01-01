import VerifiedJudgeKr.NTS.Refund.Rules

/-!
# 대법원 2015-07-23 선고 2012두8885 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2015-07-23_2012두8885.md` (sha256 `0d7c0492d99ca655…`).
문장 대장: `docs/nts45/ledger/2012두8885.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Refund.Cases.C2012Du8885

namespace I1

/-!
## 쟁점 2012두8885-1 — 검증용(사후 검증)

법원의 결론: 경정청구의 적법 요건(쟁점이 된 요건)을 갖췄다
[s14] 원문: "당초에 위법소득에 관한 납세의무가 성립하였던 적이 있음을 이유로 한 이 사건 처분 중 원고가 구하는 5억 2,900만 원에 관한 부분은 위법하다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: forfeiture, levy_despite
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "위 7억 원 중 압수된 5억 2,900만 원은 몰수, 이미 소비한 1억 7,100만 원은 추징을 명하는 판결을 선고받아 그 무렵 위 판결이 확정된 사실" -/
  f1 : w.event = .forfeiture
  /-- [s13] 원문: "2010. 7. 15. 원고에게 2005년 귀속 종합소득세를 부과하는 처분을 하였다가" -/
  f2 : w.determined = true
  /-- [s13] 원문: "2005년 귀속 종합소득세" -/
  f3 : w.taxYear = some 2005
  /-- [s13] 원문: "원고는 2008. 1. 23. 이에 관하여 특정경제범죄가중처벌등에관한법률위반(알선수재)죄로 징역 1년 6월에 집행유예 2년과 함께 위 7억 원 중 압수된 5억 2,900만 원은 몰수, 이미 소비한 1억 7,100만 원은 추징을 명하는 판결을 선고받아 그 무렵 위 판결이 확정된 사실" -/
  f4 : ∃ e, w.eventDate = some e ∧ e < 20090101
  /-- [s13] 원문: "2010. 10. 7. 원고가 유가증권 중개 및 알선을 목적으로 하는 금융 중개·알선업자였다는 이유로 이를 사업소득으로 경정하여 부과하는 이 사건 처분을 한 사실" -/
  f5 : w.levyDate = some 20101007

theorem holding (w : World) (hf : Findings w) : ¬ w.exceptional → LevyUnlawful w := by
  intro hx
  obtain ⟨e, he, hl⟩ := hf.f4
  exact ⟨by simpa only [Ground, hf.f1] using hx, e, _, he, hf.f5, Nat.lt_of_lt_of_le hl (by decide)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    event := .forfeiture
    determined := true
    taxYear := some 2005
    eventDate := some 20080123
    levyDate := some 20101007 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Refund.Cases.C2012Du8885
