import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 2022-12-29 선고 2020두49041 (기타부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2022-12-29_2020두49041.md` (sha256 `b22323e1e30a14d4…`).
문장 대장: `docs/devcharge5/ledger/2020두49041.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C2020Du49041

namespace I1

/-!
## 쟁점 2020두49041-1 — 보정용

법원의 결론: 정비구역에 실제 거주하던 가구 수로 센다
[s20] 원문: "사업구역 내에 실제 거주하였던 가구 수를 기준으로 산정해야 함을 충분히 알 수 있다"

**미증명** (no_facts): 순환: 실제 거주 가구 수로 센다는 것은 이 판결이 세운 해석이고, 처분이 기존 가구 수를 어떤 기준으로 셌는지 인정한 구절이 없다. countBasis를 해석 구절(s20)에서 받으면 결론을 되풀이하게 된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s46] 원문: "이 사건 사업을 비롯하여 다수의 대규모 정비사업" -/
  f1 : w.renewalOrUrbanDev = some true
  /-- [s43] 원문: "기존에 비해 총 536세대가 증가되었다" -/
  f2 : w.householdsIncreased = some true
  /-- [s43] 원문: "이 사건 사업으로 공동주택 878세대가 공급됨" -/
  f3 : w.households = some 878

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    renewalOrUrbanDev := some true
    householdsIncreased := some true
    households := some 878 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C2020Du49041
