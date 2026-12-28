import VerifiedJudgeKr.Admin.MedicalLicense.Rules

/-!
# 서울행정법원 2010-04-30 선고 2009구합9260 (의사면허 자격정지 처분 취소)

원문: precedent-kr `일반행정/하급심/서울행정법원_2010-04-30_2009구합9260.md` (sha256 `a14253d2628f8da7…`).
문장 대장: `docs/med66/ledger/2009구합9260.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MedicalLicense.Cases.C2009GuHap9260

namespace I1

/-!
## 쟁점 2009구합9260-1 — 검증용(사후 검증)

법원의 결론: 제재·처분의 사유(위반)가 없다
[s117] 원문: "원고가 직무와 관련하여 부당한 금품을 수수하였음을 전제로 한 이 사건 처분은 위법하므로"

**미증명** (vocab_gap): 순환: 시판후 조사(PMS) 계약의 연구용역비가 직무와 관련하여 부당하게 받은 금품(시행령의 품위 손상 행위)인지가 다투어졌다. 법원은 연구 목적의 특정, 조사표의 구성·회수·검증, 공정한 기관 선정, 같은 계약을 한 다른 의사의 무죄판결 등을 종합해 부당한 금품이라고 단정하기 어렵다고 했는데, World에는 금품의 대가성·부당성을 나타낼 사실 필드가 없고 dignityHarm(평가)의 부정을 받으면 결론을 그대로 받는 것이 된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "이유로, 2009. 3. 3." -/
  f1 : w.dispDate = some 20090303
  /-- [s20] 원문: "제53조 제1항 제1호" -/
  f2 : w.ground = some .dignity

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := some 20090303
    ground := some .dignity }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.MedicalLicense.Cases.C2009GuHap9260
