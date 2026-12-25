import VerifiedJudgeKr.NTS.Correction.Rules

/-!
# 대법원 2006-04-20 선고 2002두1878 (경정결정신청거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-04-20_2002두1878.md` (sha256 `4146c9ddc9ce1d97…`).
문장 대장: `docs/nts22/ledger/2002두1878.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Correction.Cases.C2002Du1878

namespace I2

/-!
## 쟁점 2002두1878-2 — 보정용

법원의 결론: 납세자의 주장을 받아들인다
[s14] 원문: "소득금액변동통지는 원천징수의무자인 법인의 납세의무에 직접 영향을 미치는 과세관청의 행위로서, 항고소송의 대상이 되는 조세행정처분이라고 봄이 상당하다"

**미증명** (no_facts): 빠진 사실: 원고 법인이 원천징수의무자로서 이 소득금액변동통지를 받았다는 사실. 판결문의 사실·판단 문장은 "원고가 이 사건 소득금액변동통지에 불복하여"(s9)까지만 적는다. 원고가 원천징수의무자라는 것은 파기된 원심의 법리 설명(s12)과 일반 법리(s14)의 문맥에서만 읽힌다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고가 이 사건 소득금액변동통지에 불복하여" -/
  f1 : w.disposedAsIncome = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.noticeTo = some .withholder → NoticeIsDisposition w := by
  exact fun h => ⟨hf.f1, .withholder, h, rfl⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    disposedAsIncome := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.Correction.Cases.C2002Du1878
