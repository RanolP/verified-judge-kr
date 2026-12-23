import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2008-02-14 선고 2007다33224 (배당이의)

원문: precedent-kr `민사/대법원/대법원_2008-02-14_2007다33224.md` (sha256 `37dd7619b8b7e369…`).
문장 대장: `docs/lease3/ledger/2007다33224.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2007Da33224

namespace I1

/-!
## 쟁점 2007다33224-1 — 보정용

법원의 결론: 임차인이 그 권리를 주장할 수 없다
[s12] 원문: "당해 임대차의 유효한 공시방법이 될 수 없다고 판단하였는바, 앞서 본 법리와 기록에 비추어 살펴보면 원심의 그와 같은 판단은 정당하고"

**미증명** (no_facts): PriDefeated(·OppDefeated)의 공시 효력 없음 사유는 상대방의 권리 취득일(rivalDate)이 있어야 하는데, 판결문에 원고의 근저당권 설정일을 말하는 구절이 없다. 전입신고일·인도일·확정일자도 없다. 주민등록이 유효한 공시방법이 못 된다는 판단(a1)과 임차·상대방 종류만 옮겼다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "피고들이 이 사건 오피스텔의 일부를 각 임차하여 입주하면서" -/
  f1 : w.leased = true
  /-- [s17] 원문: "근저당권자로서의 원고의 이 사건 권리 행사" -/
  f2 : w.rival = .secured

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "피고 1이 전입신고한 "에이스텔 404호"로 표시된 주민등록은 그 후 건축물관리대장 및 등기부상 표시된 실제 호수인 "에이스텔 4층 304호"와 일치하지 아니하여 당해 임대차의 유효한 공시방법이 될 수 없다고 판단하였는바, 앞서 본 법리와 기록에 비추어 살펴보면 원심의 그와 같은 판단은 정당하고" -/
  a1 : ∀ r : Nat, w.rivalDate = some r → ∀ d : Nat, d < r → ¬ w.regPublic d

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    rival := .secured
    regPublic := fun _ => False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2007다33224-2 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s17] 원문: "근저당권자로서의 원고의 이 사건 권리 행사가 신의칙에 반한다고 단정한 원심판결에는 위에서 본 신의칙에 관한 법리에 어긋나게 심리를 다하지 아니한 위법이 있고"

**미증명** (court_undetermined): 대법원은 피고 2의 대항력 결여를 주장하는 원고의 권리 행사가 신의칙에 반하는지에 관하여 심리가 미진하다는 이유로 파기환송했을 뿐, 피고 2가 원고에게 우선변제권을 주장할 수 있는지 결론을 내지 않았다. 신의칙에 의한 제한은 규칙에도 없다. 피고 2의 주민등록이 유효한 공시방법이 못 된다는 것은 원심의 판단으로만 소개되어(s16) 판단 전제로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "피고들이 이 사건 오피스텔의 일부를 각 임차하여 입주하면서" -/
  f1 : w.leased = true
  /-- [s17] 원문: "근저당권자로서의 원고의 이 사건 권리 행사" -/
  f2 : w.rival = .secured

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    rival := .secured }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.Lease.Cases.C2007Da33224
