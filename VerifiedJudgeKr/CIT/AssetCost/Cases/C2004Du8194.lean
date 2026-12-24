import VerifiedJudgeKr.CIT.AssetCost.Rules

/-!
# 대법원 2006-06-09 선고 2004두8194 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-06-09_2004두8194.md` (sha256 `7c864a716453b282…`).
문장 대장: `docs/cit41/ledger/2004두8194.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.AssetCost.Cases.C2004Du8194

namespace I1

/-!
## 쟁점 2004두8194-1 — 보정용

법원의 결론: 과세처분이 위법하다
[s8] 원문: "원심의 위와 같은 판단은 정당한 것으로 수긍이 가고"

이 판결이 스스로 세운 법리로 증명함: apportion_by_value
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "이 사건 집합건물을 하나의 거래단위로 일괄취득한 후 이를 2개 사업연도에 걸쳐 여러 차례 분할 양도한" -/
  f1 : w.bulkSplitSale = true
  /-- [s7] 원문: "면적비율 또는 기준시가에 의하여 일률적으로 안분계산한 것" -/
  f2 : w.officeAreaApportion = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s7] 원문: "이 사건 집합건물의 층별 시가 차이" -/
  a1 : w.unitValuesDiffer

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : AllocationDefective w := by
  exact ⟨hf.f1, ha.a1, hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    bulkSplitSale := true
    officeAreaApportion := true
    unitValuesDiffer := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.AssetCost.Cases.C2004Du8194
