import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2004-10-27 선고 2003두9893 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2004-10-27_2003두9893.md` (sha256 `d0cd481952fe87eb…`).
문장 대장: `docs/cit52/ledger/2003두9893.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2003Du9893

namespace I1

/-!
## 쟁점 2003두9893-1 — 보정용

법원의 결론: 부당행위계산으로 부인한다
[s18] 원문: "원심의 위와 같은 사실인정 및 판단은 정당하고"

**미증명** (rule_gap): (1) 특수관계: 인정사실은 납세의무자 법인 자신이 상대방에 100% 출자했다는 것뿐인데, 규칙의 TieQualifies는 구 시행령(제15970호 전) 체계에서 법인 자신의 출자(byBase)만으로는 investee를 인정하지 않고(NewControl 필요), 상대방 기준 관계(주주)는 Bidirectional(2012년 이후)에서만 쓴다. 그래서 Related를 끌어낼 수 없다. (2) 유형: 무이자 대여의 시가 이자율(당좌대월이자율 등)을 말하는 구절이 없어 Below도 끌어낼 수 없다. '정상 이율에 미달'은 국제조세조정법 제4조의 정상가격에 관한 판단이라 Below의 전제로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "구 법인세법(1998. 12. 28. 법률 제5581호로 전문 개정되기 전의 것) 제20조" -/
  f1 : w.lawBefore = some 5581
  /-- [m5] 원문: "구 법인세법시행령(1998. 12. 31. 대통령령 제15970호로 전문 개정되기 전의 것) 제46조 제2항 제7호" -/
  f2 : w.decreeBefore = some 15970
  /-- [s15] 원문: "위 미화 70만 달러가 장기차입금 계정으로 전환되면서 원고가 현지법인에 대하여 대여금채권을 보유하게 되었다" -/
  f3 : w.form = .lending
  /-- [s15] 원문: "원고가 위 대여금채권에 대하여 이자를 수취하지 않은 것" -/
  f4 : w.price = 0
  /-- [s15] 원문: "현지법인은 원고가 100% 출자한 회사이므로" -/
  f5 : Tie.investee none 1000 false ∈ w.tiesFromTaxpayer
  /-- [s15] 원문: "1인 주주인 원고" -/
  f6 : ∃ h : Holding, h.permille = some 1000 ∧ Tie.shareholder h ∈ w.tiesFromCounterparty

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "건전한 사회통념이나 상관행에 비추어 경제적 합리성을 결여한 이상성(異常性)을 띤 행위" -/
  a1 : ¬ w.rational

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5581
    decreeBefore := some 15970
    form := .lending
    price := 0
    tiesFromTaxpayer := [.investee none 1000 false]
    tiesFromCounterparty := [.shareholder { permille := some 1000 }] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, by simp [model, World.base], ⟨{ permille := some 1000 }, rfl, by simp [model, World.base]⟩⟩, ?_⟩
  refine ⟨?_⟩
  simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C2003Du9893
