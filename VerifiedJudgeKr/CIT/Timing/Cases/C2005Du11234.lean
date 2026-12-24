import VerifiedJudgeKr.CIT.Timing.Rules

/-!
# 대법원 2007-06-28 선고 2005두11234 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2007-06-28_2005두11234.md` (sha256 `6fcb1e434f5fce6d…`).
문장 대장: `docs/cit40/ledger/2005두11234.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Timing.Cases.C2005Du11234

namespace I3

/-!
## 쟁점 2005두11234-3 — 보정용

법원의 결론: 처분(귀속 판단)이 위법하다
[s15] 원문: "부과처분은 위법하다고 판단한 것은 앞서 본 법리와 기록에 비추어 정당하고"

**미증명** (rule_gap): 취득 시기를 인정할 증거가 없어(증명책임) 귀속을 부정했다. 증명책임 규칙이 없고 실제 취득일도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "1998년 사업연도임을 전제로 한 피고의 이 부분 부과처분" -/
  f1 : w.disp = true
  /-- [s15] 원문: "이 사건 부외자산" -/
  f2 : w.item = .other

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    disp := true
    item := .other }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.CIT.Timing.Cases.C2005Du11234
