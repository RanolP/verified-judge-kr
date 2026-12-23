import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2000-04-07 선고 99다66212 (배당이의소)

원문: precedent-kr `민사/대법원/대법원_2000-04-07_99다66212.md` (sha256 `1d7fbd2705f61b1a…`).
문장 대장: `docs/lease3/ledger/99다66212.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C99Da66212

namespace I1

/-!
## 쟁점 99다66212-1 — 보정용

법원의 결론: 임차인이 그 권리를 주장할 수 없다
[s10] 원문: "위 주민등록을 위 임대차의 공시방법으로서 유효한 것이라고 볼 수 없고"

**미증명** (no_facts): PriDefeated w(또는 OppDefeated w)의 '공시 효력 없음' 사유는 상대방의 권리 취득일 r이 있어야 한다(∃ r, rivalDate = some r ∧ NoNoticeBefore w r). 판결문에는 피고가 어떤 권리자인지, 그 권리를 언제 취득했는지 말하는 인정사실 구절이 없다(s13은 원심 판단의 소개이고 날짜가 없다). 확정일자, 경매 관련 날짜도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "원고는 1995. 12. 11. 용인시 (주소 생략) 지상에 신축중인 지상 4층의 연립주택 중 4층 402호를 임차하여" -/
  f1 : w.leased = true
  /-- [s10] 원문: "지상 4층의 연립주택 중 4층 402호를 임차하여" -/
  f2 : w.premises = .dwelling
  /-- [s10] 원문: "원고의 1995. 12. 11. 자 전입신고" -/
  f3 : w.registered = some 19951211

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "같은 해 7월 5일 위 주택의 주소를 '용인시 (주소 생략)(6/4) 연립주택 402호'로 정정신고하였다는 것인바, 그렇다면 원고의 1995. 12. 11. 자 전입신고에 따른 위와 같은 주민등록으로는 일반 사회통념상 임차권자인 원고가 세대별로 구분되어 있는 위 연립주택의 4층 402호에 주소를 가진 자로 등록되었다고 제3자가 인식할 수는 없을 것이므로, 위 주민등록을 위 임대차의 공시방법으로서 유효한 것이라고 볼 수 없고" -/
  a1 : ∀ d : Nat, d < 19960705 → ¬ w.regPublic d

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    registered := some 19951211
    regPublic := fun d => 19960705 ≤ d }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C99Da66212
