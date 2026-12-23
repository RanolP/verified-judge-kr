import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2013-12-12 선고 2013다210220 (손해배상(국))

원문: precedent-kr `민사/대법원/대법원_2013-12-12_2013다210220.md` (sha256 `db6085291f951bf3…`).
문장 대장: `docs/tort766/ledger/2013다210220.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2013Da210220

namespace I1

/-!
## 쟁점 2013다210220-1 — 보정용

법원의 결론: 시효가 완성되어 청구권이 소멸했다
[s10] 원문: "피고가 한 소멸시효 완성 항변이 신의성실 원칙에 반하는 권리남용에 해당된다고 볼 수는 없고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "정리위원회가 2009. 1. 5. 망인에 대하여 진실규명결정을 하였는데" -/
  f1 : w.truthFindingDate = some 20090105
  /-- [s9] 원문: "정리위원회가 2009. 1. 5. 망인에 대하여 진실규명결정을 하였는데" -/
  f2 : w.debtor = .state
  /-- [s9] 원문: "원고들이 2012. 1. 16. 피고를 상대로 이 사건 소를 제기함으로써 자신들의 권리를 행사한 사실" -/
  f3 : w.claimDate = some 20120116

theorem holding (w : World) (hf : Findings w) : LateAfterRelief w := by
  exact ⟨20090105, 20120116, relief_of_truth_finding w _ hf.f2 hf.f1, hf.f3, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    debtor := .state
    truthFindingDate := some 20090105
    claimDate := some 20120116 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C2013Da210220
