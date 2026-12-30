import VerifiedJudgeKr.Admin.PublicPension.Rules

/-!
# 서울행정법원 2009-08-20 선고 2008구합9379 (퇴직연금등감액지급처분취소)

원문: precedent-kr `일반행정/하급심/서울행정법원_2009-08-20_2008구합9379.md` (sha256 `aea11b2c644326e1…`).
문장 대장: `docs/opens65/ledger/2008구합9379.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.PublicPension.Cases.C2008GuHap9379

namespace I1

/-!
## 쟁점 2008구합9379-1 — 검증용(사후 검증)

법원의 결론: 문제된 급여분을 감액할 수 없다
[s45] 원문: "피고의 이 사건 처분은 결국 법률의 근거가 없이 행하여진 것이 되어 위법하게 되었다"

**미증명** (rule_conflict): 규칙은 2008. 12.까지의 급여분에 구법을 계속 적용하고 직무와 관련 없는 범죄도 재직 중의 사유로 보므로, 인정사실에서 감액할 수 있다는 반대 결론이 나온다. 법원은 개선입법 없이 시한이 지나 2009. 1. 1. 효력을 잃은 효과가 계속 중인 이 사건에도 미친다고 보고, 직무·신분과 관련된 범죄로 축소해석하기도 했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고는 1982. 3. 1. 교육직 공무원으로 임용되어" -/
  f1 : w.scheme = some .civil ∧ w.hiredOn = some 19820301
  /-- [s11] 원문: "원고는 2007. 12. 29.자로 당연퇴직되었고" -/
  f2 : w.exit = some (.byLaw 20071229)
  /-- [s10] 원문: "징역 1년에 집행유예 2년, 벌금 1,000,000원을 선고받았고" -/
  f3 : w.penalty = some .imprisonment
  /-- [s45] 원문: "이 사건 처분의 근거가 된 이 사건 법률조항" -/
  f9 : w.reason = some .sentence
  /-- [s10] 원문: "위 판결은 2007. 12. 29. 확정되었다" -/
  f4 : w.finalOn = some 20071229
  /-- [s9] 원문: "2003. 10.경부터 2004. 6.말경까지 사이에 60명의 환자들에게 침을 놓아주고 그 대가로 500,000원 상당을 교부받아 영리를 목적으로 한방의료행위를 업으로 하였다" -/
  f5 : ∃ a b, w.crimes = some [⟨.dated a b, .intent, false⟩] ∧ 20031001 ≤ a ∧ a ≤ 20031031 ∧ 20040601 ≤ b ∧ b ≤ 20040630
  /-- [s13] 원문: "원고의 퇴직연금일시금 및 퇴직수당 중 1/2을 감액하고" -/
  f6 : w.pay = some .lump ∧ w.part = some .whole
  /-- [s11] 원문: "원고는 2007. 12. 29.자로 당연퇴직되었고, 2008. 1. 25. 피고에게 퇴직연금일시금 및 퇴직수당 지급을 청구하였는데, 피고는 2008. 2. 26. 원고에게" -/
  f7 : ∃ m, w.dueFrom = some m ∧ w.dueTo = some (.until_ m) ∧ 200712 ≤ m ∧ m ≤ 200802
  /-- [s43] 원문: "2008. 3. 4. 소가 제기되어 2009. 1. 1. 당시 이 법원에 계속 중이었으므로" -/
  f8 : w.suitStage = some .pending

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    scheme := some .civil
    hiredOn := some 19820301
    exit := some (.byLaw 20071229)
    reason := some .sentence
    penalty := some .imprisonment
    finalOn := some 20071229
    crimes := some [⟨.dated 20031001 20040630, .intent, false⟩]
    pay := some .lump
    part := some .whole
    dueFrom := some 200802
    dueTo := some (.until_ 200802)
    suitStage := some .pending }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ⟨20031001, 20040630, by simp [model, World.base]⟩, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.PublicPension.Cases.C2008GuHap9379
