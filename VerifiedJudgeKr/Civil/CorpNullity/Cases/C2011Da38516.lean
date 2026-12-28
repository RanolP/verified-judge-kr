import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 대법원 2011-09-29 선고 2011다38516 (어음금)

원문: precedent-kr `민사/대법원/대법원_2011-09-29_2011다38516.md` (sha256 `8a6326b5108a6e9f…`).
문장 대장: `docs/corpnull429/ledger/2011다38516.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C2011Da38516

namespace I1

/-!
## 쟁점 2011다38516-1 — 보정용

법원의 결론: 분할 전 채무를 갚을 책임이 있다
[s16] 원문: "피고는 소외 회사와 연대하여 이 사건 약속어음금채무를 변제할 책임이 있다고 보아야 한다"

**미증명** (no_facts): 순환: 원고가 알고 있는 채권자인지가 유일하게 다툰 점이고, 판결문은 이를 어음 배서의 경과 등을 종합한 평가로만 말한다. 예측하지 못한 손해의 우려가 없는 경우(noSurprise)가 아니라는 말도 없다. 분할 전 채무이고, 알고 있는 채권자라면 채권자보호절차를 지키지 못한 것이라는 조건부 명제만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "소외 회사의 재산의 일부인 전기공사업, 전문소방시설공사업 부분을 분할하여 이를 피고와 분할합병하고" -/
  f1 : w.respondent = some .recipient
  /-- [s10] 원문: "소외 회사는 2007. 4. 23. 액면 42,000,000원의 약속어음 1장(이하 ‘이 사건 약속어음’이라 한다)을 수취인 백지로 하여 발행하였는데" -/
  f2 : w.debtOn = some 20070423
  /-- [s10] 원문: "피고는 2007. 7. 12.에 위와 같은 분할합병에 관한 등기를 마친 사실" -/
  f3 : w.splitOn = some 20070712
  /-- [s10] 원문: "2007. 5. 15. 자 분할합병계약을 승인하는 내용의 결의를 하였으며" -/
  f4 : w.route = some .resolution
  /-- [s10] 원문: "피고가 상법 제530조의9 제1항의 연대책임을 면하고 소외 회사의 채무 중 전기공사업, 전문소방시설공사업과 관련된 채무만을 부담하는 것으로 규정되어 있는 사실" -/
  f5 : w.clause = some .contributed
  /-- [s10] 원문: "분할합병공고를 하였으나" -/
  f6 : w.publicNotice = some true
  /-- [s10] 원문: "원고에 대하여 별도로 위와 같은 내용의 최고를 하지 않은 사실" -/
  f7 : w.individualNotice = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : PreSplit w ∧ (Known w → ¬ NoticeOk w) := by
  refine ⟨Or.inr (Or.inr (Or.inl ⟨_, _, hf.f2, hf.f3, by decide⟩)), fun hk hn => ?_⟩
  have h := hn.2 hk
  rw [hf.f7] at h
  cases h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    respondent := some .recipient
    debtOn := some 20070423
    splitOn := some 20070712
    route := some .resolution
    clause := some .contributed
    publicNotice := some true
    individualNotice := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CorpNullity.Cases.C2011Da38516
