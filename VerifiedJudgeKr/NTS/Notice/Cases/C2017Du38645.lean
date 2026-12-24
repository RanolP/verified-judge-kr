import VerifiedJudgeKr.NTS.Notice.Rules

/-!
# 대법원 2019-07-04 선고 2017두38645 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2019-07-04_2017두38645.md` (sha256 `ba754287a285f1dc…`).
문장 대장: `docs/ntc9/ledger/2017두38645.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Notice.Cases.C2017Du38645

namespace I1

/-!
## 쟁점 2017두38645-1 — 검증용(사후 검증)

법원의 결론: 그 고지 하자를 이유로는 처분이 취소·무효가 되지 않는다
[s23] 원문: "그에 관한 법인세 본세 징수처분을 위법하다고 보기 어렵다"

**미증명** (rule_gap): 법리(s18)의 요건은 "명백한 오기임을 알 수 있고", "정당한 세액의 산출근거를 쉽게 알 수 있어" 불복에 지장이 없는 것이다. 두 평가를 전제로 받으면 결론을 쪼개 받는 것이 되고(s21·s22), 금액에서 오기의 명백성을 끌어내는 일반 규칙은 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "법인세 본세와 관련하여 세액산출근거에 과세표준과 산출세액은 모두 기재되어 있으나" -/
  f1 : w.tax = some .corporate
  /-- [s19] 원문: "세액산출근거에 과세표준과 산출세액은 모두 기재되어 있으나" -/
  f2 : .base ∈ w.written

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := some .corporate
    written := [.base] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Notice.Cases.C2017Du38645
