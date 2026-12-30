import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 광주고등법원 1981-02-12 선고 79노209 (특정범죄가중처벌등에관한법률위반피고사건)

원문: precedent-kr `형사/하급심/광주고등법원_1981-02-12_79노209.md` (sha256 `6ef874b933a15b82…`).
문장 대장: `docs/agg3/ledger/79노209.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C79No209

namespace I1

/-!
## 쟁점 79노209-1 — hold-out(사후 검증)

법원의 결론: 가중처벌 조항에 해당하지 않는다
[s86] 원문: "피고인들에 대한 판시 (가)항의 소위는 이에 해당되지 아니하게 되어"

**미증명** (rule_gap): 재판시법으로 1980. 12. 18. 개정법을 고르는 데 필요한 판결 선고일을 적을 구절이 없다. 이 판결은 스스로 판결한 사실심인데 그 선고일이 대장 문장에 없고 제1심 선고일도 적혀 있지 않아 lowerOn이 비며, 그러면 뒤의 시행본이 더 가벼울 수 있어 Applies가 서지 않는다. 또 규칙과의 충돌(결론은 같다): 법원은 신고일이 1971. 7.부터 1972. 2. 28.까지 걸친 네 세목을 "1971년도의 조세"로 합했으나 규칙은 기수가 된 역년으로 나눈다. 판결문은 신고일만 적고 납부기한은 적지 않아 기수일도 정할 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s86] 원문: "위 특정범죄가중처벌등에 관한 법률 제8조 제1항은" -/
  f1 : w.law = .tax
  /-- [s88] 원문: "조세범처벌법 제9조 제1항 제3호에만 해당하게 되었는바" -/
  f2 : w.base = some .taxEvasion
  /-- [s37] 원문: "통행세 금 1,063,327원을 포탈하고, 1971. 7. 24. 동 세무서에 동 회사의 1971년도 상반기 법인영업세 과세표준액을 신고하면서 실제 운송수입금에 대한 법인영업세 과세표준액이 금 87,757,285원인데도 금 87,550,788원으로 허위신고하여 그 신고액에 대한 법인영업세만을 부과받아 납부함으로써 그 과세표준차액 금 206,497원에 대한 법인영업세 금 1,734원을 포탈하고, 1971. 1. 31. 동 세무서에 동 회사의 1971년도 하반기 법인영업세 과세표준액을 신고하면서 과세표준액이 금 104,209,571원인데도 금 83,149,491원으로 허위신고하여 그 신고액에 대한 법인영업세만을 부과받아 납부함으로써 그 과세표준차액금 21,060,080원에 대한 법인영업세 금 176,904원을 포탈하고, 동년 1년간의 그 회사 과세소득금액(법인세과세표준액)이 23,747,009원임에도 불구하고, 1972. 2. 28. 동 세무서에 동 회사의 1971년도 법인세과세표준액을 신고하면서 그 과세표준액이 금 23,747,009원인데도 금 2,480,432원으로 허위신고하여 그 신고액에 대한 법인세만을 부과받아 납부함으로써 그 과세소득금 차액 금 21,266,577원에 대한 법인세 금 10,249,803원을 포탈하여서 사위의 방법으로 동 회사의 1971년도의 조세 합계 금 11,491,768원을 포탈하고" -/
  f3 : w.acts.map (·.gain) = [.cash 1063327, .cash 1734, .cash 176904, .cash 10249803]
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.lowerOn = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Covered w ∧ sumActs w.acts = 11491768 ∧ lightest w.law 19801218 19801218 (sumActs w.acts) = none := by
  have h : sumActs w.acts = 11491768 := by
    have e : sumActs w.acts = ((w.acts.map (·.gain)).map Gain.value).sum := by simp [sumActs, List.map_map, Function.comp_def]
    rw [e, hf.f3]
    decide
  refine ⟨by simp [Covered, hf.f1, hf.f2], h, ?_⟩
  rw [hf.f1, h]
  decide

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .tax
    base := some .taxEvasion
    acts := [⟨.cash 1063327, .self, none, none, none⟩, ⟨.cash 1734, .self, none, none, none⟩, ⟨.cash 176904, .self, none, none, none⟩, ⟨.cash 10249803, .self, none, none, none⟩] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.AmountTier.Cases.C79No209
