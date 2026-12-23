import VerifiedJudgeKr.LocalTax.Luxury.Rules

/-!
# 대법원 1984-03-27 선고 83누568 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1984-03-27_83누568.md` (sha256 `72147042479aa1e4…`).
문장 대장: `docs/lux13/ledger/83누568.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Luxury.Cases.C83Nu568

namespace I1

/-!
## 쟁점 83누568-1 — hold-out(사후 검증)

법원의 결론: 중과한다(중과 처분이 적법하다)
[s14] 원문: "판시 원고의 주거용 건물을 고급주택에 해당한다고 본 원심판단은 정당하고"

**미증명** (no_facts): 조문 버전을 고를 수 없다. 판결문에 '개정되기 전의 것' 표기가 없고 취득일(신축일)을 적은 구절도 없다(선고일은 쓰지 않는다). 그래서 HouseVer를 보일 수 없어 LuxuryHouse도 HouseAreaMet도 증명되지 않는다. 세목(취득세)과 처분 근거를 사실로 적은 구절도 없다. 주거용 건물이고 연면적이 100평, 과세시가표준액이 1,500만원(판결문 s10이 적은 기준)을 넘는다는 것만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "과세시가표준액 21,908,718원이 되는 주거용 건물은" -/
  f1 : w.dwelling = true
  /-- [s10] 원문: "원고가 신축한 연면적 104.03평(1층 30.22평, 2층 29.8평, 지하층 44.01평)" -/
  f2 : w.floorArea = some (.pyeong 10403)
  /-- [s10] 원문: "과세시가표준액 21,908,718원이 되는 주거용 건물은" -/
  f3 : w.bldgValue = some 21908718
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.decreeBefore = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.dwelling = true ∧ FloorOver w (pyeongT 100) ∧ ValueOver w.bldgValue (some 15000000) := by
  refine ⟨hf.f1, Or.inl ⟨.pyeong 10403, hf.f2, by decide⟩, ?_⟩
  simp [ValueOver, hf.f3]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dwelling := true
    floorArea := some (.pyeong 10403)
    bldgValue := some 21908718 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Luxury.Cases.C83Nu568
