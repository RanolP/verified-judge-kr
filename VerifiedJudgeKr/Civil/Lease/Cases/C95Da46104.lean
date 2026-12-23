import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 1996-03-12 선고 95다46104 (배당금이의)

원문: precedent-kr `민사/대법원/대법원_1996-03-12_95다46104.md` (sha256 `8026e7c364317631…`).
문장 대장: `docs/lease3/ledger/95다46104.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C95Da46104

namespace I1

/-!
## 쟁점 95다46104-1 — hold-out(사후 검증)

법원의 결론: 임차인이 그 권리를 주장할 수 없다
[s9] 원문: "위 주민등록을 위 임대차의 공시방법으로서 유효한 것이라고 볼 수 없다고 본 원심의 판단은 정당하다 할 것이다"

**미증명** (no_facts): 법원의 판단(주민등록에 공시 효력이 없다)은 옮겼으나, 규칙의 막는 사유(PriDefeated·OppDefeated·SmallDefeated의 NoNoticeBefore)는 상대방의 권리 취득일이나 경매신청 등기일이 있어야 선다. 판결문(배당금이의)에는 원고가 어떤 권리자인지, 그 권리 취득일, 경매신청 등기일, 피고가 주장한 권리가 확정일자 우선변제권인지 소액임차인의 우선변제권인지, 전입신고일·인도일·확정일자·보증금을 말하는 구절이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "다세대주택 총 15세대 중 3층 301호를 임차하여" -/
  f1 : w.leased = true
  /-- [s9] 원문: "다세대주택 총 15세대 중 3층 301호를 임차하여" -/
  f2 : w.premises = .dwelling
  /-- [s9] 원문: "피고는 서울 성동구 (주소 1 생략), (주소 2 생략)의 양 지상에 건축된 지하 1층 지상 4층의 다세대주택" -/
  f3 : w.site = some .seoul

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "위와 같은 주민등록으로는 일반사회통념상 임차권자인 피고가 세대별로 구분등기가 되어 있는 위 다세대주택의 3층 301호에 주소를 가진 자로 등록되었다고 제3자가 인식할 수는 없을 것이므로, 위 주민등록을 위 임대차의 공시방법으로서 유효한 것이라고 볼 수 없다" -/
  a1 : ∀ d : Nat, ¬ w.regPublic d

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ∀ r : Nat, NoNoticeBefore w r := by
  intro r d _
  exact ha.a1 d

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    site := some .seoul
    regPublic := fun _ => False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C95Da46104
