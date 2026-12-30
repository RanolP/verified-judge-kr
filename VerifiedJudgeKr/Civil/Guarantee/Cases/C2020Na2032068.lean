import VerifiedJudgeKr.Civil.Guarantee.Rules

/-!
# 서울고등법원 2023-03-22 선고 2020나2032068 (청구이의)

원문: precedent-kr `민사/하급심/서울고등법원_2023-03-22_2020나2032068.md` (sha256 `247a7108e8707504…`).
문장 대장: `docs/guar428/ledger/2020나2032068.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Guarantee.Cases.C2020Na2032068

namespace I1

/-!
## 쟁점 2020나2032068-1 — hold-out(사후 검증)

법원의 결론: 방식을 갖추지 못해 보증의 효력이 없다
[s80] 원문: "원고의 보증 의사가 원고의 기명날인이 있는 서면으로 표시되었다고 볼 수 없으므로"

**미증명** (other): 순환. 남은 다툼이 소외 7의 기명날인이 원고에게서 받은 권한에 따른 것인지이고, 위임을 인정하기 부족하다는 법원의 답은 평가 술어 sealAuthorized의 부정과 같다. 그 판단을 전제로 받지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s33] 원문: "2016. 5. 13.과 같은 달 16일 아래와 같은 내용으로 여신거래약정서들과 근보증서들의 작성을 마무리하였는데" -/
  f1 : 20160513 ≤ w.madeOn ∧ w.madeOn ≤ 20160516
  /-- [s35] 원문: "위 대출금채무에 관하여 연대보증하되" -/
  f2 : w.personal = true
  /-- [s33] 원문: "근보증서들의 작성을 마무리하였는데" -/
  f3 : w.writing = true
  /-- [s78] 원문: "소외 7이 이 사건 각 근보증서에 원고의 이름을 기재하고" -/
  f4 : w.signMark = .other
  /-- [s78] 원문: "소외 7이 이 사건 각 근보증서에 원고의 이름을 기재하고 원고의 인감도장을 날인한 사실" -/
  f5 : w.sealMark = .other

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : FormRegime w ∧ ¬ Signed w ∧ w.sealMark = .other := by
  refine ⟨Or.inl ⟨Or.inl (Nat.le_trans (by decide) hf.f1.1), hf.f2⟩, ?_, hf.f5⟩
  intro h
  simp [Signed, hf.f4] at h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    madeOn := 20160513
    writing := true
    signMark := .other
    sealMark := .other }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Guarantee.Cases.C2020Na2032068
