import VerifiedJudgeKr.Admin.AppealPeriod.Rules

/-!
# 서울고등법원 2021-12-10 선고 2021누47136 (의사면허취소처분취소)

원문: precedent-kr `일반행정/하급심/서울고등법원_2021-12-10_2021누47136.md` (sha256 `f98fdd971016f488…`).
문장 대장: `docs/admappeal27/ledger/2021누47136.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.AppealPeriod.Cases.C2021Nu47136

namespace I1

/-!
## 쟁점 2021누47136-1 — hold-out(사후 검증)

법원의 결론: 송달(도달)되어 효력이 있다
[s56] 원문: "공시송달의 방법으로 사전통지 및 의견제출 안내가 적법하게 이루어진 것으로 인정되고"

**미증명** (other): 순환: 다툰 점이 "송달받을 자의 주소등을 통상적인 방법으로 확인할 수 없는 경우"인지, 피고가 병원 소재지를 알았거나 쉽게 알 수 있었는지인데, 공고 송달의 요건 `w.addressUnknown`은 그 점에 대한 법원의 결론(s56, s58)을 그대로 받는 것이 된다. 주민등록상 주소지로 보낸 등기우편이 거듭 송달되지 않은 사실(s52)만으로 이 요건을 끌어내는 규칙은 없다. 공고된 문서는 처분서가 아니라 사전통지·의견제출 안내문인데 World에는 그런 문서를 따로 나타내는 어휘가 없고(여기의 delivery는 그 안내문을 말한다), 인터넷에 공고했다는 사실도 "하기로 하고"까지만 적혀 있다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s52] 원문: "보건복지부 공고 제2020-424호로 이 사건 처분의 사전통지 및 의견제출 안내문을 공시송달 공고하였다" -/
  f1 : w.delivery = some .publicNotice
  /-- [s52] 원문: "2020. 6. 19. 보건복지부 공고 제2020-424호로 이 사건 처분의 사전통지 및 의견제출 안내문을 공시송달 공고하였다" -/
  f2 : w.noticeOn = some 20200619

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    delivery := some .publicNotice
    noticeOn := some 20200619 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.AppealPeriod.Cases.C2021Nu47136
