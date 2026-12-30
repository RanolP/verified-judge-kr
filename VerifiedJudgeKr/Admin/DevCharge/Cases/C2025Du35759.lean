import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 2026-04-30 선고 2025두35759 (개발부담금부과처분 취소청구)

원문: precedent-kr `일반행정/대법원/대법원_2026-04-30_2025두35759.md` (sha256 `e0445a463e7caa30…`).
문장 대장: `docs/devcharge5/ledger/2025두35759.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C2025Du35759

namespace I1

/-!
## 쟁점 2025두35759-1 — 보정용

법원의 결론: 처분의 상대방이 납부 의무자다
[s23] 원문: "이 사건 규정의 ‘타인이 소유하는 토지를 임차하여 개발사업을 시행한 경우’에는 ‘타인이 소유하는 토지에 지상권을 설정하여 개발사업을 시행한 경우’도 포함된다"

이 판결이 스스로 세운 법리로 증명함: borrow_includes_superficies
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "피고 보조참가인과 원고 소유의 서울 영등포구 (이하 생략) 종교용지 46,465㎡(이하 ‘이 사건 토지’라 한다)에 관한 지상권(이하 ‘이 사건 지상권’이라 한다) 설정계약을 체결하였다" -/
  f1 : w.position = some .superficiesGrantor

theorem holding (w : World) (hf : Findings w) : LiableByPosition w := by
  exact ⟨_, hf.f1, rfl⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    position := some .superficiesGrantor }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C2025Du35759
