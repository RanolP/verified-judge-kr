import VerifiedJudgeKr.CIT.Timing.Rules

/-!
# 대법원 1984-12-11 선고 84누512 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1984-12-11_84누512.md` (sha256 `2ce2ac8ae6ea2769…`).
문장 대장: `docs/cit40/ledger/84누512.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Timing.Cases.C84Nu512

namespace I1

/-!
## 쟁점 84누512-1 — hold-out(사후 검증)

법원의 결론: 처분(귀속 판단)이 위법하다

**미증명** (no_facts): 1981 사업연도의 개시일·종료일이 판결문에 없다. 일부 영수일 규칙도 개시일(1983년 전)이 있어야 적용된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "이 사건 토지를 대금7억원에 양도" -/
  f1 : w.item = Item.asset
  /-- [s11] 원문: "1982.1.12 중도금조로 금 3억원을 지급받은" -/
  f2 : w.partPaid = some 19820112
  /-- [s11] 원문: "1981사업년도에 귀속되는 것임을 전제로 한" -/
  f3 : w.disp = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := Item.asset
    partPaid := some 19820112
    disp := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Timing.Cases.C84Nu512
