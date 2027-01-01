import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 2008-12-24 선고 2006두8372 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2008-12-24_2006두8372.md` (sha256 `14c7864858b9b6ff…`).
문장 대장: `docs/vat6/ledger/2006두8372.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C2006Du8372

namespace I3

/-!
## 쟁점 2006두8372-3 — 보정용

법원의 결론: 과세되는 재화의 공급이다
[s22] 원문: "원고의 폐업시의 잔존재화라는 결론에 있어서는 정당하고"

이 판결이 스스로 세운 법리로 증명함: trust_reversion
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "이 사건 건물의 공사가 중단된 상태로 방치" -/
  f1 : w.object = some .building
  /-- [s26] 원문: "원고의 폐업일인 2001. 6. 30." -/
  f2 : w.closedOn = some 20010630
  /-- [s9] 원문: "원고는 그 사업장의 소유자가 1999. 7. 22.경 변경되었음에도 법상 정정신고를 하지 아니한데다가 2001년 제1기 예정·확정 및 2001년 제2기 예정 부가가치세를 신고하지 아니한 점 등에 비추어 원고가 적어도 2001년 초경에는 사업을 폐지하였다고 볼 수 있어" -/
  f3 : w.business = some .otherTaxable
  /-- [s26] 원문: "원고의 폐업일인 2001. 6. 30." -/
  f4 : w.date = 20010630
  /-- [s12] 원문: "이 사건 건물의 공사가 중단된 상태로 방치되어 오다가 1998. 12. 31. 신탁기간이 만료하였고, 신탁기간의 연장신청도 없었음을 알 수 있으므로, 결국 이 사건 토지 위에 건물을 신축하여 이를 제3자에게 분양한다는 원고와 코레트신탁 사이의 신탁계약" -/
  f5 : w.saleTrustUnfinished = some true
  /-- [s12] 원문: "1998. 12. 31. 신탁기간이 만료하였고, 신탁기간의 연장신청도 없었음을" -/
  f6 : w.trustTermExpiredOn = some 19981231
  /-- [s21] 원문: "신축 중인 건물을 누구에게 귀속시킬 것인가에 대하여는 아무런 약정이 없음을" -/
  f7 : w.reversionClause = some false
  /-- [s26] 원문: "2004. 6. 17.에 이르러 주식회사 두앤캔 및 박배우에게 위 토지와 건물을" -/
  f8 : w.contractedOn = some 20040617

theorem holding (w : World) (hf : Findings w) : ClosureSupply w := by
  exact ⟨by simp [Goods, hf.f1], ⟨_, hf.f3⟩, ⟨_, hf.f2⟩,
    Or.inr ⟨hf.f5, hf.f7, _, _, _, hf.f6, hf.f2, hf.f8, by decide, by decide, by decide⟩,
    fun h => absurd h (by rw [hf.f4]; decide), by simp [CausedBeforeClosure, hf.f8, hf.f2]⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .building
    closedOn := some 20010630
    business := some .otherTaxable
    date := 20010630
    saleTrustUnfinished := some true
    trustTermExpiredOn := some 19981231
    reversionClause := some false
    contractedOn := some 20040617 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.VAT.Supply.Cases.C2006Du8372
