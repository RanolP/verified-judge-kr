import VerifiedJudgeKr.Admin.TaxAction.Rules

/-!
# 대법원 2023-06-29 선고 2020두46073 (조세부과처분무효확인청구[과세처분에 대한 무효확인소송에서 처분사유의 변경이 있는 경우 증명책임 귀속이 문제된 사건])

원문: precedent-kr `세무/대법원/대법원_2023-06-29_2020두46073.md` (sha256 `a533e3f2f22f0770…`).
문장 대장: `docs/adm19/ledger/2020두46073.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.TaxAction.Ledger.Cases.C2020Du46073

namespace I1

/-!
## 쟁점 2020두46073-1 — 검증용(사후 검증)

법원의 결론: 그 행위(부분)는 항고소송의 대상이 된다
[s16] 원문: "이러한 원심의 판단에 이 사건 각 처분의 송달사실 존부에 관한 법리를 오해하는 등으로 판결에 영향을 미친 잘못이 없다"

**미증명** (no_facts): 처분이 존재한다는 결론은 원심이 "판시와 같은 이유로" 부존재로 보기 어렵다고 한 것의 수긍뿐이다(s15-s16). 빠진 사실: 납세고지서의 작성·송달 경위. 전산 입력 사실만으로 처분의 성립·통지를 끌어내는 규칙은 두지 않았고, 원심 결론을 전제로 받으면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "피고들의 전산시스템에는 1996. 6. 15.부터 2000. 6. 10.까지 이 사건 각 처분과 같은 부과처분이 있었던 것으로 입력되어 있다" -/
  f1 : w.act = some (.determination .first)

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some (.determination .first) }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.TaxAction.Ledger.Cases.C2020Du46073
