import VerifiedJudgeKr.CIT.AssetCost.Rules

/-!
# 대법원 2022-08-25 선고 2017두41313 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2022-08-25_2017두41313.md` (sha256 `d06d0c26af57cd77…`).
문장 대장: `docs/cit41/ledger/2017두41313.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.AssetCost.Cases.C2017Du41313

namespace I1

/-!
## 쟁점 2017두41313-1 — 검증용(사후 검증)

법원의 결론: 과세처분(처분이 쓴 취득가액·익금 산정)이 적법하다
[s27] 원문: "원심의 판단에 상고이유 주장과 같이 구 국세기본법 제14조 제3항의 해석 및 적용에 관한 법리를 오해한 잘못이 없다"

**미증명** (rule_gap): 다툼은 국세기본법 제14조 제3항으로 분할·합병을 재구성할 수 있는가다. "조세 회피 외의 합리적 이유가 없다"는 원심 판단 하나를 전제로 받으면 재구성 결론을 받는 것과 같다. 법리가 든 제반 사정(목적·경위·시간 간격·손실 위험)에서 요건을 도출하는 규칙이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "분할 후 용명기업을 원고에 흡수합병시키고" -/
  f1 : w.method = .mergedAsset
  /-- [s20] 원문: "이 사건 부동산의 장부가액을 분할 전 용명기업의 장부가액인 43억 7,125만 9,150원으로 보고" -/
  f2 : w.officeBasis = some .priorBook

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s26] 원문: "법인세 회피의 목적 외 사업상의 필요 등 다른 합리적인 이유가 있다고 보기 어렵고" -/
  a1 : w.avoidancePurposeOnly

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    method := .mergedAsset
    officeBasis := some .priorBook
    avoidancePurposeOnly := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.AssetCost.Cases.C2017Du41313
