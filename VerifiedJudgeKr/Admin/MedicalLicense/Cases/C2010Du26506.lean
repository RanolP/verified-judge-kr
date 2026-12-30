import VerifiedJudgeKr.Admin.MedicalLicense.Rules

/-!
# 대법원 2011-08-25 선고 2010두26506 (의사면허자격정지처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2011-08-25_2010두26506.md` (sha256 `cc8c84ae19526578…`).
문장 대장: `docs/med66/ledger/2010두26506.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MedicalLicense.Cases.C2010Du26506

namespace I1

/-!
## 쟁점 2010두26506-1 — 검증용(사후 검증)

법원의 결론: 제재·처분의 사유(위반)가 없다
[s12] 원문: "원심의 판단은 정당한 것으로 수긍할 수 있고"

**미증명** (vocab_gap): 순환: 연구용역 대가가 "직무와 관련하여 부당하게 수수한 금품"인지가 다툰 점이고 규칙에서는 dignityHarm이라는 평가로만 받을 수 있다. 판결문은 밑의 사정을 "그 판시와 같은 사정들"이라고만 하여 옮길 원자 사실도 없고, 시판 후 조사 대가의 부당성을 가르는 법리(공무원의 직무 관련 또는 채택·처방의 대가)도 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "원고가 직무와 관련하여 부당하게 금품을 수수하였음을 전제로 하여 이루어진 피고의 원고에 대한 의사면허자격정지처분" -/
  f1 : w.ground = some .dignity
  /-- [s11] 원문: "연구용역계약을 체결하고 받은 5,000만 원" -/
  f2 : w.actor = some .self

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .dignity
    actor := some .self }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.MedicalLicense.Cases.C2010Du26506
