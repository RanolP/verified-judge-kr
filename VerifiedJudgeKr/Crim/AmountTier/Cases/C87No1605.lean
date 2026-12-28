import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 서울고등법원 1987-08-18 선고 87노1605 (특정경제범죄가중처벌등에관한법률위반(횡령)피고사건)

원문: precedent-kr `형사/하급심/서울고등법원_1987-08-18_87노1605.md` (sha256 `8a733ddf1c6243f7…`).
문장 대장: `docs/agg3/ledger/87노1605.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C87No1605

namespace I1

/-!
## 쟁점 87노1605-1 — hold-out(사후 검증)

법원의 결론: 가중처벌 조항에 해당한다
[s42] 원문: "특정경제범죄가중처벌등에관한법률 제3조 제1항 제3호"

**미증명** (rule_gap): 순환: 이득액이 직권판단의 대상인데 2억 원은 그 결론이다. 공유물 횡령의 이득액을 다른 공유자의 지분 상당액으로 정하는 규칙과 어휘가 없다. 또 이 판결이 사실심의 마지막 판결이라 원심 선고일(lowerOn)이 없고 이 판결의 선고일도 문장에 없다. 1990. 12. 31. 개정법이 이 액수에 더 가벼워서, 재판이 그 전에 끝났다는 사실 없이는 적용할 시행본(Applies)이 서지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s42] 원문: "특정경제범죄가중처벌등에관한법률 제3조 제1항" -/
  f1 : w.law = .property
  /-- [s36] 원문: "횡령하고" -/
  f2 : w.base = some .embezzlement
  /-- [s33] 원문: "1986.7.30. 11:00경" -/
  f3 : w.endedOn = some 19860730
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.lowerOn = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s41] 원문: "피고인의 판시 소위는" -/
  a1 : w.baseCrime

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.baseCrime ∧ Covered w := by
  exact ⟨ha.a1, by simp [Covered, hf.f1, hf.f2]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .embezzlement
    endedOn := some 19860730
    baseCrime := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.AmountTier.Cases.C87No1605
