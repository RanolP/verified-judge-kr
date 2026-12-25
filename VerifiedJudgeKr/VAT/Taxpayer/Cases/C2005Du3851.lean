import VerifiedJudgeKr.VAT.Taxpayer.Rules

/-!
# 대법원 2006-09-28 선고 2005두3851 (부가가치세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-09-28_2005두3851.md` (sha256 `92a136d9b2310107…`).
문장 대장: `docs/vat3/ledger/2005두3851.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Taxpayer.Cases.C2005Du3851

namespace I1

/-!
## 쟁점 2005두3851-1 — 보정용

법원의 결론: 납세의무자(사업자) 해당 여부에 관한 처분의 전제가 맞다
[s9] 원문: "사업상 독립적으로 재화를 공급하는 자에 해당한다고 판단한 것은 옳은 것으로 수긍이 가고"

**미증명** (no_facts): 판결에 거래의 개별 사실(약정·결제·역할의 내용)이 적혀 있지 않고, 사업형태·계속적 의사 또는 업의 경영을 말하는 구절이 없다. 다툼(위탁매매인지 자기 계산인지)은 s8의 판단 한 문장뿐이라 판단 전제로만 옮겼다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "원고는 자기의 계산으로 자동차 생산·판매회사로부터 자동차를 구입하여 자신이 물색한 구매자에게 판매하였다" -/
  a1 : w.supplier = some .subject

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    supplier := some .subject }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Taxpayer.Cases.C2005Du3851
