import VerifiedJudgeKr.Admin.MedicalLicense.Rules

/-!
# 대법원 2026-10-27 선고 2026두30919 (의사면허자격정지처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2026-10-27_2026두30919.md` (sha256 `1a5644eb536eeee8…`).
문장 대장: `docs/med66/ledger/2026두30919.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MedicalLicense.Cases.C2026Du30919

namespace I1

/-!
## 쟁점 2026두30919-1 — 검증용(사후 검증)

법원의 결론: 제재·처분의 사유(위반)가 없다
[s24] 원문: "의료인의 품위를 심하게 손상시키는 정도의 행위라고 평가하기는 어렵다"

**미증명** (vocab_gap): 순환: 접종 행위가 품위를 "심하게" 손상시키는지(dignityHarm)가 다툰 점이고 규칙에서는 그 평가로만 받을 수 있다. 밑의 사정(유효기한 경과가 만 하루 미만, 부작용 없음, 바로 알리고 재접종 안내, 1회, 고의 아님)을 옮길 필드와, 비도덕적 진료행위라도 여러 사정을 종합해 심한 손상이어야 한다는 법리가 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "피고는 2024. 12. 10. 원고에 대하여 재차 1개월 15일" -/
  f1 : w.dispDate = some 20241210
  /-- [s9] 원문: "의사인 원고는 2023. 1. 10." -/
  f2 : w.actDate = some 20230110
  /-- [s9] 원문: "의사인 원고는 2023. 1. 10. 생후 6개월의 영아 최○○(이하 ‘환아’라 한다)에게 유효기한이 하루 지난 B형간염 백신 헤파뮨 주사제(이하 ‘이 사건 의약품’이라 한다)를 접종하였다" -/
  f3 : w.actor = some .self
  /-- [s10] 원문: "제66조 제1항 제1호, 의료법 시행령 제32조 제1항 제2호" -/
  f4 : w.ground = some .dignity

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := some 20241210
    actDate := some 20230110
    actor := some .self
    ground := some .dignity }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.MedicalLicense.Cases.C2026Du30919
