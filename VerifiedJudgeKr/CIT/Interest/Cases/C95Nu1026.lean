import VerifiedJudgeKr.CIT.Interest.Rules

/-!
# 대법원 1995-06-13 선고 95누1026 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1995-06-13_95누1026.md` (sha256 `e55a2361efa6d140…`).
문장 대장: `docs/cit28/ledger/95누1026.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Interest.Cases.C95Nu1026

namespace I1

/-!
## 쟁점 95누1026-1 — hold-out(사후 검증)

법원의 결론: 손금불산입 대상에 해당하지 않는다
[s10] 원문: "원심의 위와 같은 사실인정과 판단은 모두 정당하고"

이 판결이 스스로 세운 법리로 증명함: admin_restriction
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "1990.1.22.부터 같은 해 7.18.까지 사이에 전후 4회에 걸쳐" -/
  f1 : w.acquired = some 19900718
  /-- [s9] 원문: "경기도지사가 1990.11.10. 도시기반시설확충으로" -/
  f2 : w.restrictedFrom = some 19901110
  /-- [s9] 원문: "1993.10.29. 원고가 신청한 공동주택사업계획승인 신청에 대하여도 위와 같은 사유로 반려" -/
  f3 : w.restriction = some .administrative
  /-- [s9] 원문: "1992사업연도에 있어서는" -/
  f4 : w.fiscalYear = some 1992

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "원고가 위 화성군수로부터 이 사건 토지상에 공동주택건설사업승인을 받을 수 없게 되었다" -/
  a1 : w.blocksPurpose

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ RealtyTarget w := by
  intro h
  exact h.2.2.2.1 ⟨by simp [hf.f3], ha.a1, 19900718, 19901110, 1992, hf.f1, hf.f2, hf.f4, by decide, by decide, Or.inr (Or.inl ⟨by decide, by decide, by decide⟩)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    acquired := some 19900718
    restrictedFrom := some 19901110
    restriction := some .administrative
    fiscalYear := some 1992
    blocksPurpose := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Interest.Cases.C95Nu1026
