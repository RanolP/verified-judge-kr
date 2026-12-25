import VerifiedJudgeKr.CIT.Timing.Rules

/-!
# 대법원 1990-10-30 선고 90누325 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-10-30_90누325.md` (sha256 `56c293aeebe325df…`).
문장 대장: `docs/cit40/ledger/90누325.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Timing.Cases.C90Nu325

namespace I1

/-!
## 쟁점 90누325-1 — hold-out(사후 검증)

법원의 결론: 처분(귀속 판단)이 적법하다

**미증명** (no_facts): 어음별 소멸시효 완성일과 1987 사업연도의 기간이 판결문에 없다(1982~1986년 사이라고만 한다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "약속어음 중 그 지급기일이 1979년부터 1983년에 이르는 것은" -/
  f1 : w.item = Item.lossExtinct
  /-- [s21] 원문: "대손으로 회계처리한 1987. 사업연도의 손금에 산입할 수 없다고" -/
  f2 : w.disp = false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := Item.lossExtinct
    disp := false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Timing.Cases.C90Nu325
