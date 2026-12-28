import VerifiedJudgeKr.Admin.AppealPeriod.Rules

/-!
# 대법원 2002-08-27 선고 2002두3850 (과징금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2002-08-27_2002두3850.md` (sha256 `fb48283da0cca89b…`).
문장 대장: `docs/admappeal27/ledger/2002두3850.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.AppealPeriod.Cases.C2002Du3850

namespace I1

/-!
## 쟁점 2002두3850-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s13] 원문: "원고가 현실적으로 이 사건 처분이 있음을 안 날이 언제인지를 심리·확정한 다음 이 사건 심판청구가 적법한 기간 내에 제기되었는지 여부를 판단하였어야 할 것이다"

**미증명** (court_undetermined): 법원은 경비원이 받은 날을 안 날로 볼 수 없다고 했을 뿐, 원고가 실제로 안 날과 청구기간을 지켰는지는 원심이 다시 심리하도록 파기환송했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "같은 해 9. 18. 위 ○○아파트의 경비원인 소외인이 이를 수령한 후" -/
  f1 : w.known = some (.received 20000918 .guard)
  /-- [s8] 원문: "이 사건 부과처분에 관한 납부고지서를 원고의 주소지인" -/
  f2 : w.thirdParty = some false
  /-- [s8] 원문: "2000. 12. 20. 제기된 원고의 심판청구" -/
  f3 : w.filed = some 20001220

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ Started w 20000918 ∧ w.filed = some 20001220 := by
  exact ⟨by simp [Started, ReceiptKnown, hf.f1, hf.f2], hf.f3⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    known := some (.received 20000918 .guard)
    thirdParty := some false
    filed := some 20001220 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.AppealPeriod.Cases.C2002Du3850
