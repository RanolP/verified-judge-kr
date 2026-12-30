import VerifiedJudgeKr.Civil.DefectPeriod.Rules

/-!
# 대법원 1989-11-14 선고 88다카13547 (손해배상)

원문: precedent-kr `민사/대법원/대법원_1989-11-14_88다카13547.md` (sha256 `aebc0fd80347a2d7…`).
문장 대장: `docs/sale573/ledger/88다카13547.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.DefectPeriod.Cases.C88DaKa13547

namespace I1

/-!
## 쟁점 88다카13547-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s15] 원문: "민법 제573조 소정의 권리행사기간내에 그 권리를 행사하였는지의 여부에 관하여 심리 판단하였어야 함에도 불구하고"

**미증명** (court_undetermined): 대법원은 제572조가 적용된다고 보고, 제573조의 기간 안에 권리를 행사했는지를 심리하지 않은 잘못으로 파기환송했다. 기간을 지켰는지는 정하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "수개의 권리를 일괄하여 매매의 목적으로 정한 경우로서 그중 2동의 건물에 대한 소유권만이 타인에게 속하는 것이었기 때문에" -/
  f1 : w.basis = some .partialRight

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .partialRight }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.DefectPeriod.Cases.C88DaKa13547
