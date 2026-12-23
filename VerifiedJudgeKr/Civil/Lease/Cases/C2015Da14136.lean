import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2016-10-13 선고 2015다14136 (배당이의)

원문: precedent-kr `민사/대법원/대법원_2016-10-13_2015다14136.md` (sha256 `fb9d0b07f86916b4…`).
문장 대장: `docs/lease3/ledger/2015다14136.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2015Da14136

namespace I2

/-!
## 쟁점 2015다14136-2 — 검증용(사후 검증)

법원의 결론: 임차인이 그 권리(대항력·우선변제권·최우선변제권)를 주장할 수 있다
[s30] 원문: "이 사건 아파트에 대하여 주택임대차보호법 제3조 제1항에서 정한 대항력을 취득하였다고 할 것이다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "미국 영주권을 취득한 재외국민인 원고가 2009. 2. 27. 소유자 소외인으로부터 이 사건 아파트를 임대차보증금 4억 5,000만 원에 임차한 다음" -/
  f1 : w.leased = true
  /-- [s10] 원문: "이 사건 아파트를 임대차보증금 4억 5,000만 원에 임차" -/
  f2 : w.premises = .dwelling
  /-- [s10] 원문: "소유자 소외인으로부터 이 사건 아파트를 임대차보증금 4억 5,000만 원에 임차" -/
  f3 : w.lessor = .owner
  /-- [s10] 원문: "임대차보증금 4억 5,000만 원에 임차" -/
  f4 : w.deposit = some 450000000
  /-- [s10] 원문: "2009. 3. 16. 임대차보증금을 모두 지급하고 이 사건 아파트를 인도받아" -/
  f5 : w.delivered = some 20090316
  /-- [s10] 원문: "원고는 2009. 3. 10. 서울서부지방법원 용산등기소에서 그 임대차계약서에 확정일자를 받은 사실" -/
  f6 : w.fixedDate = some 20090310
  /-- [s10] 원문: "피고는 소외인으로부터 이 사건 아파트에 관하여 2010. 8. 31. 채권최고액을 4억 9,400만 원으로 한 ‘1차 근저당권’을 설정받고" -/
  f7 : w.rival = .secured

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s29] 원문: "재외국민인 원고의 동거 가족으로서 외국인인 배우자 및 자녀들이 출입국관리법에 따라 이 사건 아파트를 거소로 하여 한 외국인등록은 주택임대차보호법상 대항력의 요건인 주민등록과 동일한 법적 효과가 인정된다고 보아야 한다" -/
  a1 : ∃ y : Nat, w.registered = some y

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Perfected w := by
  obtain ⟨y, hy⟩ := ha.a1
  exact ⟨max 20090316 y, 20090316, y, hf.f5, hy, Nat.le_max_left _ _, Nat.le_max_right _ _⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    deposit := some 450000000
    delivered := some 20090316
    fixedDate := some 20090310
    registered := some 20120103
    rival := .secured }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨⟨20120103, ?_⟩⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.Lease.Cases.C2015Da14136
