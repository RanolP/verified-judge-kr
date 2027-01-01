import VerifiedJudgeKr.CIT.Timing.Rules

/-!
# 대법원 1984-04-24 선고 83누11 (법인세·방위세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1984-04-24_83누11.md` (sha256 `aadb6e86ebd8c14c…`).
문장 대장: `docs/cit40/ledger/83누11.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Timing.Cases.C83Nu11

namespace I1

/-!
## 쟁점 83누11-1 — hold-out(사후 검증)

법원의 결론: 처분(귀속 판단)이 적법하다
[s13] 원문: "원심의 판단조치는 정당하고"

이 판결이 스스로 세운 법리로 증명함: priorError
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "피고가 이를 손금 부인" -/
  f1 : w.disp = false
  /-- [s11] 원문: "제91기 사업년도(1974.4.1-1974.9.30)의 법인세과세표준을 신고함에 있어서" -/
  f2 : w.errorName = some 91
  /-- [s12] 원문: "제100기 사업년도(1979.1.1 - 같은해 12.31)의 법인세 및 방위세를 자진신고 납부함에 있어서" -/
  f3 : w.yName = some 100

theorem holding (w : World) (hf : Findings w) : UpheldX w := by
  exact Or.inr ⟨hf.f1, Or.inr (.priorError _ _ hf.f2 hf.f3 (by decide) (by decide))⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    disp := false
    errorName := some 91
    yName := some 100 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Timing.Cases.C83Nu11
