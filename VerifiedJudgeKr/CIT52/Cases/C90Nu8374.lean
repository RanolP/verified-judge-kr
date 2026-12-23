import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 1991-05-28 선고 90누8374 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1991-05-28_90누8374.md` (sha256 `9f0706a41178cafe…`).
문장 대장: `docs/cit52/ledger/90누8374.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C90Nu8374

namespace I1

/-!
## 쟁점 90누8374-1 — hold-out(사후 검증)

법원의 결론: 부당행위계산으로 부인한다
[s22] 원문: "이는 법인의 소득에 대한 조세의 부담을 부당히 감소시킨 때에 해당한다"

**미증명** (no_facts): 출연을 약정한 주주들이 소액주주가 아니라는 것을 끌어낼 사실(지분율, 원고가 상장법인인지)이 없어 특수관계를 증명할 수 없다. 지체된 약정금에 적용할 시가 이자율(당좌대월이자율 등)과 그 채권을 원고가 계속 보유했다는 구절도 없어 유형(제9호, 회수 지연)도 끌어낼 수 없다. 경제적 합리성 결여는 법리 문장(s13)과 결론 문장에만 있고, 이 사건 거래에 대한 별도의 판단 구절이 없어 assessments에 넣지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s22] 원문: "원고가 그 이행을 방치하면서 그 지체에 따른 배상금도 징수하지 아니하였다면" -/
  f3 : w.form = .nonCollection
  /-- [s18] 원문: "원고의 주주 및 전임이사인 소외" -/
  f4 : ∃ h, Tie.shareholder h ∈ w.tiesFromTaxpayer
  /-- [s22] 원문: "그 지체에 따른 배상금도 징수하지 아니하였다면" -/
  f5 : w.price = 0

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    form := .nonCollection
    price := 0
    tiesFromTaxpayer := [.shareholder {}] }

theorem consistent : Findings model := by
  refine ⟨rfl, rfl, rfl, ⟨{}, ?_⟩, rfl⟩
  simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C90Nu8374
