import VerifiedJudgeKr.PIT.Farm.Rules

/-!
# 대법원 1990-05-08 선고 90누1168 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-05-08_90누1168.md` (sha256 `e99564bd782cb464…`).
문장 대장: `docs/farm69/ledger/90누1168.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Farm.Cases.C90Nu1168

namespace I1

/-!
## 쟁점 90누1168-1 — hold-out(사후 검증)

법원의 결론: 비과세·감면 요건을 갖추었다
[s10] 원문: "원고의 이 사건 토지의 양도로 인한 소득은 비과세소득이라고 판시한 원심판단은 정당하고"

**미증명** (no_facts): 판결문에는 법리(자기의 책임과 계산하에 다른 사람을 고용하여 경작하는 경우도 자경에 포함)와 원심판단이 정당하다는 결론만 있다. 누가 언제부터 언제까지 경작했는지, 양도일, 양도일 현재 경작 여부, 고용 경작이 원고의 책임과 계산 아래 이루어졌다는 이 사건에 관한 판단 구절이 모두 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법 (1988.12.26. 법률 제4019호로 개정되기 전의 것) 제5조 제6호" -/
  f1 : w.basis = .pit5d
  /-- [m1] 원문: "동법시행령 (1988.12.31. 대통령령 제12564호로 개정되기 전의 것) 제14조 제3항" -/
  f2 : w.decreeBefore = some 12564

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .pit5d
    decreeBefore := some 12564 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Farm.Cases.C90Nu1168
