import VerifiedJudgeKr.CIT.Disposition.Rules

/-!
# 대법원 1998-07-10 선고 96누14227 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1998-07-10_96누14227.md` (sha256 `403a3cb70d8922d9…`).
문장 대장: `docs/cit67/ledger/96누14227.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Disposition.Cases.C96Nu14227

namespace I1

/-!
## 쟁점 96누14227-1 — hold-out(사후 검증)

법원의 결론: 처분(과세)을 위법하다고 보았다
[s17] 원문: "위 위헌결정으로 인하여 결과적으로 이를 소득세 과세표준에 포함시킬 수 없게 되었다 할 것이다"

이 판결이 스스로 세운 법리로 증명함: unconstitutional
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "소득처분을 하여 인정된 의제소득임을 알 수 있으므로" -/
  f1 : w.deemedByDisposition = some true
  /-- [m1] 원문: "구 법인세법(1994. 12. 22. 법률 제4804호로 개정되기 전의 것) 제32조 제5항" -/
  f2 : w.lawBefore = some 4804

theorem holding (w : World) (hf : Findings w) : Voided w := by
  exact ⟨hf.f1, 4804, hf.f2, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    deemedByDisposition := some true
    lawBefore := some 4804 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Disposition.Cases.C96Nu14227
