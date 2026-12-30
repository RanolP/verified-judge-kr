import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 2025-09-26 선고 2022두37493 (개발부담금부과처분취소청구[개발부담금의 부과종료시점 및 종료시점지가가 문제된 사건])

원문: precedent-kr `일반행정/대법원/대법원_2025-09-26_2022두37493.md` (sha256 `846b87fb84b5f75e…`).
문장 대장: `docs/devcharge5/ledger/2022두37493.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C2022Du37493

namespace I1

/-!
## 쟁점 2022두37493-1 — 검증용(사후 검증)

법원의 결론: 그 쟁점의 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s32] 원문: "필요한 정도의 기반시설공사까지 완료되었는지에 관하여 심리하지 아니한 채"

**미증명** (court_undetermined): 관광시설용지의 종료시점은 잔대금지급일 뒤 사실상 개발이 완료된 날이라고 했지만, 원심이 본 2014. 3. 16.은 부지조성공사만 끝난 날이라 배척하고 기반시설공사까지 끝난 때를 심리하라고 파기했다. 그 때가 처분이 삼은 준공검사일보다 앞서는지는 정하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "위 준공검사일을 부과종료시점으로 보아" -/
  f1 : w.assumedEnd = some .approval
  /-- [s22] 원문: "이 사건 사업과 같이 토지만을 개발하는 도시개발사업" -/
  f2 : w.works = some .landOnly
  /-- [s13] 원문: "소외 회사에 이 사건 관광시설용지 및 위 주차장용지를 매도하는 내용의 용지매매계약을 체결하였다" -/
  f3 : w.buyer = some .outsiders
  /-- [s22] 원문: "원고가 이 사건 사업의 준공검사일 이전에 소외 회사에 처분한 이 사건 관광시설용지" -/
  f4 : w.saleEarlier = some true
  /-- [s17] 원문: "2011. 12. 30. 그 착공신고를 마쳤다" -/
  f5 : w.startEarlier = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    assumedEnd := some .approval
    works := some .landOnly
    buyer := some .outsiders
    saleEarlier := some true
    startEarlier := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C2022Du37493
