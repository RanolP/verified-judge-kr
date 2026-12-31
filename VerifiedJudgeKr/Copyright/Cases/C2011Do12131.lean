import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2012-05-10 선고 2011도12131 (저작권법위반방조·저작권법위반(인정된죄명:저작권법위반방조))

원문: precedent-kr `형사/대법원/대법원_2012-05-10_2011도12131.md` (sha256 `60987aafdd534fc3…`).
문장 대장: `docs/copyright/ledger/2011도12131.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2011Do12131

namespace I1

/-!
## 쟁점 2011도12131-1 — 보정용

법원의 결론: 저작권 침해 성립 여부가 아닌 쟁점(손해액·계약 해석·절차·다른 법령)
[s17] 원문: "위와 같은 원심판단에는 저작권법 위반죄의 죄수에 관한 법리를 오해하여 판결에 영향을 미친 위법이 있고, 이 점을 지적하는 상고이유의 주장은 이유 있다."

이 판결이 스스로 세운 법리로 증명함: offense_per_work
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "두 개의 사이트를 통해 유통된 다수 저작권자의 다수 저작물 전체" -/
  f1 : w.infringedWorksDiffer

theorem holding (w : World) (hf : Findings w) : NotSingleOffense w := by
  exact .differentWorks hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    infringedWorksDiffer := True }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Copyright.Ledger.Cases.C2011Do12131
