import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 대법원 2006-11-23 선고 2005두4731 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-11-23_2005두4731.md` (sha256 `addf45e9a482c927…`).
문장 대장: `docs/corpnull429/ledger/2005두4731.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C2005Du4731

namespace I1

/-!
## 쟁점 2005두4731-1 — 검증용(사후 검증)

법원의 결론: 분할 전 채무를 갚을 책임이 있다
[s10] 원문: "원고는 분할 전 덕일건설의 채무에 관하여 연대하여 변제할 책임을 진다"

**미증명** (no_facts): 채권자들이 회사가 알고 있는 채권자인지를 대법원 판결문이 말하지 않는다. 채권자가 분할을 미리 알아 예측하지 못한 손해를 입을 우려가 없는 경우(noSurprise)가 아니라는 말도 없다. 분할 전 채무이고, 알고 있는 채권자라면 채권자보호절차를 지키지 못한 것이라는 조건부 명제만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "회사를 분할하여 원고 회사를 신설하면서" -/
  f1 : w.respondent = some .recipient
  /-- [s12] 원문: "원고가 분할 전 덕일건설의 보증채무 중 일부를 부담하기로 약정하게 된 경위" -/
  f2 : w.debtBefore = some true
  /-- [s10] 원문: "원고 회사에 출자한 재산에 관한 채무만을 원고가 부담하기로 결의하였음에도" -/
  f3 : w.clause = some .contributed
  /-- [s10] 원문: "이를 그 채권자들에 대하여 개별적으로 최고하지 아니한 이상" -/
  f4 : w.individualNotice = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : PreSplit w ∧ (Known w → ¬ NoticeOk w) := by
  refine ⟨Or.inl hf.f2, fun hk hn => ?_⟩
  have h := hn.2 hk
  rw [hf.f4] at h
  cases h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    respondent := some .recipient
    debtBefore := some true
    clause := some .contributed
    individualNotice := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CorpNullity.Cases.C2005Du4731
