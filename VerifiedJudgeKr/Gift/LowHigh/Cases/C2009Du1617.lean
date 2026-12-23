import VerifiedJudgeKr.Gift.LowHigh.Rules

/-!
# 대법원 2011-01-27 선고 2009두1617 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2011-01-27_2009두1617.md` (sha256 `acfcbca5783a6928…`).
문장 대장: `docs/gift35/ledger/2009두1617.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.LowHigh.Cases.C2009Du1617

namespace I1

/-!
## 쟁점 2009두1617-1 — 보정용

법원의 결론: 과세할 수 없다(처분이 위법하다)
[s11] 원문: "원고가 소외 2 주식회사의 주주가 아닌 이상 소외 1이 원고의 특수관계자에 해당하지 않는다고 본 결론은 정당하므로"

이 판결이 스스로 세운 법리로 증명함: own_stake
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2003. 12. 30. 법률 제7010호로 개정되기 전의 것) 제35조 제1항 제1호" -/
  f1 : w.article = .itgta35
  /-- [m1] 원문: "구 상속세 및 증여세법(2003. 12. 30. 법률 제7010호로 개정되기 전의 것) 제35조 제1항 제1호" -/
  f2 : w.lawBefore = some 7010
  /-- [m1] 원문: "구 상속세 및 증여세법 시행령(2002. 12. 30. 대통령령 제17828호로 개정되기 전의 것)" -/
  f3 : w.decreeBefore = some 17828
  /-- [s11] 원문: "원고가 소외 1로부터 소외 2 주식회사의 비상장주식 3,685주(이하 ‘이 사건 주식’이라 한다)를 양수한 사실" -/
  f4 : w.direction = .lowPurchase
  /-- [s11] 원문: "소외 2 주식회사는 원고의 부(父) 소외 3이 대표이사로서 그 발행주식총수 중 55.67%(25,050주)를 보유한 반면, 원고는 소외 2 주식회사의 이사일 뿐 주주가 아니고, 소외 1은 소외 2 주식회사의 감사인 사실" -/
  f5 : ∃ t, w.grounds = [.direct (.officerOfInvestee (some 0) t)]

theorem holding (w : World) (hf : Findings w) : GroundsFail w := by
  obtain ⟨t, ht⟩ := hf.f5
  refine ⟨by simp [ht], ?_⟩
  intro g hg
  simp [ht] at hg
  subst hg
  refine ⟨Or.inl hf.f1, ?_⟩
  cases t <;> simp [TieQualifies, Art19, Art2_2, hf.f3, StakeOk]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 7010
    decreeBefore := some 17828
    grounds := [.direct (.officerOfInvestee (some 0) (some 5567))] }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl, rfl, ⟨some 5567, rfl⟩⟩

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2009두1617-2 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s15] 원문: "원심이 처분의 동일성이 없음을 전제로 피고의 예비적 주장을 배척한 것은 처분사유의 변경에 관한 법리를 오해하여 심리를 다하지 아니함으로써 판결에 영향을 미친 위법이 있다 할 것이므로"

**미증명** (court_undetermined): 대법원은 예비적 처분사유의 추가가 허용된다고만 판단하고 파기환송했다. 주식의 실질 보유자가 소외 3인지, 저가양수인지는 판단하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2003. 12. 30. 법률 제7010호로 개정되기 전의 것) 제35조 제1항 제1호" -/
  f1 : w.article = .itgta35
  /-- [m1] 원문: "구 상속세 및 증여세법(2003. 12. 30. 법률 제7010호로 개정되기 전의 것) 제35조 제1항 제1호" -/
  f2 : w.lawBefore = some 7010
  /-- [m1] 원문: "구 상속세 및 증여세법 시행령(2002. 12. 30. 대통령령 제17828호로 개정되기 전의 것)" -/
  f3 : w.decreeBefore = some 17828
  /-- [s14] 원문: "원고는 특수관계자인 소외 3으로부터 이 사건 주식을 저가로 양수하였다는 처분사유를 예비적으로 추가한 것" -/
  f4 : w.grounds = [.direct .relative]

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 7010
    decreeBefore := some 17828
    grounds := [.direct .relative] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.LowHigh.Cases.C2009Du1617
