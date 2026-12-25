import VerifiedJudgeKr.CIT.AssetCost.Rules

/-!
# 대법원 2011-07-28 선고 2008두5650 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2011-07-28_2008두5650.md` (sha256 `16fd55498ebd0a3b…`).
문장 대장: `docs/cit41/ledger/2008두5650.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.AssetCost.Cases.C2008Du5650

namespace I1

/-!
## 쟁점 2008두5650-1 — 보정용

법원의 결론: 과세처분이 위법하다
[s16] 원문: "2000. 7. 26.의 시가를 합산하여 산정하여야 한다고 한 결론에 있어서는 정당하고"

**미증명** (rule_gap): 판결이 가른 것은 교환 취득 주식의 평가기준일이 처분권 취득일(7. 26.)인가 감액 합의일(7. 25.)인가다. 두 날짜가 다르다는 명제는 날짜만으로 성립해 다툼을 가르지 않고, 처분이 쓴 측정치·기준일은 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "발행주식 중 약 47.85%인 74,993,052주를 케이티에 일괄 양도하기로" -/
  f1 : w.method = .exchange
  /-- [s13] 원문: "2000. 7. 26. 이 사건 주식의 주권을 케이티에 교부하고 케이티로부터 위 현금과 에스케이텔레콤 주식의 주권을 교부받은" -/
  f2 : w.controlDate = some 20000726
  /-- [s13] 원문: "2000. 7. 25. 케이티의 한솔엠닷컴에 대한 자산실사결과를 반영하여 양도대가를 일부 감액하면서" -/
  f3 : w.agreementDate = some 20000725

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : basis w = some .marketValue := by
  simp [basis, hf.f1]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    method := .exchange
    controlDate := some 20000726
    agreementDate := some 20000725 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.AssetCost.Cases.C2008Du5650
