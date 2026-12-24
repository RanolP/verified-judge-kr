import VerifiedJudgeKr.NTS.Audit.Rules

/-!
# 대법원 2016-12-15 선고 2016두47659 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2016-12-15_2016두47659.md` (sha256 `5c8e4cbe34cc1977…`).
문장 대장: `docs/nts81/ledger/2016두47659.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS81.Cases.C2016Du47659

namespace I1

/-!
## 쟁점 2016두47659-1 — 검증용(사후 검증)

법원의 결론: 그 처분(조사결정)은 위법하다
[s54] 원문: "이 사건 세무조사는 위법하므로 그에 근거하여 수집된 과세자료를 기초로 이루어진 이 사건 처분 역시 위법하다"

이 판결이 스스로 세운 법리로 증명함: abuse
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "2012. 9. 6.부터 같은 해 12. 4.까지" -/
  f1 : ∃ d, w.auditStart = some d ∧ 20120906 ≤ d
  /-- [s13] 원문: "세무조사를 통하여 압박하는 방법으로 소외 1로 하여금 토지 소유권을 반환하게 하기 위하여" -/
  f2 : w.privatePurpose = true
  /-- [s8] 원문: "법인세통합조사를 실시하여 소외 1이 2004. 12. 31. 그 소유의 이 사건 회사 주식 1,009주를 원고에게 명의신탁한 사실을 확인하고, 피고에게 과세자료를 통보하였다" -/
  f3 : w.basedOnAudit = true

theorem holding (w : World) (hf : Findings w) : AbuseDefect w := by
  refine ⟨?_, Or.inl hf.f2, hf.f3⟩
  obtain ⟨d, hd, h⟩ := hf.f1
  exact ⟨d, hd, Nat.le_trans (by decide) h⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    auditStart := some 20120906
    privatePurpose := true
    basedOnAudit := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2016두47659-2 — 검증용(사후 검증)

법원의 결론: 그 처분(조사결정)은 위법하다
[s55] 원문: "세무조사 대상자 선정에 관한 법리를 오해하거나 채증법칙을 위반하여 사실을 오인한 잘못이 없다"

이 판결이 스스로 세운 법리로 증명함: selection
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "2012. 9. 6.부터 같은 해 12. 4.까지" -/
  f1 : ∃ d, w.auditStart = some d ∧ 20120906 ≤ d
  /-- [s8] 원문: "법인세통합조사를 실시하여" -/
  f2 : w.laterFormalAudit = true
  /-- [s27] 원문: "제3호의 ‘납세자에 대한 구체적인 탈세 제보가 있는 경우’ 또는 제4호의 ‘신고 내용에 탈루나 오류의 혐의를 인정할 만한 명백한 자료가 있는 경우’" -/
  f3 : w.selectionRaised = some [.tip, .clearMaterial]
  /-- [s8] 원문: "피고에게 과세자료를 통보하였다" -/
  f4 : w.basedOnAudit = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s27] 원문: "위 탈세제보서만으로는 구 국세기본법 제81조의6 제2항 제3호의 ‘납세자에 대한 구체적인 탈세 제보가 있는 경우’" -/
  a1 : ¬ w.selHeld .tip
  /-- [s27] 원문: "이 사건 탈세제보서에 기초하여 세무조사의 범위를 넓히는 내용으로 작성된 내부 문건에 불과하므로 마찬가지로 위 경우에 해당한다고 볼 수 없다" -/
  a2 : ¬ w.selHeld .clearMaterial

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : SelectionDefect w := by
  refine ⟨?_, hf.f2, ⟨_, hf.f3, fun g hg => ?_⟩, hf.f4⟩
  · obtain ⟨d, hd, h⟩ := hf.f1
    exact ⟨d, hd, Nat.le_trans (by decide) h⟩
  · simp at hg
    rcases hg with rfl | rfl
    · exact ha.a1
    · exact ha.a2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    auditStart := some 20120906
    laterFormalAudit := true
    basedOnAudit := true
    selectionRaised := some [.tip, .clearMaterial] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS81.Cases.C2016Du47659
