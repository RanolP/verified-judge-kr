import VerifiedJudgeKr.NTS.Correction.Rules

/-!
# 대법원 2006-07-13 선고 2004두4604 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-07-13_2004두4604.md` (sha256 `2c9d7c6e9e9f9434…`).
원심: 대구고등법원 2004-03-19 선고 2003누1210, precedent-kr `세무/하급심/대구고등법원_2004-03-19_2003누1210.md` (sha256 `43971d4ec73ff2c3…`).
문장 대장: `docs/nts22/ledger/2004두4604.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Correction.Cases.C2004Du4604

namespace I4

/-!
## 쟁점 2004두4604-4 — 보정용

법원의 결론: 납세자의 주장을 배척한다
[s20] 원문: "그러한 소득처분에 기초하여 원고 2에게 이 사건 종합소득세부과처분을 한 것이 정당하다고 판단한 원심판결은 결국, 결론에 있어서는 옳고"

이 판결이 스스로 세운 법리로 증명함: recipient_period_end
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "그러한 소득처분에 기초하여 원고 2에게" -/
  f1 : w.disposedAsIncome = some true
  /-- [s20] 원문: "이 사건 사외유출된 소득금액의 귀속자인 원고 2" -/
  f2 : w.plaintiffRole = some .recipient
  /-- [원심 대구고등법원 2004-03-19 선고 2003누1210 · a48] 원문: "2000년 귀속 종합소득세 85,319,229원을 부과처분"
  상급심에서 파기·배척되지 않음: 처분의 경위는 당사자 사이에 다툼이 없거나 증거로 인정됐고(a30), 대법원은 원고 2에 대한 종합소득세부과처분이 정당하다는 결론을 수긍했다(s20). -/
  f3 : w.recipientYears = [2000]
  /-- [원심 대구고등법원 2004-03-19 선고 2003누1210 · a48] 원문: "그 후 다시 피고는 2002. 6. 3. 위 종합소득세"
  상급심에서 파기·배척되지 않음: 처분의 경위는 당사자 사이에 다툼이 없거나 증거로 인정됐고(a30), 대법원은 원고 2에 대한 종합소득세부과처분이 정당하다는 결론을 수긍했다(s20). -/
  f4 : w.recipientTaxedOn = some 20020603

theorem holding (w : World) (hf : Findings w) : RecipientAssessable w := by
  refine ⟨⟨hf.f1, .recipient, hf.f2, rfl, rfl⟩, by simp [hf.f3], 20020603, hf.f4, ?_⟩
  rw [hf.f3]
  decide

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    disposedAsIncome := some true
    plaintiffRole := some .recipient
    recipientYears := [2000]
    recipientTaxedOn := some 20020603 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.NTS.Correction.Cases.C2004Du4604
