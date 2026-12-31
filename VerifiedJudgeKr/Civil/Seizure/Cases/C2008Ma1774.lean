import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 2008-12-12 선고 2008마1774 (채권압류및추심명령)

원문: precedent-kr `민사/대법원/대법원_2008-12-12_2008마1774.md` (sha256 `0b73d720cee1b42c…`).
문장 대장: `docs/seiz246/ledger/2008마1774.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C2008Ma1774

namespace I1

/-!
## 쟁점 2008마1774-1 — 보정용

법원의 결론: 채무자의 서면을 압류명령의 취소 신청으로 보아 판단해야 한다
[s20] 원문: "압류명령의 취소 신청으로 보고 채권자와 채무자의 생활형편, 그 밖의 사정을 고려하여 압류명령의 전부 또는 일부의 취소 여부를 판단하였어야 함에도"

이 판결이 스스로 세운 법리로 증명함: petition_substance
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "재항고인이 제3채무자들에 대하여 보유하는 이 사건 예금채권" -/
  f1 : w.kind = some .deposit
  /-- [s16] 원문: "집행법원은 2008. 9. 3. 이를 받아들여 이 사건 채권압류 및 추심명령을 발령한 사실" -/
  f2 : w.ordered = some 20080903
  /-- [s16] 원문: "이 사건 채권압류 및 추심명령을 발령한 사실" -/
  f3 : w.order = some .collect
  /-- [s16] 원문: "‘이의신청서’라는 제목 아래 이 사건 예금채권은 재항고인이 국가유공자로서 지급받은 보훈연금이 입금된 것인데 이를 압류당함으로 인하여 당장 생활비가 없어 생계가 곤란하므로 정상을 참작하여 선처를 바란다는 내용의 신청" -/
  f4 : w.petition = some { title := .objection, exemptOrigin := true, seeksRelease := true }

theorem holding (w : World) (hf : Findings w) : TreatAsModification w := by
  exact ⟨hf.f1, _, hf.f4, rfl, rfl⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .deposit
    ordered := some 20080903
    order := some .collect
    petition := some { title := .objection, exemptOrigin := true, seeksRelease := true } }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C2008Ma1774
