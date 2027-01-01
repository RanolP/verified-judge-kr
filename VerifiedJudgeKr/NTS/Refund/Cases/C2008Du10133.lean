import VerifiedJudgeKr.NTS.Refund.Rules

/-!
# 대법원 2010-12-09 선고 2008두10133 (상속세경정청구)

원문: precedent-kr `세무/대법원/대법원_2010-12-09_2008두10133.md` (sha256 `5fa2c72cbcb35227…`).
문장 대장: `docs/nts45/ledger/2008두10133.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Refund.Cases.C2008Du10133

namespace I1

/-!
## 쟁점 2008두10133-1 — 보정용

법원의 결론: 경정청구의 적법 요건(쟁점이 된 요건)을 갖췄다
[s16] 원문: "이러한 망인의 연대보증채무의 확정은 구 국세기본법 제45조의2 제2항 제1호 소정의 후발적 경정청구사유에 해당한다고 봄이 상당하다"

이 판결이 스스로 세운 법리로 증명함: surety_fixed
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "2004. 9. 13. 위 판결이 그대로 확정된 사실" -/
  f1 : w.event = .ruling .judgment
  /-- [s15] 원문: "주채무자인 소외 주식회사가 변제자력도 있었기 때문에 원고들은 1998. 3. 12. 상속세 과세표준 및 세액을 신고하면서 망인의 위 연대보증채무를 상속재산의 가액에서 공제하지 아니하였고, 피고도 1999. 8. 5. 이를 토대로 원고들에게 당초 상속세 부과처분을 한 사실" -/
  f2 : w.taxedDeal = some "이 사건 제1, 2 대출금채무의 연대보증"
  /-- [s15] 원문: "망인의 상속인들인 원고들에게 이 사건 제1, 2 대출금채무의 원금 합계 149,670,545원 및 그에 대한 지연손해금의 지급을 구하는 민사소송을 제기하여" -/
  f3 : w.suitDeal = some "이 사건 제1, 2 대출금채무의 연대보증"
  /-- [s15] 원문: "당시 이 사건 제1, 2 대출금채무는 아직 변제기가 도래하지 아니하였고 주채무자인 소외 주식회사가 변제자력도 있었기 때문에 원고들은 1998. 3. 12. 상속세 과세표준 및 세액을 신고하면서 망인의 위 연대보증채무를 상속재산의 가액에서 공제하지 아니하였고, 피고도 1999. 8. 5. 이를 토대로 원고들에게 당초 상속세 부과처분을 한 사실" -/
  f4 : w.suretyExcluded = some true
  /-- [s15] 원문: "그 후 소외 주식회사가 2000. 9. 30. 부도를 내고 폐업하여 변제불능의 무자력 상태가 되자" -/
  f5 : w.principalInsolvent = some true
  /-- [s15] 원문: "내용의 판결(이하 ‘이 사건 민사판결’이라고 한다)을 선고받았고, 2004. 9. 13. 위 판결이 그대로 확정된 사실" -/
  f6 : w.heirsOrdered = some true

theorem holding (w : World) (hf : Findings w) : Ground w := by
  simp only [Ground, hf.f1]
  exact Or.inl ⟨Or.inr ⟨_, hf.f2, hf.f3⟩, Or.inr (Or.inr (Or.inl ⟨hf.f4, hf.f5, hf.f6⟩))⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    event := .ruling .judgment
    taxedDeal := some "이 사건 제1, 2 대출금채무의 연대보증"
    suitDeal := some "이 사건 제1, 2 대출금채무의 연대보증"
    suretyExcluded := some true
    principalInsolvent := some true
    heirsOrdered := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Refund.Cases.C2008Du10133
