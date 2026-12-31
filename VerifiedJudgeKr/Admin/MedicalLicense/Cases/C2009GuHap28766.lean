import VerifiedJudgeKr.Admin.MedicalLicense.Rules

/-!
# 서울행정법원 2009-10-08 선고 2009구합28766 (의사면허자격정지처분취소)

원문: precedent-kr `일반행정/하급심/서울행정법원_2009-10-08_2009구합28766.md` (sha256 `b496a716750f8b94…`).
문장 대장: `docs/med66/ledger/2009구합28766.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MedicalLicense.Cases.C2009GuHap28766

namespace I1

/-!
## 쟁점 2009구합28766-1 — 검증용(사후 검증)

법원의 결론: 제재·처분의 사유(위반)가 없다
[s113] 원문: "보존의무를 위반하였다고 볼 수 없고, 이를 전제로 한 이 사건 처분은 위법하다"

이 판결이 스스로 세운 법리로 증명함: retention_exhaustive
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "피고는 2009. 7. 14. 원고에 대하여" -/
  f1 : w.dispDate = some 20090714
  /-- [s16] 원문: "의료법 제66조 제1항 제8호" -/
  f2 : w.ground = some .other
  /-- [s15] 원문: "초음파사진을 보존하지 아니하였다고 하여" -/
  f3 : w.recordKind = some .ultrasound

theorem holding (w : World) (hf : Findings w) : ¬ RetentionBreach w := by
  rintro ⟨_, k, hk, h⟩
  rw [hf.f3] at hk
  cases hk
  rcases h with h | ⟨h, _⟩
  · exact h
  · exact absurd (h _ hf.f1) (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := some 20090714
    ground := some .other
    recordKind := some .ultrasound }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.MedicalLicense.Cases.C2009GuHap28766
