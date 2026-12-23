import VerifiedJudgeKr.NTS.Refund.Rules

/-!
# 대법원 2017-09-07 선고 2017두41740 (양도소득세경정거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-09-07_2017두41740.md` (sha256 `69277b34b425772c…`).
문장 대장: `docs/nts45/ledger/2017두41740.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Refund.Cases.C2017Du41740

namespace I1

/-!
## 쟁점 2017두41740-1 — 검증용(사후 검증)

법원의 결론: 경정청구의 적법 요건(쟁점이 된 요건)을 갖췄다
[s17] 원문: "납세의무자인 원고는 위와 같이 확정된 이 사건 민사판결을 기초로 법 제45조의2 제2항 제1호의 사유를 들어 이 사건 부과처분에 대한 경정을 청구할 수 있다고 보는 것이 옳다"

이 판결이 스스로 세운 법리로 증명함: ruling_meaning
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "이 사건 민사판결의 확정을 이유로 2008년 귀속 양도소득세의 경정을 청구하였고" -/
  f1 : w.event = .ruling .judgment
  /-- [s15] 원문: "위 판결은 2015. 5. 16. 확정되었다" -/
  f2 : w.eventDate = some 20150516
  /-- [s16] 원문: "원고들은 2015. 5. 22. 피고에 대하여" -/
  f3 : w.claimDate = some 20150522
  /-- [s12] 원문: "이 사건 부동산의 양도가액이 임대차보증금 3억 3,000만 원을 포함한 38억 3,000만 원임을 전제로 세액을 다시 계산하여" -/
  f4 : w.basisAmount = some 3830000000
  /-- [s15] 원문: "위 매매계약에 따른 이 사건 부동산의 양도가액은 35억 원이고" -/
  f5 : w.ruledAmount = some 3500000000

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s17] 원문: "그 부과처분을 위한 과세표준 및 세액 산정의 기초가 되는 매매거래상 양도가액의 구체적 범위에 관하여 분쟁이 발생하였고, 그에 관한 소송에서" -/
  a1 : w.aboutBasis

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Ground w := by
  have _ := hf.f2
  have _ := hf.f3
  simp only [Ground, hf.f1]
  exact Or.inl ⟨ha.a1, Or.inr ⟨3830000000, 3500000000, hf.f4, hf.f5, by decide⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    event := .ruling .judgment
    eventDate := some 20150516
    claimDate := some 20150522
    basisAmount := some 3830000000
    ruledAmount := some 3500000000
    aboutBasis := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Refund.Cases.C2017Du41740
