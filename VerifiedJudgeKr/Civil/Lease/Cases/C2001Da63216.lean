import VerifiedJudgeKr.Civil.Lease.Rules

/-!
# 대법원 2001-12-27 선고 2001다63216 (배당이의)

원문: precedent-kr `민사/대법원/대법원_2001-12-27_2001다63216.md` (sha256 `ca231743a9aec3d0…`).
문장 대장: `docs/lease3/ledger/2001다63216.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Lease.Cases.C2001Da63216

namespace I1

/-!
## 쟁점 2001다63216-1 — 보정용

법원의 결론: 임차인이 그 권리(대항력·우선변제권·최우선변제권)를 주장할 수 있다
[s10] 원문: "한 주민등록은 이 사건 아파트에 관한 임대차의 유효한 공시방법이라고 판단한 것은 앞서 본 법리에 따른 것으로 정당하고"

**미증명** (no_facts): 판결문은 주민등록(1996. 6. 27. 전입신고)이 임대차의 유효한 공시방법인지만 판단했다. 주택의 인도일, 임차인이 권리를 주장하는 상대방의 종류와 그 권리 취득일(또는 경매로 소멸하는 최선순위 권리의 등기일), 확정일자를 말하는 구절이 없어 OppRequisites·PriRequisites의 본문 요건도 Perfected도 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "이 사건 아파트에 관한 임대차" -/
  f1 : w.leased = true
  /-- [s10] 원문: "이 사건 아파트의 소유권보존등기" -/
  f2 : w.premises = .dwelling
  /-- [s10] 원문: "원고가 1996. 6. 27. 이 사건 아파트에 전입을 함에 있어" -/
  f3 : w.registered = some 19960627
  /-- [s10] 원문: "이 사건 아파트의 소유권보존등기 당시 등기부상 지번은 대구 북구" -/
  f4 : w.site = some .metro

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "원고가 1996. 6. 27. 이 사건 아파트에 전입을 함에 있어 이 사건 아파트의 지번을 건축물관리대장상의 (주소 3 생략)△△아파트(동, 호수 생략)으로 신고하여 한 주민등록은 이 사건 아파트에 관한 임대차의 유효한 공시방법이라고 판단한 것은 앞서 본 법리에 따른 것으로 정당하고" -/
  a1 : w.regPublic 19960627

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : LeaseCovered w ∧ w.registered = some 19960627 ∧ ∀ r : Nat, 19960627 < r → ¬ NoNoticeBefore w r := by
  exact ⟨⟨hf.f1, Or.inl hf.f2⟩, hf.f3, fun r hr h => h 19960627 hr ha.a1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    registered := some 19960627
    site := some .metro }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Lease.Cases.C2001Da63216
