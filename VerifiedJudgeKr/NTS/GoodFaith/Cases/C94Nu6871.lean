import VerifiedJudgeKr.NTS.GoodFaith.Rules

/-!
# 대법원 1995-03-24 선고 94누6871 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1995-03-24_94누6871.md` (sha256 `d03c2d1be41e316f…`).
문장 대장: `docs/nts15/ledger/94누6871.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.GoodFaith.Cases.C94Nu6871

namespace I1

/-!
## 쟁점 94누6871-1 — hold-out(사후 검증)

법원의 결론: 원칙 위반이 아니다
[s23] 원문: "헌법 제13조 제2항 및 국세기본법 제18조 제2항 소정의 소급과세금지의 원칙에 위배된 무효의 법률을 적용하였다거나"

이 판결이 스스로 세운 법리로 증명함: not_retroactive, transfer_event
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "이 사건 대지를 양도한 이상 그에 따른 특별부가세" -/
  f1 : w.tax = some .landSurtax
  /-- [s23] 원문: "1990. 11.21. 이 사건 대지를 양도한" -/
  f2 : w.eventDate = some 19901121
  /-- [s23] 원문: "1990.1.1.부터 시행한다" -/
  f3 : w.effectiveFrom = some 19900101

theorem holding (w : World) (hf : Findings w) : ¬ RetroBreach w := by
  exact no_retro_of_dates w 19901121 19900101 (by simp [completion, Tax.kind, hf.f1, hf.f2]) hf.f3 (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := some .landSurtax
    eventDate := some 19901121
    effectiveFrom := some 19900101 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.GoodFaith.Cases.C94Nu6871
