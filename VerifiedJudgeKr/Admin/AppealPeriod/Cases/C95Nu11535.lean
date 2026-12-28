import VerifiedJudgeKr.Admin.AppealPeriod.Rules

/-!
# 대법원 1995-11-24 선고 95누11535 (택지초과소유부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1995-11-24_95누11535.md` (sha256 `6700582729bcdf63…`).
문장 대장: `docs/admappeal27/ledger/95누11535.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.AppealPeriod.Cases.C95Nu11535

namespace I1

/-!
## 쟁점 95누11535-1 — 보정용

법원의 결론: 심판청구가 청구기간 안에 있었다(또는 기간이 지나지 않았다)
[s9] 원문: "이 사건 행정심판청구는 60일의 심판청구기간이 경과하기 이전에 제기된 것임이 역수상 분명하다"

이 판결이 스스로 세운 법리로 증명함: guard_receipt, known_means_actual
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "한편 원고는 위 납부고지서를 전달받은 후 같은 해 11. 6. 중앙토지수용위원회에 행정심판을 제기한 사실" -/
  f1 : w.filed = some 19931106
  /-- [s9] 원문: "위 소외인은 1993. 9. 6. 원고의 집에 아무도 없음을 확인한 후 위 납부고지서를 수령하였다가 같은 해 9. 10. 아들 집에 갔다가 돌아온 원고에게 이를 전달하였다" -/
  f2 : w.known = some (.received 19930910 .self)
  /-- [s7] 원문: "피고는 같은 해 9. 4. 이 사건 부과처분에 관한 납부고지서를 등기우편으로 원고의 주소지인" -/
  f3 : w.thirdParty = some false
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.special = none
  /-- [s9] 원문: "위 소외인은 1993. 9. 6. 원고의 집에 아무도 없음을 확인한 후 위 납부고지서를 수령하였다가" -/
  f5 : w.receivedBy = some .guard
  /-- [s9] 원문: "위 소외인은 1993. 9. 6. 원고의 집에 아무도 없음을 확인한 후 위 납부고지서를 수령하였다가" -/
  f6 : w.receivedOn = some 19930906

theorem holding (w : World) (hf : Findings w) : TimelyKnown w := by
  have _ := hf.f5
  have _ := hf.f6
  refine ⟨19931106, Or.inl hf.f1, Or.inr (Or.inr (Or.inr <| Or.inr ⟨Or.inl hf.f3, Or.inr
    ⟨19930910, 60, ?_, baseDays_60 w hf.f4 (by decide) (by decide), within_of w (by decide)⟩⟩))⟩
  simp [NotBefore, hf.f2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    filed := some 19931106
    known := some (.received 19930910 .self)
    thirdParty := some false
    special := none
    receivedBy := some .guard
    receivedOn := some 19930906 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.AppealPeriod.Cases.C95Nu11535
