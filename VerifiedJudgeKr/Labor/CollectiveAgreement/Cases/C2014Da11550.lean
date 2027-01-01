import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 2016-02-18 선고 2014다11550 (교섭대표노동조합지위확인)

원문: precedent-kr `민사/대법원/대법원_2016-02-18_2014다11550.md` (sha256 `544d676bc8787139…`).
문장 대장: `docs/cba32/ledger/2014다11550.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C2014Da11550

namespace I1

/-!
## 쟁점 2014다11550-1 — 보정용

법원의 결론: 개별교섭 동의가 유효하다
[s11] 원문: "2012. 3. 23.에 있은 피고의 소외 노조에 대한 개별교섭 동의는 유효하다고 보아야 할 것이다"

이 판결이 스스로 세운 법리로 증명함: base_day_notice
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "원고와 소외 노조를 교섭요구 노동조합으로 공고한 사실" -/
  f1 : ∃ n, w.unions = some n ∧ 2 ≤ n
  /-- [s10] 원문: "공고기간을 2012. 3. 5.부터 2012. 3. 12.까지로 하여" -/
  f2 : w.noticeEndOn = some 20120312
  /-- [s10] 원문: "그 공고기간 중에 피고에게 시행령 제14조의5 제2항에 따른 이의를 신청하지 아니한 사실" -/
  f3 : w.objected = some false
  /-- [s10] 원문: "피고는 2012. 3. 23. 소외 노조의 개별교섭 요구에 동의한 사실" -/
  f4 : w.consentOn = some 20120323

theorem holding (w : World) (hf : Findings w) : IndividualTalks w := by
  exact ⟨hf.f1, 20120312, 20120323, Or.inr ⟨hf.f3, hf.f2⟩, hf.f4, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    unions := some 2
    noticeEndOn := some 20120312
    objected := some false
    consentOn := some 20120323 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.CollectiveAgreement.Cases.C2014Da11550
