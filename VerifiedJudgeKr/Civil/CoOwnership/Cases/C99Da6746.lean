import VerifiedJudgeKr.Civil.CoOwnership.Rules

/-!
# 대법원 1999-06-11 선고 99다6746 (공유물분할)

원문: precedent-kr `민사/대법원/대법원_1999-06-11_99다6746.md` (sha256 `89191081cf03178d…`).
문장 대장: `docs/coown265/ledger/99다6746.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CoOwnership.Cases.C99Da6746

namespace I1

/-!
## 쟁점 99다6746-1 — 검증용(사후 검증)

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정되지 않는다
[s13] 원문: "원고 소유로 분할되는 부분의 경제적 가치가 그 지분비율을 초과하도록 한 것이나"

**미증명** (other): 순환: 나눈 결과의 가치가 지분비율과 맞는지가 다툰 바로 그 점이고, w.valueMatchesShare = some false는 그 결론을 값 필드로 옮기는 것이다. 법원이 인정한 개별 사실(북쪽 면만 도로에 접함, 원고 부분을 도로변으로 치우치게 나눔, 면적은 지분비율과 같음)에서 가치의 불일치를 끌어내는 어휘와 규칙은 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고와 피고들이 이 사건 토지인 오산시 (주소 생략) 대 218.3㎡를 86.5 : 131.8의 지분비율로 공유하고 있는 사실" -/
  f1 : w.claimantCoOwner = some true
  /-- [s8] 원문: "86.5 : 131.8의 지분비율로 공유하고 있는 사실" -/
  f2 : w.claimantShare = some (.frac 865 2183)
  /-- [s8] 원문: "원고와 피고들 사이에 이 사건 토지의 분할방법에 관하여 협의가 성립되지 아니한 사실" -/
  f3 : w.agreementReached = some false
  /-- [s13] 원문: "이 사건 토지의 현물분할을 명하고 만 것" -/
  f4 : w.method = some .inKind

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimantCoOwner := some true
    claimantShare := some (.frac 865 2183)
    agreementReached := some false
    method := some .inKind }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 99다6746-2 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s13] 원문: "이 사건 토지의 도시계획법상의 용도지역 지정 여부와 그 내용을 심리하지 않은 채 그대로 이 사건 토지의 현물분할을 명하고 만 것은"

**미증명** (court_undetermined): 상업지역으로 지정된 것이 사실이면 대금분할을 해야 한다고 조건부로 말하고, 지정 여부를 심리하라며 파기환송했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고와 피고들이 이 사건 토지인 오산시 (주소 생략) 대 218.3㎡를 86.5 : 131.8의 지분비율로 공유하고 있는 사실" -/
  f1 : w.claimantCoOwner = some true
  /-- [s8] 원문: "86.5 : 131.8의 지분비율로 공유하고 있는 사실" -/
  f2 : w.claimantShare = some (.frac 865 2183)
  /-- [s8] 원문: "원고와 피고들 사이에 이 사건 토지의 분할방법에 관하여 협의가 성립되지 아니한 사실" -/
  f3 : w.agreementReached = some false
  /-- [s13] 원문: "이 사건 토지의 현물분할을 명하고 만 것" -/
  f4 : w.method = some .inKind

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimantCoOwner := some true
    claimantShare := some (.frac 865 2183)
    agreementReached := some false
    method := some .inKind }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.CoOwnership.Cases.C99Da6746
