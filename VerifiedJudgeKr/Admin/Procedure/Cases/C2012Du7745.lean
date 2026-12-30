import VerifiedJudgeKr.Admin.Procedure.Rules

/-!
# 대법원 2014-10-27 선고 2012두7745 (상대가치점수인하고시처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2014-10-27_2012두7745.md` (sha256 `cdf919d19e11b571…`).
문장 대장: `docs/admproc21/ledger/2012두7745.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.Procedure.Cases.C2012Du7745

namespace I1

/-!
## 쟁점 2012두7745-1 — 검증용(사후 검증)

법원의 결론: 의견청취 의무(제22조)를 어기지 않았다
[s23] 원문: "이러한 원심의 판단은 앞서 살펴본 법리에 따른 것으로서 정당하고"

이 판결이 스스로 세운 법리로 증명함: general_notice
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "이 사건 고시에 의하여 수정체수술과 관련한 질병군의 상대가치점수를 종전보다 약 10~25% 정도 인하하는 내용의 처분을 한 것은 수정체수술을 하는 의료기관을 개설·운영하는 개별 안과 의사들을 상대로 한 것이 아니라 불특정 다수의 의사 전부를 상대로 하는 것" -/
  f1 : w.act = .generalNotice
  /-- [s14] 원문: "피고는 2010. 5. 28. 수정체수술과 관련한 질병군의 상대가치점수를" -/
  f2 : w.dispDate = 20100528

theorem holding (w : World) (hf : Findings w) : ¬ OpinionUnlawful w := by
  have h : ¬ Adverse w := by simp [Adverse, hf.f1]
  exact not_opinion_of_not_adverse w h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .generalNotice
    dispDate := 20100528 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.Procedure.Cases.C2012Du7745
