import VerifiedJudgeKr.NTS.Correction.Rules

/-!
# 대법원 2012-01-26 선고 2009두14439 (원천징수처분취소)

원문: precedent-kr `세무/대법원/대법원_2012-01-26_2009두14439.md` (sha256 `6c428644583dd9f1…`).
문장 대장: `docs/nts22/ledger/2009두14439.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Correction.Cases.C2009Du14439

namespace I1

/-!
## 쟁점 2009두14439-1 — 보정용

법원의 결론: 납세자의 주장을 배척한다
[s11] 원문: "원심의 이러한 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: no_succession
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "대표자에 대한 상여로 소득처분하여" -/
  f1 : w.disposedAsIncome = some true
  /-- [s10] 원문: "원고가 이 사건 소득금액변동통지에 따른 원천징수 근로소득세를 납부하지 아니하자" -/
  f2 : w.noticeTo = some .withholder
  /-- [s10] 원문: "2006. 8. 1. 원고에게 그에 따른 소득금액변동통지" -/
  f3 : w.noticedOn = some 20060801
  /-- [s10] 원문: "2007. 3. 1. 원고에게" -/
  f4 : w.collectionOn = some 20070301
  /-- [s10] 원문: "징수처분의 고유한 하자에 관하여는 아무런 주장도 하지 아니한 채" -/
  f5 : w.ownDefectRaised = some false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "그 다투는 사유는 이 사건 소득금액변동통지의 당연무효 사유에 해당한다고 볼 수 없다" -/
  a1 : ¬ w.noticeVoid

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : NoticeDefectNotInherited w := by
  exact ⟨⟨hf.f1, hf.f2, 20060801, 20070301, hf.f3, hf.f4, by decide⟩, ha.a1, hf.f5⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    disposedAsIncome := some true
    noticeTo := some .withholder
    noticedOn := some 20060801
    collectionOn := some 20070301
    ownDefectRaised := some false }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Correction.Cases.C2009Du14439
