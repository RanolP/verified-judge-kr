import VerifiedJudgeKr.Admin.Procedure.Rules

/-!
# 대법원 2017-09-21 선고 2017도7321 (개발제한구역의지정및관리에관한특별조치법위반·폐기물관리법위반)

원문: precedent-kr `형사/대법원/대법원_2017-09-21_2017도7321.md` (sha256 `074ba6039b6ea0e8…`).
문장 대장: `docs/admproc21/ledger/2017도7321.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.Procedure.Cases.C2017Do7321

namespace I1

/-!
## 쟁점 2017도7321-1 — 검증용(사후 검증)

법원의 결론: 사전통지와 의견제출 기회 부여를 모두 어겼다
[s18] 원문: "행정절차법 제21조, 제22조에 따른 적법한 사전통지를 하거나 의견제출 기회를 부여하였다고 볼 수 없고 이를 정당화할 사유도 없으므로, 이 사건 시정명령은 절차적 하자가 있어 위법하고"

**미증명** (no_facts): 시정명령을 한 날이 판결문에 없어 법 시행(1998. 1. 1.) 뒤의 처분인지 정할 수 없고, 의견제출에 관하여는 청문도 하지 않았다는 구절이 없다. 그 둘만 채워지면 위법이라는 조건부 명제를 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "고철 적치 행위 등에 대한 원상복구를 명하는 시정명령" -/
  f1 : w.act = .command
  /-- [s16] 원문: "피고인 1에게" -/
  f2 : w.person = .addressee
  /-- [s16] 원문: "시정명령 불이행으로 인한 개발제한구역법 위반의 점에 기재된 바와 같이 피고인 1에게 고철 적치 행위 등에 대한 원상복구를 명하는 시정명령" -/
  f3 : w.subject = .general
  /-- [s16] 원문: "위 피고인에 대하여 사전통지를 하지 아니하였을 뿐 아니라" -/
  f4 : w.noticed = false
  /-- [s16] 원문: "의견제출 기회도 주지 아니하였고" -/
  f5 : w.opinionChance = false
  /-- [s16] 원문: "그러한 절차를 거치지 아니할 예외적인 사정도 없었음" -/
  f6 : w.grounds = []

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : 19980101 ≤ w.dispDate → NoticeUnlawful w ∧ (w.hearingHeld = false → OpinionUnlawful w) := by
  intro hd
  have hc : Covered w := covered_general w (by simp [hf.f1]) hf.f3 hd hf.f6
  have ha : Adverse w := by simp [Adverse, hf.f1]
  have hx : ¬ NoticeExcused w := by rintro ⟨g, hg, _⟩; simp [hf.f6] at hg
  refine ⟨⟨hc, ⟨ha, Or.inl hf.f2, ?_⟩, hx⟩, fun hh => ⟨hc, ⟨ha, Or.inl hf.f2, hf.f5, hh⟩, ?_⟩⟩
  · intro h; simp [NoticeDone, hf.f4] at h
  · rintro (h | ⟨h, _⟩)
    · exact hx h
    · simp [hf.f6] at h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.Procedure.Cases.C2017Do7321
