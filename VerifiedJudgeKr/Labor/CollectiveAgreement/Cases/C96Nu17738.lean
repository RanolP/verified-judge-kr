import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 1997-06-13 선고 96누17738 (부당노동행위구제재심판정취소)

원문: precedent-kr `일반행정/대법원/대법원_1997-06-13_96누17738.md` (sha256 `6656cfa9625af574…`).
문장 대장: `docs/cba32/ledger/96누17738.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C96Nu17738

namespace I1

/-!
## 쟁점 96누17738-1 — 보정용

법원의 결론: 그 조항이 더는 근로관계를 규율하지 않는다
[s11] 원문: "원고는 같은 해 10. 중순경부터는 참가인의 원직 복귀명령에 응하여야 할 것이므로"

**미증명** (other): 순환: s11은 전임규정이 새 협약 체결 때까지 효력을 지속시키기로 약정한 규범적 부분이 아니라고 한다. 연장 약정이 없었다는 사실이 아니라 전임규정이 그 약정의 대상이 아니라는 평가이고, 만료 뒤의 효력은 상고이유로 다툰 점이다(s13). 별도 약정이 없다는 전제(ext = noClause)로 받지 않아 Lapsed가 서지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "위 단체협약은 1994. 7. 5.로서 약정 유효기간의 만료로 종료된 사실" -/
  f1 : w.agreedEnd = some 19940705
  /-- [s10] 원문: "참가인은 1995. 1. 18. 원고에게 정식으로 원직 복귀명령을 하자" -/
  f3 : w.atDate = some 19950118
  /-- [s10] 원문: "위 단체협약상의 노조대표의 전임규정" -/
  f4 : w.clause = some .unionOfficer

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : TermOver w 19950118 ∧ w.clause = some .unionOfficer := by
  exact ⟨Or.inl ⟨_, hf.f1, by decide⟩, hf.f4⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    agreedEnd := some 19940705
    atDate := some 19950118
    clause := some .unionOfficer }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.CollectiveAgreement.Cases.C96Nu17738
