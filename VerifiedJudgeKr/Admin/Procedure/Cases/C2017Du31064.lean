import VerifiedJudgeKr.Admin.Procedure.Rules

/-!
# 대법원 2020-04-29 선고 2017두31064 (우선협상대상자지위배제처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2020-04-29_2017두31064.md` (sha256 `f083100cffa525b1…`).
문장 대장: `docs/admproc21/ledger/2017두31064.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.Procedure.Cases.C2017Du31064

namespace I1

/-!
## 쟁점 2017두31064-1 — hold-out(사후 검증)

법원의 결론: 청문(제22조 제1항, 제21조 제2항) 절차를 어기지 않았다
[s58] 원문: "반드시 청문을 실시할 의무가 있다고 볼 수는 없다"

**미증명** (no_facts): 청문 의무가 없다고 하려면 행정청이 청문이 필요하다고 인정하지 않았다는 사실(제22조 제1항 제2호, hearingByAgency = false)이 있어야 하는데, 판결문은 그 경우를 법리로만 들고(s63) 이 사건에서 그런 인정이 없었다는 구절을 적지 않았다. 남은 길이 그것뿐이라는 것까지만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "원고를 우선협상대상자 지위에서 배제하겠다는 내용의 결정" -/
  f1 : w.act = .benefitWithdrawal
  /-- [s16] 원문: "원고에 대하여" -/
  f2 : w.person = .addressee
  /-- [s16] 원문: "2016. 2. 29." -/
  f3 : w.dispDate = 20160229
  /-- [s64] 원문: "공유재산법이나 피고가 마련한 이 사건 지침에는 우선협상대상자 선정결정을 직권으로 취소·철회하여 우선협상대상자 지위를 박탈하는 처분을 하는 경우에 반드시 청문을 실시하여야 한다는 규정이 없다" -/
  f4 : w.hearingByLaw = false
  /-- [s16] 원문: "원고를 우선협상대상자 지위에서 배제하겠다는 내용의 결정" -/
  f5 : w.basis = .unlisted

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : HearingRequired w → w.hearingByAgency = true := by
  intro h
  rcases h with (h | h) | h | ⟨h, _⟩
  · simp [hf.f4] at h
  · simp [HearingStatute, hf.f5] at h
  · exact h
  · simp [HearingClass, hf.f1] at h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .benefitWithdrawal
    dispDate := 20160229 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.Procedure.Cases.C2017Du31064
