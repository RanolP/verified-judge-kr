import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 1999-12-24 선고 97누3569 (개발부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1999-12-24_97누3569.md` (sha256 `db302471e2f4d26e…`).
문장 대장: `docs/devcharge5/ledger/97누3569.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C97Nu3569

namespace I1

/-!
## 쟁점 97누3569-1 — 검증용(사후 검증)

법원의 결론: 처분의 상대방은 납부 의무자가 아니다
[s9] 원문: "이 사건 사업의 시행으로 인하여 부과되는 개발부담금의 납부의무자가 될 수 없고"

**미증명** (vocab_gap): 원고는 사업계획승인을 받은 주택조합들의 연합체다. 승인 명의자는 원고가 아니라 그 구성원인 조합들이었다는 사실은 있으나, 이런 연합체의 지위를 나타내는 Position 값이 없다. 원고가 사업시행자나 납부 의무자가 될 수 없다는 구절은 결론 자체라서 전제로 받으면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "1989. 12. 27. 이 사건 6개 조합의 명의로 주택건설사업계획승인이" -/
  f1 : w.permitDate = some 19891227
  /-- [m1] 원문: "구 개발이익환수에관한법률(1993. 6. 11. 법률 제4563호로 개정되기 전의 것) 제5조 제1항 제1호, 제6조 제1항" -/
  f2 : w.oldActApplied = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    permitDate := some 19891227
    oldActApplied := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C97Nu3569
