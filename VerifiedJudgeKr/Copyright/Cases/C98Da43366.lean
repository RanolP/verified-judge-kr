import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2001-05-08 선고 98다43366 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2001-05-08_98다43366.md` (sha256 `eff57b9275a7ffda…`).
문장 대장: `docs/copyright/ledger/98다43366.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C98Da43366

namespace I1

/-!
## 쟁점 98다43366-1 — 보정용

법원의 결론: 침해 아님(무죄·책임 부정 방향)
[s11] 원문: "원심의 판단은 정당하고"

**미증명** (rule_gap): 피사체를 충실하게 표현하려는 광고용 제품사진은 창작성이 없다는 것이 일반 법리로 적혀 있지 않다. s9는 고려 요소만 들고, s10의 "창작적 노력 내지 개성을 인정하기 어렵다"는 결론이다. 이 판결 뒤의 사진 판결들에도 이 판결을 법리로 끌어 쓰지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "피고 회사의 햄제품만을 종류별로" -/
  f1 : w.photographedProductOnly

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    photographedProductOnly := True }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Copyright.Ledger.Cases.C98Da43366
