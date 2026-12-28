import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 1996-11-25 선고 95마601_602 (채권압류및전부명령)

원문: precedent-kr `민사/대법원/대법원_1996-11-25_95마601_602.md` (sha256 `4b683277562afc27…`).
문장 대장: `docs/seiz246/ledger/95마601_602.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C95Ma601_602

namespace I1

/-!
## 쟁점 95마601_602-1 — 보정용

법원의 결론: 적법한 항고사유가 아니다
[s8] 원문: "이 사건 압류명령 및 전부명령에 대한 적법한 항고이유가 되지 아니한다고 판단한 원심의 조치는 정당하고"

이 판결이 스스로 세운 법리로 증명함: substantive_ground
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "재항고인이 이 사건 집행채권에 대하여 압류명령 및 전부명령을 얻은 신청외 1과 신청외 2에게 이를 변제함으로써 이 사건 집행채권이 소멸되었다는 사유" -/
  f1 : w.ground = some .execClaimGone
  /-- [s8] 원문: "이 사건 압류명령 및 전부명령" -/
  f2 : w.order = some .transfer

theorem holding (w : World) (hf : Findings w) : ImproperGround w := by
  exact Or.inl hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .execClaimGone
    order := some .transfer }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 95마601_602-2 — 보정용

법원의 결론: 압류금지채권이 아니다
[s15] 원문: "가집행선고부 판결에 대한 강제집행정지를 위한 보증공탁금회수청구권도 피전부적격이 인정되므로"

**미증명** (other): 순환: 다툰 점은 보증공탁금회수청구권에 피전부적격이 있는가이다. 어휘에 이 채권의 종류가 따로 없어 나머지 범주인 ordinary로 넣으면 "제한이 없는 채권"이라는 법원의 결론을 전제로 받는 셈이다. 담보공탁금 회수청구권의 전부적격을 말하는 규칙도 없다.
-/

end I2

end VJK.Civil.Seizure.Cases.C95Ma601_602
