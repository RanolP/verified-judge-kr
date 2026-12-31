import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 2022-04-19 선고 2022그501 (주주총회소집허가)

원문: precedent-kr `민사/대법원/대법원_2022-04-19_2022그501.md` (sha256 `cd5048135d71b230…`).
문장 대장: `docs/shmeet376/ledger/2022그501.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C2022Geu501

namespace I1

/-!
## 쟁점 2022그501-1 — 검증용(사후 검증)

법원의 결론: 소수주주의 총회 소집을 허가할 수 없다
[s10] 원문: "회의목적사항으로 기재한 내용은 상법 및 특별항고인의 정관에서 정한 주주총회 결의사항에 포함되어 있지 않으므로"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "신청인이 임시주주총회소집허가 신청을 하면서 회의목적사항으로 ‘대표이사 해임 및 후임 대표이사 선임결의 건’을 기재한 사실" -/
  f1 : w.agendaRep = some true
  /-- [s9] 원문: "특별항고인의 정관상 주주총회 결의사항에 ‘대표이사 선임·해임’이 포함되지 않은 사실" -/
  f2 : w.charterGivesRep = some false

theorem holding (w : World) (hf : Findings w) : AgendaBarred w := by
  exact ⟨hf.f1, hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    agendaRep := some true
    charterGivesRep := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ShareholderMeeting.Cases.C2022Geu501
