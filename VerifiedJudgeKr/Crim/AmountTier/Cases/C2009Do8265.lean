import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 대법원 2011-07-28 선고 2009도8265 (부정경쟁방지및영업비밀보호에관한법률위반·업무상배임·특정경제범죄가중처벌등에관한법률위반(횡령)·업무상횡령·사기)

원문: precedent-kr `형사/대법원/대법원_2011-07-28_2009도8265.md` (sha256 `8af0e60b6cfc278b…`).
문장 대장: `docs/agg3/ledger/2009도8265.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C2009Do8265

namespace I1

/-!
## 쟁점 2009도8265-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s22] 원문: "그 횡령액이 특경법 제3조 제1항 소정의 금액에 미달할 여지가 있는"

**미증명** (court_undetermined): 정부과제별로 나눈 횡령액이 5억 원에 미달할 여지가 있다고만 하고 과제별 액수와 가중처벌 여부는 환송심에 맡겼다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "특경법 제3조 제1항 소정의 금액" -/
  f1 : w.law = .property
  /-- [s25] 원문: "특경법(횡령) 위반의 공소사실" -/
  f2 : w.base = some .embezzlement
  /-- [s4] 원문: "서울고법 2009. 7. 29. 선고" -/
  f3 : w.lowerOn = some 20090729
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.endedOn = none

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    base := some .embezzlement
    lowerOn := some 20090729 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.AmountTier.Cases.C2009Do8265
