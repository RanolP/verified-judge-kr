import VerifiedJudgeKr.Gift.PublicInterest.Rules

/-!
# 대법원 1999-05-14 선고 97누13320 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1999-05-14_97누13320.md` (sha256 `517eb61a1ad764df…`).
문장 대장: `docs/gift48/ledger/97누13320.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.PublicInterest.Cases.C97Nu13320

namespace I1

/-!
## 쟁점 97누13320-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등)
[s14] 원문: "사건을 다시 심리·판단케 하기 위하여"

**미증명** (court_undetermined): 출연재산 평가 산식에 건물 등을 넣은 것이 잘못이 아니라고만 하고, 사용실적이 기준금액에 미달하는지는 환송해 판단하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "○○고등학교를 설립·운영함을 목적으로 하는 학교법인" -/
  f1 : w.recipient = some .school

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    recipient := some .school }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.PublicInterest.Cases.C97Nu13320
