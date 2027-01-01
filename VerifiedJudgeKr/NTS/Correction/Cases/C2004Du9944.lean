import VerifiedJudgeKr.NTS.Correction.Rules

/-!
# 대법원 2006-07-27 선고 2004두9944 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-07-27_2004두9944.md` (sha256 `0bce35d0966c149f…`).
원심: 대구고등법원 2004-07-30 선고 2004누375, precedent-kr `세무/하급심/대구고등법원_2004-07-30_2004누375.md` (sha256 `be5e63a00cf787ec…`).
문장 대장: `docs/nts22/ledger/2004두9944.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Correction.Cases.C2004Du9944

namespace I2

/-!
## 쟁점 2004두9944-2 — 보정용

법원의 결론: 납세자의 주장을 배척한다
[s12] 원문: "그러한 소득처분에 기초하여 원고에게 이 사건 종합소득세부과처분을 한 데에 어떠한 잘못이 있다고 할 수 없다는 취지로 판단한 것으로서 결국, 결론에 있어서는 옳고"

이 판결이 스스로 세운 법리로 증명함: recipient_period_end
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [원심 대구고등법원 2004-07-30 선고 2004누375 · a14] 원문: "이를 소외 회사의 대표이사인 원고에 대한 상여로 소득처분하여"
  상급심에서 파기·배척되지 않음: 처분의 경위는 당사자 사이에 다툼이 없거나 증거로 인정됐고(a11), 대법원은 가산세 기산일만 달리 보았다(s17-s18). 이 부과처분 자체는 s12에서 수긍했다. -/
  f1 : w.disposedAsIncome = some true
  /-- [s12] 원문: "이 사건 사외유출된 소득금액의 귀속자인 원고" -/
  f2 : w.plaintiffRole = some .recipient
  /-- [원심 대구고등법원 2004-07-30 선고 2004누375 · a14] 원문: "1999년 귀속분 종합소득세 21,327,680원(신고·납부불성실가산세 7,676,257원 포함, 납부불성실가산세 기산일 2000. 6. 1.), 2000년 귀속분 종합소득세 51,844,480원(신고·납부불성실가산세 14,452,959원 포함, 납부불성실가산세 기산일 2001. 6. 1.), 2001년 귀속분 종합소득세"
  상급심에서 파기·배척되지 않음: 처분의 경위는 당사자 사이에 다툼이 없거나 증거로 인정됐고(a11), 대법원은 가산세 기산일만 달리 보았다(s17-s18). 이 부과처분 자체는 s12에서 수긍했다. -/
  f3 : w.recipientYears = [1999, 2000, 2001]
  /-- [원심 대구고등법원 2004-07-30 선고 2004누375 · a14] 원문: "이에 따라 2002. 7. 2. 원고에게 1999년 귀속분 종합소득세"
  상급심에서 파기·배척되지 않음: 처분의 경위는 당사자 사이에 다툼이 없거나 증거로 인정됐고(a11), 대법원은 가산세 기산일만 달리 보았다(s17-s18). 이 부과처분 자체는 s12에서 수긍했다. -/
  f4 : w.recipientTaxedOn = some 20020702

theorem holding (w : World) (hf : Findings w) : RecipientAssessable w := by
  refine ⟨⟨hf.f1, .recipient, hf.f2, rfl, rfl⟩, by simp [hf.f3], 20020702, hf.f4, ?_⟩
  rw [hf.f3]
  decide

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    disposedAsIncome := some true
    plaintiffRole := some .recipient
    recipientYears := [1999, 2000, 2001]
    recipientTaxedOn := some 20020702 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.Correction.Cases.C2004Du9944
