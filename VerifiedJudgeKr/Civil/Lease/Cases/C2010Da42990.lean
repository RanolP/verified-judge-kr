import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2012-07-12 선고 2010다42990 (배당이의)

원문: precedent-kr `민사/대법원/대법원_2012-07-12_2010다42990.md` (sha256 `e17c3245f8d38071…`).
문장 대장: `docs/lease3/ledger/2010다42990.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2010Da42990

namespace I1

/-!
## 쟁점 2010다42990-1 — 보정용

법원의 결론: 임차인이 그 권리(대항력·우선변제권·최우선변제권)를 주장할 수 있다
[s11] 원문: "이 사건 제1차 임대차계약에 의한 대항력과 우선변제권이 그대로 유지되고 있다고 할 것이고"

**미증명** (no_facts): PriRequisites에 필요한 구절이 없다. (1) 주택을 인도받은 날: '주택인도일 2003. 3. 31.'은 피고가 낸 배당요구 신청서의 기재 내용으로만 나온다. (2) 상대방(원고)의 종류와 권리 취득일: 원고가 담보물권자인지 일반채권자인지, 언제 권리를 취득했는지 적은 문장이 없다. (3) 목적물이 '이 사건 건물'로만 적혀 주택이라고 말하는 인정사실 구절이 없다. 대법원의 실제 쟁점(갱신 뒤에도 최초 계약의 우선변제권이 유지되는지, 배당요구 종기 뒤 서류 보완)은 규칙 밖이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "피고가 2003. 3. 31. 이 사건 건물을 임차보증금 4,800만 원, 임차기간 2003. 3. 31.부터 2005. 3. 31.까지로 정하여 임차한 다음" -/
  f1 : w.leased = true
  /-- [s10] 원문: "이 사건 건물을 임차보증금 4,800만 원" -/
  f2 : w.deposit = some 48000000
  /-- [s10] 원문: "2003. 4. 1. 주민등록전입신고를 마치고" -/
  f3 : w.registered = some 20030401
  /-- [s10] 원문: "2003. 4. 2. 그 임대차계약서(이하 ‘이 사건 제1차 임대차계약서’라고 한다)에 확정일자를 받고" -/
  f4 : w.fixedDate = some 20030402

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    deposit := some 48000000
    registered := some 20030401
    fixedDate := some 20030402 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2010Da42990
