import VerifiedJudgeKr.Civil.Mortgage.Rules

/-!
# 대법원 2023-07-27 선고 2023다202532 (배당이의)

원문: precedent-kr `민사/대법원/대법원_2023-07-27_2023다202532.md` (sha256 `c30b88c4cd353696…`).
문장 대장: `docs/mort360/ledger/2023다202532.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Mortgage.Cases.C2023Da202532

namespace I1

/-!
## 쟁점 2023다202532-1 — 검증용(사후 검증)

법원의 결론: 그 채권은 근저당권으로 담보된다
[s20] 원문: "증가된 이 사건 쟁점 지연손해금 채권은 이 사건 각 근저당권에 의해 담보된다"

이 판결이 스스로 세운 법리로 증명함: accessory
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "중소기업은행은 2019. 11. 14. 이 사건 각 근저당권 실행을 위한 경매를 신청하면서" -/
  f1 : w.event .ownAuction = some 20191114
  /-- [s16] 원문: "배당요구 종기를 지난 2020. 12. 22. 이 사건 지급명령을 근거로 배당기일인 2020. 12. 30.까지의" -/
  f2 : w.commenced = some true
  /-- [s13] 원문: "이 사건 경매신청서에 청구채권 중 부대채권을 ‘원금에 대한 2019. 11. 14.부터 다 갚는 날까지" -/
  f3 : w.arisenAfter .ownAuction = some false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "이 사건 각 대출금을 차용하면서 중소기업은행에 이 사건 각 근저당권을 설정해주었다" -/
  a1 : w.covered

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : SecuredAt w .ownAuction := by
  exact ⟨ha.a1, ⟨Or.inl ⟨_, hf.f1⟩, hf.f2⟩, Or.inl hf.f3⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    event := fun c => if c = .ownAuction then some 20191114 else none
    commenced := some true
    arisenAfter := fun c => if c = .ownAuction then some false else none
    covered := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Mortgage.Cases.C2023Da202532
