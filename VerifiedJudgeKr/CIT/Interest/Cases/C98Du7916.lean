import VerifiedJudgeKr.CIT.Interest.Rules

/-!
# 대법원 2000-11-24 선고 98두7916 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2000-11-24_98두7916.md` (sha256 `7ea2f9ee584a4af9…`).
문장 대장: `docs/cit28/ledger/98두7916.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Interest.Cases.C98Du7916

namespace I1

/-!
## 쟁점 98두7916-1 — 보정용

법원의 결론: 손금불산입 대상 자산(차입금)에 해당한다
[s12] 원문: "원심의 위와 같은 판단은 앞서 본 법리에 따른 것으로서 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "전문휴양업인 민속촌을 운영하기 위하여" -/
  f1 : w.ground = .resort

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "전문휴양업·종합휴양업 등의 사업을 주업으로 하는 법인이라고 할 수 없으므로" -/
  a1 : ¬ w.mainLine

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : RealtyBody w := by
  simp only [RealtyBody, hf.f1]
  exact ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := .resort
    mainLine := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Interest.Cases.C98Du7916
