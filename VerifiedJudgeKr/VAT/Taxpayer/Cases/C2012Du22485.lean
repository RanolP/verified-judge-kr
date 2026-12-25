import VerifiedJudgeKr.VAT.Taxpayer.Rules

/-!
# 대법원 2017-05-18 선고 2012두22485 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-05-18_2012두22485.md` (sha256 `0ee7c10b4cbe0565…`).
문장 대장: `docs/vat3/ledger/2012두22485.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Taxpayer.Cases.C2012Du22485

namespace I1

/-!
## 쟁점 2012두22485-1 — 검증용(사후 검증)

법원의 결론: 그 전제가 틀려 처분(의 그 부분)이 위법하다
[s23] 원문: "원고가 이 사건 건물의 공급으로 인한 부가가치세 납세의무자가 아니라는 이유로 이 사건 처분이 위법하다고 본 결론은 정당하고"

**미증명** (no_facts): 1심 b13은 공개매각 유찰 뒤 저축은행이 수의계약으로 취득했다고만 하여, 거래행위의 주체는 여전히 대법원 판단 s22에만 있다(1심 b25·b26의 수익자 납세의무자 판단은 배척되었다). vat6 2012두22485-1은 같은 s22 구절을 판단 전제(`w.actor = .trustee`)로 받아 `¬ Supplied`를 증명했다. 여기서는 누가 공급자인지가 이 쟁점의 다툼이어서 그 구절만으로는 증명하지 않는다. 두 영역의 처리를 맞출지는 사람이 정한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "2009. 2. 23. 피고보조참가인에게 공급됨에 따라" -/
  f1 : w.supplyYear = some 2009
  /-- [s20] 원문: "원고는 위 대출금채무를 담보하기 위하여 2008. 6. 30. 수탁자인 케이비부동산신탁 주식회사" -/
  f2 : w.xIsSettlor = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s22] 원문: "신탁재산의 관리·처분권한에 기초하여 이를 처분한 거래행위를 한 것" -/
  a1 : w.supplier = some .trustee

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    supplyYear := some 2009
    xIsSettlor := true
    supplier := some .trustee }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Taxpayer.Cases.C2012Du22485
