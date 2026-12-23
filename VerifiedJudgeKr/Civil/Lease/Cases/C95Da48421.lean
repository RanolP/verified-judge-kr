import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 1996-02-23 선고 95다48421 (건물명도)

원문: precedent-kr `민사/대법원/대법원_1996-02-23_95다48421.md` (sha256 `01c59ba8f22eebe7…`).
문장 대장: `docs/lease3/ledger/95다48421.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C95Da48421

namespace I1

/-!
## 쟁점 95다48421-1 — hold-out(사후 검증)

법원의 결론: 임차인이 그 권리를 주장할 수 없다
[s8] 원문: "피고들은 위 임차한 주택에 관한 임대차의 유효한 공시방법을 갖추었다고 볼 수 없다 할 것이다"

**미증명** (no_facts): 법원의 판단(주민등록에 공시 효력이 없다)과 원고가 양수인이라는 사실은 옮겼으나, 규칙의 OppDefeated(공시 효력 없음)는 기준일(양수인의 소유권 취득일)이 있어야 선다. 판결문에는 원고가 소유권을 이전받은 날을 말하는 구절이 없다. 피고들의 주민등록일·인도일도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "피고 송춘옥이 소외 주식회사 영성건설(이하 소외 회사라고 한다)로부터 임차한 주택은" -/
  f1 : w.leased = true
  /-- [s8] 원문: "임차한 주택은 경기 포천군 관인면 탄동리 605의 16 및 같은 번지의 23 지상의 다세대주택 3동 19세대 중 시동 1층 101호이고" -/
  f2 : w.premises = .dwelling
  /-- [s9] 원문: "원고는 소외 회사에게 위 다세대주택 건물의 부지를 매도하였으나 그 매매대금을 지급받지 못하여 소외 회사가 신축한 위 주택들을 포함한 다세대주택 5세대의 소유권을 대신 이전받았다는 것인바" -/
  f3 : w.rival = .transferee

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "위 주민등록으로써는 일반의 사회통념상 피고들이 위 다세대주택의 시동 1층 101호 또는 시동 2층 201호에 주소를 가진 것으로 제3자가 인식할 수는 없는 것이므로" -/
  a1 : ∀ d : Nat, ¬ w.regPublic d

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.rival = .transferee ∧ ∀ r : Nat, NoNoticeBefore w r := by
  refine ⟨hf.f3, ?_⟩
  intro r d _
  exact ha.a1 d

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    regPublic := fun _ => False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C95Da48421
