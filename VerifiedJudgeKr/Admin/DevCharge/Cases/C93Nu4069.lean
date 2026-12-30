import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 1993-05-14 선고 93누4069 (개발부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1993-05-14_93누4069.md` (sha256 `f1809be2a1c1e2ee…`).
문장 대장: `docs/devcharge5/ledger/93누4069.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C93Nu4069

namespace I1

/-!
## 쟁점 93누4069-1 — 보정용

법원의 결론: 처분(또는 원심)이 삼은 부과 종료 시점이 옳다
[s12] 원문: "이 사건 개발부담금을 산출, 부과한 피고의 조치를 정당하다고 한 원심의 판단은 옳고"

이 판결이 스스로 세운 법리로 증명함: sale_before_approval
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "이 사건 준공인가일을 개발사업 완료시점으로 보고" -/
  f1 : w.assumedEnd = some .approval
  /-- [s12] 원문: "이 사건 개발사업의 준공인가 당시 아직 분양되지 아니한 상가" -/
  f2 : w.saleEarlier = some false

theorem holding (w : World) (hf : Findings w) : ¬ EndsEarlyBy w .sale := by
  exact not_early_sale w hf.f2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    assumedEnd := some .approval
    saleEarlier := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C93Nu4069
