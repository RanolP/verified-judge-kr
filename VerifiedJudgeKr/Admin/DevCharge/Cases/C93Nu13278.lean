import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 1993-11-23 선고 93누13278 (개발부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1993-11-23_93누13278.md` (sha256 `8fb92e78c043416e…`).
문장 대장: `docs/devcharge5/ledger/93누13278.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C93Nu13278

namespace I1

/-!
## 쟁점 93누13278-1 — 보정용

법원의 결론: 처분의 상대방은 납부 의무자가 아니다
[s9] 원문: "이 사건 개발부담금의 납부의무자는 주택건설사업계획승인을 받은 사업시행자인 위 조합들이고 그 조합원들인 원고들이 될 수 없음이 명백하므로"

이 판결이 스스로 세운 법리로 증명함: member_not_liable
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "조합원사입신청을 한 원고들이 그 구성원이 되어 조직한" -/
  f1 : w.position = some .unionMember
  /-- [s9] 원문: "구 개발이익환수에 관한법률(1993.6.11. 법률 제4563호로 개정된기 전의 것) 제2조 제1, 2호, 제3조 제1항, 제5조, 제6조 제1항" -/
  f2 : w.oldActApplied = some true

theorem holding (w : World) (hf : Findings w) : ¬ Liable w := by
  exact not_liable_member_old w hf.f1 (Or.inl hf.f2)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    position := some .unionMember
    oldActApplied := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C93Nu13278
