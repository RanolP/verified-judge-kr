import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 2012-11-15 선고 2012다72063 (임금)

원문: precedent-kr `민사/대법원/대법원_2012-11-15_2012다72063.md` (sha256 `5b2c1b541ae3a4ee…`).
원심: 수원지방법원 2012-07-12 선고 2012나1860, precedent-kr `민사/하급심/수원지방법원_2012-07-12_2012나1860.md` (sha256 `84fbc334f4ced53c…`).
제1심: 수원지방법원 안산지원 2011-12-21 선고 2011가단18895, precedent-kr `민사/하급심/수원지방법원 안산지원_2011-12-21_2011가단18895.md` (sha256 `1e08f351674f440d…`).
문장 대장: `docs/cba32/ledger/2012다72063.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C2012Da72063

namespace I1

/-!
## 쟁점 2012다72063-1 — 검증용(사후 검증)

법원의 결론: 문제 된 날에 단체협약이 효력이 있다
[s13] 원문: "갱신된 유효기간인 2011. 2. 11.까지 유효하다고 본 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: officer_pay_transition
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "노동조합 전임자에 대한 급여 지급 조항" -/
  f2 : w.clause = some .unionOfficer
  /-- [제1심 수원지방법원 안산지원 2011-12-21 선고 2011가단18895 · b36] 원문: "단체협약의 유효기간은 2010. 3. 31.로 하되"
  상급심에서 파기·배척되지 않음: 제1심의 기초사실(b22·b75)이고 원심이 제1심 이유를 그대로 인용했으며(a13) 상고이유는 부칙 제3조 단서의 해석과 내용 변경 합의만 다투었다 -/
  f1 : w.agreedEnd = some 20100331
  /-- [제1심 수원지방법원 안산지원 2011-12-21 선고 2011가단18895 · b34] 원문: "피고는 조합원 중 추천을 받은 2명을 전임자로 인정하고, 임금으로"
  상급심에서 파기·배척되지 않음: 제1심의 기초사실(b22·b75)이고 원심이 제1심 이유를 그대로 인용했으며(a13) 상고이유는 부칙 제3조 단서의 해석과 내용 변경 합의만 다투었다 -/
  f3 : w.officerPay = some true
  /-- [제1심 수원지방법원 안산지원 2011-12-21 선고 2011가단18895 · b33] 원문: "피고는 2008. 11. 21. 이 사건 노조와 아래와 같은 내용의 단체협약"
  상급심에서 파기·배척되지 않음: 제1심의 기초사실(b22·b75)이고 원심이 제1심 이유를 그대로 인용했으며(a13) 상고이유는 부칙 제3조 단서의 해석과 내용 변경 합의만 다투었다 -/
  f4 : w.concludedOn = some 20081121
  /-- [제1심 수원지방법원 안산지원 2011-12-21 선고 2011가단18895 · b36] 원문: "유효기간이 만료하여 어느 일방이 단체협약을 해지하더라도 갱신 체결 시까지는 효력이 존속한다"
  상급심에서 파기·배척되지 않음: 제1심의 기초사실(b22·b75)이고 원심이 제1심 이유를 그대로 인용했으며(a13) 상고이유는 부칙 제3조 단서의 해석과 내용 변경 합의만 다투었다 -/
  f5 : w.ext = some .openEnded
  /-- [제1심 수원지방법원 안산지원 2011-12-21 선고 2011가단18895 · b38] 원문: "2010. 3. 31.이 지난 현재까지도 새로운 단체협약을 체결하지 못하고 있다"
  상급심에서 파기·배척되지 않음: 제1심의 기초사실(b22·b75)이고 원심이 제1심 이유를 그대로 인용했으며(a13) 상고이유는 부칙 제3조 단서의 해석과 내용 변경 합의만 다투었다 -/
  f6 : w.newAgreement = some false
  /-- [제1심 수원지방법원 안산지원 2011-12-21 선고 2011가단18895 · b39] 원문: "2010. 8. 11. 이 사건 노조에게"
  상급심에서 파기·배척되지 않음: 제1심의 기초사실(b22·b75)이고 원심이 제1심 이유를 그대로 인용했으며(a13) 상고이유는 부칙 제3조 단서의 해석과 내용 변경 합의만 다투었다 -/
  f7 : w.noticeOn = some 20100811

theorem holding (w : World) (hf : Findings w) : OfficerPayKept w := by
  have hk : ∀ t, 20100701 ≤ t → t < 20110211 → InForce (w.at' t) := by
    intro t h1 h2
    refine ⟨hf.f6, Or.inr ⟨t, rfl, Or.inl ⟨20100331, hf.f1, Nat.lt_of_lt_of_le (by decide) h1⟩, Or.inr (Or.inl ⟨hf.f5, Or.inr ⟨20100811, 6, hf.f7, by decide, ?_⟩⟩)⟩⟩
    have he : addMonths 20100811 6 = 20110211 := by decide
    rw [he]; exact h2
  refine ⟨hf.f2, hf.f3, ⟨_, hf.f4, by decide⟩, hk _ (by decide) (by decide), 20100811, 6, hf.f7, by decide, by decide, ?_⟩
  intro t h1 h2
  have he : addMonths 20100811 6 = 20110211 := by decide
  rw [he] at h2
  exact hk t h1 h2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    agreedEnd := some 20100331
    clause := some .unionOfficer
    officerPay := some true
    concludedOn := some 20081121
    ext := some .openEnded
    newAgreement := some false
    noticeOn := some 20100811 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.CollectiveAgreement.Cases.C2012Da72063
