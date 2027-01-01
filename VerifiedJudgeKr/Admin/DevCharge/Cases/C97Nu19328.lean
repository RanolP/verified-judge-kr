import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 2000-06-23 선고 97누19328 (개발부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2000-06-23_97누19328.md` (sha256 `0cb439fe1a5e7671…`).
문장 대장: `docs/devcharge5/ledger/97누19328.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C97Nu19328

namespace I1

/-!
## 쟁점 97누19328-1 — 검증용(사후 검증)

법원의 결론: 처분(또는 원심)이 삼은 부과 종료 시점이 잘못됐다
[s12] 원문: "위 착공신고일을 개발부담금의 부과대상이 되는 이 사건 대지조성사업의 부과종료시점으로 볼 수는 없다고 할 것이다"

**미증명** (rule_gap): 순환: 다툰 것이 착공신고일에 토지의 개발이 사실상 끝나 있었는지다. 규칙은 그 평가(developedThen)를 원시 술어로 두고 착공 뒤에도 절토·성토를 했다는 사실에서 끌어내지 못한다. 법원의 "사실상 완료되지 아니하였다"를 전제로 받으면 결론을 풀어 쓴 것이 된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "부과종료시점이 착공신고일인 1993. 8. 31.이라고 판단" -/
  f1 : w.assumedEnd = some .buildStart
  /-- [s9] 원문: "1993. 7. 15. 주택건설사업계획승인을 받아 착수한 주택건설사업" -/
  f2 : w.permitDate = some 19930715
  /-- [s9] 원문: "주택건설사업계획승인을 받아 착수한 주택건설사업" -/
  f3 : w.kind = some .housing
  /-- [s12] 원문: "착공신고 이후에도 주택건축공사와 병행하여 상당한 정도의 절토 및 성토작업을 하였고" -/
  f4 : w.landWork = some true
  /-- [s12] 원문: "위 착공신고 이후에도 주택건축공사와 병행하여 상당한 정도의 절토 및 성토작업을 하였고" -/
  f5 : w.gradedBeforeStart = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ w.developedThen → EndWrong w := by
  intro h
  refine ⟨.buildStart, hf.f1, Or.inr ⟨by decide, fun e => ?_⟩⟩
  rcases e.2 with ⟨_, g | g⟩ | g
  · exact h g
  · rw [hf.f5] at g
    cases g
  · exact h g.2.2

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    assumedEnd := some .buildStart
    permitDate := some 19930715
    kind := some .housing
    landWork := some true
    gradedBeforeStart := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C97Nu19328
