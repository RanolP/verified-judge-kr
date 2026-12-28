import VerifiedJudgeKr.Admin.Procedure.Rules

/-!
# 대법원 2015-11-19 선고 2015두295 (영업시간제한등처분취소[대형마트 영업시간 제한 등 사건])

원문: precedent-kr `일반행정/대법원/대법원_2015-11-19_2015두295.md` (sha256 `ee89fa3cbccfce74…`).
문장 대장: `docs/admproc21/ledger/2015두295.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.Procedure.Cases.C2015Du295

namespace I1

/-!
## 쟁점 2015두295-1 — 검증용(사후 검증)

법원의 결론: 사전통지와 의견제출 기회 부여를 어기지 않았다
[s32] 원문: "임차인들을 상대로 별도의 사전통지 등 절차를 거칠 필요가 없다"

**미증명** (rule_gap): 순환: 임차인들이 처분의 직접 상대방인지가 이 쟁점의 다툼 그 자체이고(원심은 상대방에 속한다고 보았다), 대법원은 유통산업발전법의 해석으로 개설자만이 상대방이라고 결론지었다. 그 결론을 w.person = .thirdParty로 받으면 순환이다. 대규모점포 임차인의 지위를 사실에서 끌어내는 법리가 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "영업제한 시간을 오전 0시부터 오전 8시까지로 정하고" -/
  f1 : w.act = .command
  /-- [s10] 원문: "서울특별시 동대문구 내 대형마트 및 준대규모점포의 영업제한 시간을" -/
  f2 : w.subject = .general
  /-- [s10] 원문: "2012. 11. 14." -/
  f3 : 20121114 ≤ w.dispDate
  /-- [s29] 원문: "임대매장 운영자인 임차인들에게는 그러한 절차를 거치지 않은 사실" -/
  f4 : w.noticed = false
  /-- [s29] 원문: "임대매장 운영자인 임차인들에게는 그러한 절차를 거치지 않은 사실" -/
  f5 : w.opinionChance = false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Adverse w ∧ ¬ NoticeDone w := by
  refine ⟨by simp [Adverse, hf.f1], ?_⟩
  intro h
  simp [NoticeDone, hf.f4] at h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .command
    person := .thirdParty
    dispDate := 20121114 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.Procedure.Cases.C2015Du295
