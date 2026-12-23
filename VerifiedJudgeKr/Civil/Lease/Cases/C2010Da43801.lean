import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2010-08-19 선고 2010다43801 (건물퇴거)

원문: precedent-kr `민사/대법원/대법원_2010-08-19_2010다43801.md` (sha256 `f99c454a0c3fa1a4…`).
문장 대장: `docs/lease3/ledger/2010다43801.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2010Da43801

namespace I1

/-!
## 쟁점 2010다43801-1 — 보정용

법원의 결론: 임차인이 그 권리를 주장할 수 없다
[s27] 원문: "피고들은 그 임차권이 대항력요건을 갖추고 있다고 하더라도 이를 들어 원고의 이 사건 퇴거청구에 대항할 수 없다고 판단한 것은 정당하고"

**미증명** (rule_gap): 법원은 건물 임차권의 대항력은 건물에 관한 것이어서, 건물 소유자가 토지사용권을 잃은 경우 대지 소유자는 제3조 제1항의 '제3자'가 아니고 임차인이 그 퇴거청구에 대항할 수 없다고 했다. 규칙의 상대방(Rival)에는 임차주택의 양수인·경매 매수인·담보물권자·채권자만 있고 대지 소유자가 없으며, 이 법리를 옮긴 규칙도 없다. 인도일·주민등록일도 판결문에 없다(법원은 대항요건을 갖췄다고 가정해도 같다고만 했다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s27] 원문: "소외인으로부터 이 사건 건물의 각 부분을 임차한 피고들" -/
  f1 : w.leased = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2010Da43801
