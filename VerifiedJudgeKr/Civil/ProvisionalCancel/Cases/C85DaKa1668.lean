import VerifiedJudgeKr.Civil.ProvisionalCancel.Rules

/-!
# 대법원 1985-11-26 선고 85다카1668 (부동산처분금지가처분결정취소)

원문: precedent-kr `민사/대법원/대법원_1985-11-26_85다카1668.md` (sha256 `8c96de03d9ea4981…`).
문장 대장: `docs/prov288/ledger/85다카1668.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ProvisionalCancel.Cases.C85DaKa1668

namespace I1

/-!
## 쟁점 85다카1668-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 파기환송, 규칙 밖의 이유 등)
[s8] 원문: "단지 위 본안의 소가 이 사건 가처분에 관한 본안의 소인지 분명하지 아니하다는 이유로 이를 배척한 조치는 심리미진의 잘못이 있다"

**미증명** (court_undetermined): 제소기간이 지났어도 사실심 변론종결까지 본안의 소를 제기하면 취소할 수 없다고 하면서, 피신청인이 낸 소가 이 가처분의 본안의 소인지 더 심리하라고 환송했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "신청인들의 이건 가처분취소신청" -/
  f1 : w.remedy = some .cancel
  /-- [s7] 원문: "제소명령 불준수에 따른 가처분취소에 있어서 제소하여야 하는 기간" -/
  f2 : w.ground = some .order
  /-- [s7] 원문: "위 부동산에 대하여 처분금지가처분결정을 하고" -/
  f3 : w.measure = some .injunction
  /-- [s7] 원문: "처분금지가처분결정을 하고" -/
  f4 : w.form = some .decision
  /-- [s7] 원문: "그 제소명령이 같은 달 15 피신청인에게 송달되었으나" -/
  f5 : w.orderServed = some 19850115
  /-- [s7] 원문: "결정송달일로부터 14일 이내에" -/
  f6 : w.orderDays = some 14
  /-- [m1] 원문: "민사소송법 제715조, 제705조" -/
  f7 : w.citedAct = some .procedure

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ValidOrder w := by
  simp [ValidOrder, hf.f6]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    remedy := some .cancel
    ground := some .order
    measure := some .injunction
    form := some .decision
    orderServed := some 19850115
    orderDays := some 14
    citedAct := some .procedure }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ProvisionalCancel.Cases.C85DaKa1668
