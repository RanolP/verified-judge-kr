import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2007-01-25 선고 2005다11626 (가처분이의)

원문: precedent-kr `민사/대법원/대법원_2007-01-25_2005다11626.md` (sha256 `e27e83378559d380…`).
문장 대장: `docs/copyright/ledger/2005다11626.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2005Da11626

namespace I1

/-!
## 쟁점 2005다11626-1 — 보정용

법원의 결론: 침해(유죄·책임 인정 방향)
[s10] 원문: "그에 대한 방조책임을 부담한다고 판단하였음은 정당하고"

**미증명** (no_facts): 다툼은 방조책임이다. 용이하게 한 행위는 부분 증명된다. 인식·예견은 "미필적으로 인식하였거나 적어도 충분히 예견할 수 있었다고 볼 것임에도"라는 평가뿐이고, 방조의 고의·과실은 다툼이 되는 요건이라 전제로 받지 않았다(rules_notes의 사람이 정할 것). 빠진 사실: 운영자가 침해 파일의 유통을 알았거나 알 수 있었던 사정(통지·경고·운영 관여).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "프로그램을 개발하여 무료로 나누어 주고 ○○○ 서버를 운영하면서 ○○○ 이용자들에게 다른 이용자들의 접속정보를 제공함으로써" -/
  f1 : w.providedSharingService

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Facilitates w := by
  exact .sharingService hf.f1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    providedSharingService := True }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Copyright.Ledger.Cases.C2005Da11626
