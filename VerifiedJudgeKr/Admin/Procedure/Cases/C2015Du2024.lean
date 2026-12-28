import VerifiedJudgeKr.Admin.Procedure.Rules

/-!
# 대법원 2015-09-10 선고 2015두2024 (판매업무정지처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2015-09-10_2015두2024.md` (sha256 `fc67ccbba9e4be3d…`).
문장 대장: `docs/admproc21/ledger/2015두2024.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.Procedure.Cases.C2015Du2024

namespace I1

/-!
## 쟁점 2015두2024-1 — 검증용(사후 검증)

법원의 결론: 이유 제시(제23조) 절차를 어기지 않았다
[s30] 원문: "원심의 위와 같은 판단은 정당하고, 거기에 상고이유 주장과 같이 행정절차법 제23조 제1항이 정한 처분의 근거와 이유 제시에 관한 법리를 오해하는 등의 위법이 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s28] 원문: "이 사건 처분서에 행정처분의 기준이 되는 근거 법령이 분명하게 제시되어 있는 점" -/
  f1 : w.docLaw = true
  /-- [s28] 원문: "그 처분사유로 ‘원고가 2010. 12. 1.부터 2011. 8. 30.까지 의료기기 판매촉진을 목적으로 28개 의료기관 등에 침대, 컴퓨터 등 병원사용비품의 경제적 이익 등을 제공함’이라고 기재되어 있는 점" -/
  f2 : w.docFacts = true

theorem holding (w : World) (hf : Findings w) : ¬ ReasonUnlawful w := by
  exact not_reason_of_doc w hf.f1 hf.f2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    docLaw := true
    docFacts := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.Procedure.Cases.C2015Du2024
