import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 2001-06-12 선고 2000두499 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-06-12_2000두499.md` (sha256 `b4b20b3e0eff30d2…`).
문장 대장: `docs/acq7/ledger/2000두499.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C2000Du499

namespace I1

/-!
## 쟁점 2000두499-1 — 보정용

법원의 결론: 성립하지 않는다
[s10] 원문: "원고가 이 사건 부동산을 사실상 취득하였다고 볼 수 없다고 한 원심의 결론은 정당하고"

이 판결이 스스로 세운 법리로 증명함: security_settlement
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "소외 1 소유의 이 사건 부동산에 대하여" -/
  f1 : w.subject = .property
  /-- [s8] 원문: "나머지 대여금채권을 담보하기 위하여" -/
  f2 : w.cause = .security
  /-- [s8] 원문: "본등기의 신청을 보류하였고, 원고는 나중에 소외 1로부터 다른 부동산(아파트)을 대물변제 받고 위 가등기를 말소하였음" -/
  f3 : ¬ w.registeredOwn
  /-- [s9] 원문: "가등기담보등에관한법률 제3조, 제4조에서 정한 청산절차를 거치지 아니한 채" -/
  f4 : w.securitySettled = some false

theorem holding (w : World) (hf : Findings w) : ¬ Liable w := by
  intro h
  simp only [Liable, hf.f1] at h
  have ha := h.2.1
  simp only [Acquired, hf.f2, hf.f4] at ha
  rcases ha with ha | ha
  · exact hf.f3 ha.1
  · cases ha

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .property
    cause := .security
    securitySettled := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C2000Du499
