import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 2022-12-16 선고 2022그734 (주주총회소집허가[주주총회 소집청구의 적법성에 대한 사안])

원문: precedent-kr `민사/대법원/대법원_2022-12-16_2022그734.md` (sha256 `eab319eae85c7c3a…`).
문장 대장: `docs/shmeet376/ledger/2022그734.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C2022Geu734

namespace I1

/-!
## 쟁점 2022그734-1 — 검증용(사후 검증)

법원의 결론: 소수주주의 총회 소집청구가 적법하다(허가)
[s9] 원문: "신청인의 상법 제366조 제1항에 따른 임시주주총회의 소집청구는 적법하다고 봄이 타당하므로"

**미증명** (other): 순환: 카카오톡 메시지가 제366조 제1항의 전자문서이고 대표이사가 받은 것이 이사회에 낸 것인지가 다툰 점인데, requestMade가 바로 그 판단을 담고 있다. 메시지의 형식과 받은 사람을 따로 적을 필드가 없다. 또 지분이 "100분의 3 이상"이라는 비율로만 있어 주식 수를 요구하는 MinorityShare도 세울 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "사건본인이 현재까지 임시주주총회 소집절차를 밟지 않은 사실" -/
  f1 : w.notConvened = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    notConvened := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ShareholderMeeting.Cases.C2022Geu734
