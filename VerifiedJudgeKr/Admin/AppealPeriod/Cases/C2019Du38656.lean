import VerifiedJudgeKr.Admin.AppealPeriod.Rules

/-!
# 대법원 2019-08-09 선고 2019두38656 (장해등급결정처분취소(취소소송 제소기간의 기산점인 '처분 등이 있음을 안 날'과 '처분 등이 있은 날'의 의미가 문제된 사건))

원문: precedent-kr `일반행정/대법원/대법원_2019-08-09_2019두38656.md` (sha256 `ea181e797ecc85ec…`).
문장 대장: `docs/admappeal27/ledger/2019두38656.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.AppealPeriod.Cases.C2019Du38656

namespace I1

/-!
## 쟁점 2019두38656-1 — hold-out(사후 검증)

법원의 결론: 송달되지 않았거나 문제된 날까지 송달의 효력이 생기지 않았다
[s29] 원문: "피고가 인터넷 홈페이지에 이 사건 처분의 결정 내용을 게시한 것만으로는 행정절차법 제14조에서 정한 바에 따라 송달이 이루어졌다고 볼 수 없고"

**미증명** (rule_gap): 규칙은 처분서를 보내지 않은 사실(notSent)에서만 송달이 없다는 결론을 낸다. 법원의 말은 "송달하였다는 점에 관한 주장·증명(증거)이 없다"여서, 이를 보내지 않은 사실로 옮기면 구절보다 더 말하고 결론을 되풀이한다. 증명책임으로 낸 결론을 옮길 규칙이 없다.
-/

end I1

namespace I2

/-!
## 쟁점 2019두38656-2 — hold-out(사후 검증)

법원의 결론: 심판청구가 청구기간 안에 있었다(또는 기간이 지나지 않았다)
[s31] 원문: "이에 관하여 구 공무원연금법 제80조 제2항에서 정한 심사청구기간이나 행정소송법 제20조 제1항, 제2항에서 정한 취소소송의 제소기간이 진행한다고 볼 수 없다"

**미증명** (rule_gap): 송달되지 않은 처분에는 기간이 진행하지 않는다는 이 판결의 법리는 규칙(NotRunning)에 있으나, 송달되지 않았다는 것은 "주장·증명도 없다"(s30)는 증명책임에 따른 판단뿐이어서 사실로 받지 않았다. 그것을 조건으로 두고 증명한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "원고는 2018. 4. 4. 공무원연금급여 재심위원회에 이 사건 처분에 대한 심사청구를 하였다" -/
  f1 : w.filed = some 20180404
  /-- [s31] 원문: "상대방인 원고" -/
  f2 : w.thirdParty = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.delivery = some .notSent → Timely w := by
  intro h
  exact ⟨20180404, Or.inl hf.f1, Or.inr (Or.inl ⟨h, hf.f2⟩)⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    filed := some 20180404
    thirdParty := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Admin.AppealPeriod.Cases.C2019Du38656
