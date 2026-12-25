import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 1997-10-10 선고 96누3463 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-10-10_96누3463.md` (sha256 `ede7b88f579e5f57…`).
문장 대장: `docs/vat26/ledger/96누3463.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C96Nu3463

namespace I1

/-!
## 쟁점 96누3463-1 — hold-out(사후 검증)

법원의 결론: 면세 대상이 아니다
[s28] 원문: "법리를 오해하여 판결 결과에 영향을 미친 위법"

**미증명** (rule_gap): 고지방송이 협찬품과 대가관계에 있는 광고인지가 곧 다툼이고, 광고효과·반대급부라는 판단 하나가 결론이다. 광고를 원자 사실에서 정하는 기준이 조문·법리에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "협찬품에 대한 고지방송" -/
  f1 : w.activity = .broadcasting

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.isAdvertisement → ¬ BroadcastExempt w := by
  intro h hb
  exact hb.2 h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    activity := .broadcasting }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Exempt.Cases.C96Nu3463
