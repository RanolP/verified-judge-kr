import VerifiedJudgeKr.CIT.AssetCost.Rules

/-!
# 대법원 2000-02-11 선고 98두16774 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2000-02-11_98두16774.md` (sha256 `01df570a115ebe20…`).
문장 대장: `docs/cit41/ledger/98두16774.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.AssetCost.Cases.C98Du16774

namespace I1

/-!
## 쟁점 98두16774-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s11] 원문: "판결 결과에 영향을 미친 위법이 있고"

**미증명** (court_undetermined): 감정가액은 배척했지만 정당한 세액은 확정하지 않고 "초과하지 않을 개연성"을 들어 파기환송했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "당시의 시가를 ㎡당 333,000원으로 평가" -/
  f1 : w.officeUnitValue = some 333000
  /-- [s11] 원문: "1995년도 개별공시지가가 ㎡당 400,000원으로 고시" -/
  f2 : w.officialUnitValue = some 400000

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "달리 기록상 시가로 볼 만한 자료가 없으므로" -/
  a1 : w.noReliableMarketValue

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : SupplementaryAllowed w ∧ NotOverSupplementary w := by
  exact ⟨ha.a1, 333000, 400000, hf.f1, hf.f2, by decide⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    officeUnitValue := some 333000
    officialUnitValue := some 400000
    noReliableMarketValue := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.AssetCost.Cases.C98Du16774
