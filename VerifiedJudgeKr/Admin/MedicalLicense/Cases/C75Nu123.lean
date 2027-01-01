import VerifiedJudgeKr.Admin.MedicalLicense.Rules

/-!
# 대법원 1975-12-09 선고 75누123 (의사면허취소처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1975-12-09_75누123.md` (sha256 `72a91195760dcf36…`).
문장 대장: `docs/med66/ledger/75누123.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MedicalLicense.Cases.C75Nu123

namespace I1

/-!
## 쟁점 75누123-1 — 보정용

법원의 결론: 제재·처분의 사유(위반)가 있다
[s20] 원문: "하자있는 처분임을 이유로 원고가 취득한 이사건 한지의사면허를 취소하는 처분을 하였음은 적법하다고 하였음은 정당하다"

이 판결이 스스로 세운 법리로 증명함: fraudulent_license
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "사위의 방법으로 허위내용의 이력서, 학력증명서를 피고에게 제출하여 그 응시자격인정의 결정을 잘못하게 한 사실" -/
  f1 : w.examFraud = some true
  /-- [s20] 원문: "하자있는 처분임을 이유로 원고가 취득한 이사건 한지의사면허를 취소하는 처분을 하였음" -/
  f2 : w.revokedForFraud = some true

theorem holding (w : World) (hf : Findings w) : FraudRevocation w := by
  exact ⟨hf.f1, hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    examFraud := some true
    revokedForFraud := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.MedicalLicense.Cases.C75Nu123
