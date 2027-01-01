import VerifiedJudgeKr.CIT.Disposition.Rules

/-!
# 대법원 2014-11-27 선고 2012두25248 (소득금액변동통지처분취소)

원문: precedent-kr `세무/대법원/대법원_2014-11-27_2012두25248.md` (sha256 `aec6a12599464955…`).
문장 대장: `docs/cit67/ledger/2012두25248.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Disposition.Cases.C2012Du25248

namespace I1

/-!
## 쟁점 2012두25248-1 — 보정용

법원의 결론: 처분(과세)을 위법하다고 보았다
[s18] 원문: "‘기타 사외유출’로 처분할 대상에 관한 법리를 오해하여"

이 판결이 스스로 세운 법리로 증명함: share_exchange
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "이 사건 교환계약에 의하여 완전모회사가 되는 원고에게 법인세법상 부당행위계산 부인에 따른 소득금액변동통지를 한" -/
  f1 : w.shareExchange = some true

theorem holding (w : World) (hf : Findings w) : ¬ Upheld w := by
  exact fun h => h.2 (by simp [Blocked, PersonalDisposalAllowed, hf.f1])

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    shareExchange := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Disposition.Cases.C2012Du25248
