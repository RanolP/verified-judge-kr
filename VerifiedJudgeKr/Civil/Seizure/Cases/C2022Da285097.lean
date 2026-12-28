import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 2024-01-04 선고 2022다285097 (퇴직연금)

원문: precedent-kr `민사/대법원/대법원_2024-01-04_2022다285097.md` (sha256 `430c46470790eb2d…`).
문장 대장: `docs/seiz246/ledger/2022다285097.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C2022Da285097

namespace I1

/-!
## 쟁점 2022다285097-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았거나 이 영역의 결론이 아니다
[s22] 원문: "상속재산파산절차에서의 파산재단에 속하지 않는 것으로 보아야 한다"

**미증명** (rule_gap): 영역 밖: 다툰 것은 압류금지채권인 퇴직연금채권이 상속재산파산절차의 파산재단에 드는지이고, 규칙은 파산재단의 범위를 다루지 않는다. 퇴직연금수급권 전액의 압류가 금지된다는 점은 이 판결에서 다툰 결론이 아니라 전제다(s15, s22).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "망인이 가입한 확정급여형 퇴직연금" -/
  f1 : w.kind = some .retirementPension

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.banInForce = some true → ExemptScope w .whole := by
  intro h
  exact .special hf.f1 (by simp) h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .retirementPension }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C2022Da285097
