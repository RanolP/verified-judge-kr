import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2001-04-24 선고 2000다44799 (배당이의)

원문: precedent-kr `민사/대법원/대법원_2001-04-24_2000다44799.md` (sha256 `ed2f6afe4749c03f…`).
문장 대장: `docs/lease3/ledger/2000다44799.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2000Da44799

namespace I1

/-!
## 쟁점 2000다44799-1 — 보정용

법원의 결론: 임차인이 그 권리를 주장할 수 없다
[s8] 원문: "주택임대차보호법 제3조 제1항 소정의 유효한 공시방법인 주민등록을 마쳤다고 볼 수 없다고 판단하였는바, 거기에 상고이유와 같이 채증법칙을 위반하여 사실을 오인하였거나 심리를 다하지 아니하였거나 임차권의 대항력에 관한 법리를 오해한 위법이 있다고 할 수 없다"

**미증명** (no_facts): 판례내용에 상대방(배당이의의 원고)이 어떤 권리자인지, 그 권리 취득일·경매로 소멸하는 최선순위 권리의 등기일이 언제인지 말하는 구절이 없다. OppDefeated·PriDefeated의 공시 효력 없음 사유는 기준일(refDate 또는 rivalDate)이 있어야 성립한다. 임대차계약일, 인도일, 주민등록일도 구절이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "피고가 임차한 주택의 부지가" -/
  f1 : w.leased = true
  /-- [s8] 원문: "피고가 임차한 주택의 부지가" -/
  f2 : w.premises = .dwelling
  /-- [s8] 원문: "피고가 임차한 주택의 부지가 '서울 종로구 (주소 1 생략) 대 168.6㎡'인 사실" -/
  f3 : w.site = some .seoul

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "일반사회의 통념상 제3자가 피고를 주민등록상 '위 (주소 1 생략)'에 소재한 건물에 주소 또는 거소를 가진 자로 등록되어 있다고 인식할 수 있다고 보기 어렵다는 이유로 피고가 '위 (주소 1 생략)'에 소재한 임차주택에 주택임대차보호법 제3조 제1항 소정의 유효한 공시방법인 주민등록을 마쳤다고 볼 수 없다고 판단하였는바" -/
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

end VJK.Civil.Lease.Cases.C2000Da44799
