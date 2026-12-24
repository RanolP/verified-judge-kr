import VerifiedJudgeKr.CIT.Interest.Rules

/-!
# 대법원 1992-10-27 선고 91누11643 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-10-27_91누11643.md` (sha256 `13744b7889dbbb12…`).
문장 대장: `docs/cit28/ledger/91누11643.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Interest.Cases.C91Nu11643

namespace I1

/-!
## 쟁점 91누11643-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s54] 원문: "위 규정의 효력에 관한 법리를 오해하여 판결결과에 영향을 미친 위법이 있다"

**미증명** (court_undetermined): 대법원은 시행규칙의 골프장 규정이 무효라는 원심 전제를 파기했을 뿐, 이 사건 골프장이 비업무용인지는 판단하지 않고 환송했다(옛 값 lawful은 방향일 뿐이다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "안양골프장" -/
  f1 : w.ground = .golf

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := .golf }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 91누11643-2 — hold-out(사후 검증)

법원의 결론: 손금불산입 대상에 해당하지 않는다
[s51] 원문: "원고 법인의 업무에 관련이 있는 자산에 해당한다고 보아야 할 것이다"

**미증명** (rule_gap): 유지관리비 손금불산입의 근거인 구 법 제16조 제7호·영 제30조 제1호의 "업무에 관련이 없는 자산" 요건은 이 영역(지급이자) 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "안양골프장" -/
  f1 : w.ground = .golf

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := .golf }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.Interest.Cases.C91Nu11643
