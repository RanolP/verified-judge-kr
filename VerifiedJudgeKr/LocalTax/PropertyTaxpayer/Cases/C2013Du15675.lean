import VerifiedJudgeKr.LocalTax.PropertyTaxpayer.Rules

/-!
# 대법원 2014-04-24 선고 2013두15675 (재산세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2014-04-24_2013두15675.md` (sha256 `0530a629cc3d89b1…`).
문장 대장: `docs/prop107/ledger/2013두15675.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.PropertyTaxpayer.Cases.C2013Du15675

namespace I1

/-!
## 쟁점 2013두15675-1 — 보정용

법원의 결론: 지목된 사람은 납세의무자가 아니다(파기환송은 그 방향)
[s12] 원문: "원고가 이 사건 토지의 사용권을 무상으로 부여받았음을 전제로 원고에게 2010년분 재산세 등을 부과한 이 사건 처분은 위법하다고 판단하였다"

이 판결이 스스로 세운 법리로 증명함: installment_use
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "2010년분 재산세" -/
  f1 : 20100101 ≤ w.taxDate ∧ w.taxDate ≤ 20101231
  /-- [s11] 원문: "원고가 2009. 4. 7. 서울특별시로부터 이 사건 토지를 대금 3,600억 원에 매수하되, 계약금 360억 원은 계약체결일에 지급하고 나머지 3,240억 원은 계약체결일부터 5년 동안 6개월마다 균등하게 10회에 걸쳐 연부로 지급하기로 하는 이 사건 매매계약을 체결" -/
  f2 : w.holding = some .installmentBuyer
  /-- [s11] 원문: "원고는 2010. 3. 12. 서울특별시로부터 건축 인·허가 업무 진행을 위한 토지사용승인을 받은" -/
  f3 : w.useGrant = some .limitedPurpose

theorem holding (w : World) (hf : Findings w) : ¬ Liable w := by
  have hH := hf.f2
  have h10 := hf.f1.1
  intro h
  rcases h with h | h | h | h | h | h | h | h
  · exact not_owner_of_installmentBuyer w hH h.2
  · exact absurd (Nat.lt_of_le_of_lt h10 h.1) (by decide)
  · exact absurd (hH.symm.trans h.1) (by simp)
  · exact absurd (hH.symm.trans h.1) (by simp)
  · rcases h.2.2 with g | g
    · exact absurd (Nat.lt_of_le_of_lt h10 g) (by decide)
    · exact absurd (hf.f3.symm.trans g.1) (by simp)
  · exact absurd (hH.symm.trans h.1) (by simp)
  · exact h.2.2.2.2.2.1 hH
  · exact absurd (hH.symm.trans h.1) (by simp)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxDate := 20100601
    holding := some .installmentBuyer
    useGrant := some .limitedPurpose }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.PropertyTaxpayer.Cases.C2013Du15675
