import VerifiedJudgeKr.Gift.PublicInterest.Rules

/-!
# 대법원 1987-02-24 선고 85누355 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-02-24_85누355.md` (sha256 `adf5a6e89a7d1b91…`).
문장 대장: `docs/gift48/ledger/85누355.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.PublicInterest.Cases.C85Nu355

namespace I1

/-!
## 쟁점 85누355-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등)
[s23] 원문: "원심이 이점을 심리 확정하지 아니한 채"

**미증명** (court_undetermined): 비의료인 이사들이 법인과 특별한 관계가 있는 자인지를 심리하라고 환송했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "의료법에 의한 의료법인" -/
  f1 : w.recipient = some .medical

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    recipient := some .medical }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.PublicInterest.Cases.C85Nu355
