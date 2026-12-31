import VerifiedJudgeKr.PIT.Withholding.Rules

/-!
# 대법원 1980-12-09 선고 80누192 (원천세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1980-12-09_80누192.md` (sha256 `e53668824eba61ad…`).
문장 대장: `docs/pit127/ledger/80누192.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Withholding.Cases.C80Nu192

namespace I1

/-!
## 쟁점 80누192-1 — hold-out(사후 검증)

법원의 결론: 처분(또는 그 쟁점 부분)은 적법하다
[s15] 원문: "위와 같은 원심의 판단 조처는 정당하다 시인되고"

이 판결이 스스로 세운 법리로 증명함: notice_arises
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "1978.5.27자 정리절차 개시 결정" -/
  f1 : w.reorganizationStart = some 19780527
  /-- [s15] 원문: "소득금액 변동 통지가 위 1978.5.27자 정리절차 개시 결정 후인 1978.8.7 원고 회사에 송달된 사실을 인정하고" -/
  f2 : w.noticeReceived = some 19780807

theorem holding (w : World) (hf : Findings w) : ArisesAfterReorganization w := by
  exact ⟨19780527, 19780807, hf.f1, hf.f2, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reorganizationStart := some 19780527
    noticeReceived := some 19780807 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Withholding.Cases.C80Nu192
