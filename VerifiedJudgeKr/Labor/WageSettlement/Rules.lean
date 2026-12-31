import VerifiedJudgeKr.Basic

/-!
# 금품 청산: 근로기준법 제36조(구 근로기준법 제30조), 근로자퇴직급여 보장법 제9조 (명제 규칙)

조문 원문은 싣지 않는다. 참조(경로·조문·sha256·시행일)는 `data/statutes/근로기준법/`,
`data/statutes/근로자퇴직급여보장법/`의 `index.tsv`와 `docs/wage36/rules.json`에 있다.
각 정의 옆에 조문 위치와 공포번호·시행일을 적는다.

이 파일은 세 가지를 구분한다.

1. **원자 사실**(`World`의 값 필드): 판결문의 인정사실 문장이 직접 말하는 것. 퇴직일, 지급권한을 잃은 날,
   14일 안에 지급했는지, 연장 합의가 있었는지, 처벌불원 의사표시가 있었는지 등.
2. **평가적 원시 술어**(`World`의 `Prop` 필드와 `docs/wage36/rules.json`의 `evaluative` 목록):
   근로자성, 지급의무의 존재, 다툴 만한 근거, 불가피한 사정처럼 원자 사실로 풀지 못한 판단.
   판례 파일에서는 `Assessments`(법원의 판단을 전제로 받음)에만 쓸 수 있다.
3. **법령 규칙**(이 파일의 `def`): 조문을 옮긴 명제. 판례 법리에서 온 것은 `[법리]`로 표시하고
   출처 판결을 `docs/wage36/rules.json`의 `doctrines`에 적는다.

판례 파일(`Labor/WageSettlement/Cases/`)은 `Findings w`와 `Assessments w`에서 `Offense w`(본문 요건 충족),
`¬ Offense w`(본문 요건 불충족) 또는 `Exempt w`(처벌되지 않는 사유)를 증명한다. 사람 검토 전이다.

## 다루는 범위

* "지급사유가 발생한 때부터 14일" 체계만 옮겼다(구 근로기준법 제30조는 1980. 12. 31. 법률 제3349호부터,
  근로기준법 제36조는 1997. 3. 13. 법률 제5309호부터, 근로자퇴직급여 보장법 제9조는 2005. 12. 1. 법률 제7379호부터).
  그 전의 "청구한 때부터" 체계는 조문 원문을 확인하지 못해 옮기지 않았다(`docs/wage36/rules_notes.md`).
* 벌칙의 형량, 죄수, 직상 수급인의 연대책임(근로기준법 제44조·제44조의2)은 다루지 않는다. 공소시효는 `TimeBarred`에 있다(2027-01에 더함).
-/

namespace VJK.Labor.WageSettlement

/-! ## 원자 사실의 어휘 -/

/-- 공소가 제기된 의무 조항(사실: 판결문이 적은 적용 법조). -/
inductive Charge
  /-- 근로기준법 제36조(1997. 3. 13. 전에는 구 근로기준법 제30조). 임금·보상금 그 밖의 모든 금품. -/
  | lsa
  /-- 근로자퇴직급여 보장법 제9조(2022. 4. 14. 시행 법률 제18038호부터는 제9조 제1항). 퇴직금. -/
  | rba
  deriving Repr, DecidableEq

/-- 근로관계가 끝난 경위(사실). -/
inductive EndKind
  /-- 근로자가 사망했다. -/
  | death
  /-- 해고가 아닌 퇴직(사직, 합의해지, 기간 만료, 정년 등). 판결문이 경위 없이 "퇴직하였다"고만 인정한 경우도 여기에 든다. -/
  | retire
  /-- 사용자가 해고(면직)했다. 그 효력은 `Terminated`가 따로 본다. -/
  | dismissal
  deriving Repr, DecidableEq

/-- 피고인의 지위(사실). 근로기준법 제2조 제1항 제2호(구 근로기준법 제15조)의 어느 부분에 드는지는 `Employer`가 정한다. -/
inductive Role
  /-- 피고인이 자기 사업으로 그 사업(장)을 경영하는 사업주다(개인 사업주). -/
  | owner
  /-- 피고인이 사업주인 법인의 대표이사(대표권 있는 이사 등 대표자)로 선임되어 있다. -/
  | corpRep
  deriving Repr, DecidableEq

/-- 처벌불원 의사표시(처벌희망 의사의 철회)의 시기(사실). -/
inductive WishTime
  /-- 공소제기 전. -/
  | beforeIndictment
  /-- 공소제기 뒤 제1심 판결 선고 전. -/
  | beforeFirstJudgment
  /-- 제1심 판결 선고 뒤. -/
  | afterFirstJudgment
  deriving Repr, DecidableEq

/-- 한 쟁점(피고인 한 사람, 근로자 한 사람 또는 같은 사정의 근로자 묶음)의 세계.
값 필드는 원자 사실, `Prop` 필드는 평가적 원시 술어다.
판례 파일의 `Findings`는 값 필드만, `Assessments`는 `Prop` 필드와 이 파일의 규칙 술어를 말한다. -/
structure World where
  -- 적용 법조
  /-- 공소가 제기된 의무 조항. -/
  charge : Charge
  /-- 판결 당시 그 죄의 반의사불벌 조항이 시행되고 있다(판결문이 그 조항을 시행된 법으로 적거나 적용했다). -/
  barInForceAtRuling : Bool
  -- 근로관계의 종료
  /-- 근로관계가 끝난 경위. 판결문에 없으면 `none`. -/
  endKind : Option EndKind
  /-- 지급사유 발생일(퇴직일·사망일). 판결문에 없으면 `none`. -/
  endDate : Option Date
  /-- 사용자가 그 해고를 취소하고 복직시켰다. -/
  dismissalRevoked : Bool
  -- 피고인의 지위
  /-- 피고인의 지위. 판결문에 없으면 `none`. -/
  role : Option Role
  /-- 피고인이 해임·사임·회사정리절차 개시결정·파산선고 등으로 지급권한을 잃은 날. 없으면 `none`. -/
  authLost : Option Date
  /-- 근로자가 피고인이 그 지위(지급권한)를 잃은 뒤에 퇴직했다. -/
  endAfterAuthLost : Bool
  -- 지급
  /-- 지급사유 발생일부터 14일 이내에 지급했는지. `some false`는 법원이 14일 이내에 지급하지 않았다고 인정한 것이다. -/
  paidWithin14 : Option Bool
  /-- 법원이 "그날까지 지급하지 않았다"고 인정한 날(가장 늦은 날). -/
  unpaidThrough : Option Date
  /-- 법원이 "지급사유 발생일부터 14일 이내에 지급기일을 연장하는 합의가 있었다/없었다"고 직접 인정했는지.
  `some false`는 법원이 그런 합의가 없었다고 인정한 것이다(14일이 지난 뒤의 합의만 있다고 인정한 경우 포함).
  법원이 합의한 날짜만 적었으면 `none`으로 두고 `extAgreedOn`에 날짜를 적는다. -/
  extAgreed : Option Bool
  /-- 당사자가 지급기일을 연장하기로 합의한 날. 판결문에 없으면 `none`. 14일 이내인지는 `AgreedInTime`이 계산한다. -/
  extAgreedOn : Option Date
  /-- 합의로 연장한 지급기일까지 지급하지 않았는지. `some false`는 합의대로 지급되었다는 것이다. -/
  unpaidAtExtended : Option Bool
  /-- [평가] 1980. 12. 31. 전 퇴직에서, 합의한 날(`extAgreedOn`)의 합의가 청산 요구를 기준으로 하는 기한을
  연장하기에 늦지 않았다. 언제까지 합의해야 하는지는 당시 조문에 없다. 날짜로 서는 범위는 `AgreedInTime`에 있다. -/
  agreedInClaimRegime : Prop
  /-- [평가] 연장 단서가 없던 시기(1961. 12. 4. 전)의 퇴직에 관한 합의에 단서와 같은 효력을 인정한다. -/
  extensionBefore1961 : Prop
  -- 처벌불원
  /-- 피해 근로자가 피고인을 처벌하지 말아 달라는 의사를 명시적으로 표시했다(처벌희망 의사를 철회했다). -/
  noPunishWish : Bool
  /-- 피해 근로자가 상위 수급인에 대하여 처벌불원 의사를 표시했다. -/
  wishToUpper : Bool
  /-- 위 의사표시의 시기. -/
  wishTiming : Option WishTime
  /-- 피고인이 근로기준법 제43조의2에 따라 명단이 공개된 체불사업주이고 그 공개 기간 중에 위반했는지.
  판결문 전체에 명단 공개에 관한 표기가 없으면 `none`. -/
  listed : Option Bool
  -- 평가적 원시 술어
  /-- [평가] 상대방이 근로자다(근로기준법 제2조 제1항 제1호, 구 근로기준법 제14조: 임금을 목적으로 사업이나
  사업장에 근로를 제공하는 사람). 종속적인 관계에서 근로를 제공했는지는 여러 사정을 종합해 판단한다. -/
  worker : Prop
  /-- [평가] 미지급으로 지목된 돈이 사용자가 지급하여야 할 임금·보상금 그 밖의 금품(퇴직금)이다
  (지급의무가 있고 그 금품이 제36조·제9조의 대상이다). -/
  owed : Prop
  /-- 권리자가 금품 청산을 요구했다(1980. 12. 31. 전 근로기준법 제30조의 요건). -/
  demanded : Prop
  /-- [평가] 청산 요구를 받고도 당시 기한(1961. 12. 4. 전 7일, 그 뒤 14일) 안에 지급하지 않았다
  (1980. 12. 31. 전 근로기준법 제30조). -/
  unpaidAfterDemand : Prop
  /-- [평가] 해고가 효력이 있다(정당한 이유, 서면 통지 등 효력 요건을 갖췄다). -/
  dismissalEffective : Prop
  /-- [평가][법리] 피고인이 사업경영 일반에 관하여 책임을 지는 자로서 사업주로부터 사업경영의 전부 또는 일부를
  포괄적으로 위임받아 대외적으로 사업을 대표하거나 대리한다(97도813). 등기된 대표자가 아닌 실질적 경영자,
  회사정리(회생)절차의 관리인처럼 지위만으로 정해지지 않는 사람이 여기에 든다. -/
  manages : Prop
  /-- [평가] 피고인이 근로자에 관한 사항에 대하여 사업주를 위하여 행위하는 자다(제2조 제1항 제2호 뒷부분). -/
  actsForOwner : Prop
  /-- [평가][법리] 지급의무의 존부·범위에 관하여 다툴 만한 근거가 있다(2007도1539). -/
  disputable : Prop
  /-- [평가][법리] 사용자가 지급을 위하여 모든 성의와 노력(최선의 노력)을 다했다(2005도157, 94도1477). -/
  bestEfforts : Prop
  /-- [평가][법리] 그런데도 체불을 막을 수 없었다는 것이 사회통념상 긍정될 정도여서 적법행위를 기대할 수 없는
  불가피한 사정이 있다(2005도157, 94도1477). -/
  impossible : Prop
  /-- [평가][법리] 상위 수급인에 대한 처벌불원 의사표시에 피고인(하수급인·직상 수급인)에 대한 것도 들어 있다(2018도2720). -/
  wishCovers : Prop
  -- 공소시효(2027-01에 더함)
  /-- 공소가 제기된 날. 판결문에 없으면 `none`. -/
  indictedOn : Option Date := none
  /-- 공소시효가 정지된 사정(공범에 대한 공소제기, 형사처분을 피하려고 국외에 있던 것, 먼저 한 공소제기. 형사소송법 제253조)이 있는지.
  판결문 전체에 그런 표기가 없으면 `none`. -/
  limitationTolled : Option Bool := none

/-! ## 기간 계산

민법 제157조(초일 불산입)·제159조(기간 말일의 종료로 만료)에 따라 14일의 말일은 지급사유 발생일의 14일 뒤 날이다.
[법리] 죄는 지급사유 발생일부터 14일이 경과하는 때에 성립한다(94도1477, 2002도5044, 2022도742). -/

/-- `YYYYMMDD` 날짜의 일련번호(그레고리력). 날짜 사이의 일수 차이를 구하는 데만 쓴다. -/
def dayNum (d : Date) : Nat :=
  let y := d / 10000
  let m := d / 100 % 100
  let a := (14 - m) / 12
  let y' := y + 4800 - a
  let m' := m + 12 * a - 3
  d % 100 + (153 * m' + 2) / 5 + 365 * y' + y' / 4 - y' / 100 + y' / 400

/-- 날짜 `d`가 14일 기간의 말일 이전이다(`d`까지는 아직 14일이 경과하지 않았다). -/
def WithinPeriod (w : World) (d : Date) : Prop :=
  match w.endDate with
  | some r => dayNum d ≤ dayNum r + 14
  | none => False

/-- 날짜 `d`가 14일 기간의 말일이거나 그 뒤다(`d`까지 지급하지 않았으면 14일 이내에 지급하지 않은 것이다). -/
def PeriodEndedBy (w : World) (d : Date) : Prop :=
  match w.endDate with
  | some r => dayNum r + 14 ≤ dayNum d
  | none => False

/-- 죄가 성립하는 날(14일의 말일 다음 날)이 `d` 이후다. -/
def AccruedOnOrAfter (w : World) (d : Date) : Prop :=
  match w.endDate with
  | some r => dayNum d ≤ dayNum r + 15
  | none => False

/-! ## 사용자: 근로기준법 제2조 제1항 제2호 (2007. 4. 11. 법률 제8372호 전에는 제15조, 구 근로기준법 제15조)

근로자퇴직급여 보장법 제2조 제2호는 사용자를 근로기준법 제2조 제1항 제2호에 따른 사용자로 정한다. -/

/-- 사업경영담당자다.
* [법리] 주식회사의 대표이사는 선임됨으로써 제도적으로 근로기준법을 이행할 권한과 책임이 부여되므로
  현실적으로 그 권한을 행사하지 않았더라도 사업경영담당자다(97도813).
* 그 밖의 사람은 `manages` 판단을 전제로 받는다. 회사정리절차의 관리인을 지위만으로 사업경영담당자로 본다고
  말한 판결문은 없어(83도1850은 "실질상 회사를 위하여 직무를 집행"한 사실을 들어 사용자로 인정했다)
  규칙으로 두지 않았다. -/
def BusinessManager (w : World) : Prop :=
  w.role = some .corpRep ∨ w.manages

/-- 피고인이 사용자다: 사업주, 사업경영담당자, 그 밖에 근로자에 관한 사항에 대하여 사업주를 위하여 행위하는 자. -/
def Employer (w : World) : Prop :=
  w.role = some .owner ∨ BusinessManager w ∨ w.actsForOwner

/-! ## 사망 또는 퇴직: 근로기준법 제36조 본문, 근로자퇴직급여 보장법 제9조 본문 -/

/-- 근로자가 사망 또는 퇴직했다.
[법리] 퇴직은 근로관계의 적법한 종료를 뜻한다. 해고가 효력이 없거나 사용자가 해고를 취소해 근로계약이
유효하게 존속하면 지급의무가 생기지 않는다(2009도7908, 2015도15317).

근로기준법 제36조는 "사망 또는 퇴직한 경우", 근로자퇴직급여 보장법 제9조는 "퇴직한 경우"라고만 적는다.
그래서 사망은 근로기준법 제36조 위반에서만 지급사유로 본다. 퇴직급여법 위반에서 사망을 퇴직으로 볼 것인지는
조문에 없어 옮기지 않았다(그 경우 이 술어로 `¬ Offense w`를 끌어내서는 안 된다). -/
def Terminated (w : World) : Prop :=
  match w.endKind with
  | some .death => w.charge = .lsa
  | some .retire => True
  | some .dismissal => w.dismissalRevoked = false ∧ w.dismissalEffective
  | none => False

/-! ## 14일 이내 미지급: 근로기준법 제36조 본문, 근로자퇴직급여 보장법 제9조 본문 -/

/-- 지급사유가 발생한 때부터 14일 이내에 지급하지 않았다.
법원이 그렇게 인정했거나, 법원이 인정한 "그날까지 미지급"의 날이 14일의 말일 이후다. -/
def Unpaid14 (w : World) : Prop :=
  w.paidWithin14 = some false ∨
  (match w.unpaidThrough with
   | some u => PeriodEndedBy w u
   | none => False)

/-- 1980. 12. 31. 시행본 전의 퇴직·사망이다. 그때의 근로기준법 제30조는 권리자가 청산을 요구한 때부터 기한을 세었다. -/
def ClaimRegime (w : World) : Prop := ∃ r, w.endDate = some r ∧ r < 19801231

/-- 당시 법의 기한 안에 지급하지 않았다. 1980. 12. 31. 전 퇴직은 청산 요구가 있고 그 뒤 기한 안에 지급하지
않은 것이고, 그 밖에는 지급사유 발생일부터 14일이다. 퇴직일이 `none`인 세계는 뒤의 갈래다. -/
def NonPayment (w : World) : Prop :=
  (ClaimRegime w ∧ w.demanded ∧ w.unpaidAfterDemand) ∨ (¬ ClaimRegime w ∧ Unpaid14 w)

/-- 1980. 12. 31. 이후의 퇴직은 14일 미지급이면 충족된다. -/
theorem nonPayment_since1981 (w : World) {r : Date} (hr : w.endDate = some r) (h : 19801231 ≤ r)
    (hu : Unpaid14 w) : NonPayment w :=
  Or.inr ⟨fun ⟨r', hr', h'⟩ => by
    rw [hr] at hr'; cases hr'; exact absurd h' (Nat.not_lt.mpr h), hu⟩

/-! ## 본문 요건 -/

/-- 금품 청산 의무 위반의 본문 요건(객관적 구성요건)을 갖췄다.
근로기준법 제36조 본문과 벌칙(제109조 제1항, 2007. 4. 11. 전 제112조 제1항, 2026. 10. 8.부터 제107조 제1항;
구 근로기준법 제30조·제109조), 근로자퇴직급여 보장법 제9조 본문과 벌칙(제44조 제1호, 2012. 7. 26. 전 제31조,
2026. 9. 17.부터 제43조 제1호).

* 상대방이 근로자이고(`worker`), 피고인이 사용자이며(`Employer`), 근로자가 사망 또는 퇴직했고(`Terminated`),
  지급하여야 할 금품이 있으며(`owed`), 14일 이내에 지급하지 않았다(`NonPayment`).

단서(기일 연장 합의)와 고의 부정·책임조각·지급권한 상실·반의사불벌은 여기에 넣지 않는다(`Exempt`).
그런 사유가 없다는 것은 판결문에 문장이 없는 한 전제할 수 없기 때문이다. 따라서 `Offense w`는 유죄의 확정이 아니라
본문 요건의 충족만 말한다. 법원이 그 사유를 배척한 구절이 있으면 `Offense w ∧ ¬ Exempt w` 등을 증명한다.

마지막 항은 시기 조건이다. 퇴직일이 없으면 묻지 않는다. 근로자퇴직급여 보장법 위반은 그 법 시행
(법률 제7379호 부칙 제1조, 2005. 12. 1.) 뒤의 퇴직에만 선다. 청산 요구 요건은 `NonPayment`에 있다. -/
def Offense (w : World) : Prop :=
  w.worker ∧ Employer w ∧ Terminated w ∧ w.owed ∧ NonPayment w ∧
  (w.charge = .rba → ∀ r, w.endDate = some r → 20051201 ≤ r)

/-! ## 처벌되지 않는 사유 -/

/-- 14일이 경과할 당시 피고인에게 지급권한이 없었다.
[법리] 죄는 14일이 경과하는 때에 성립하므로 그때 지급권한을 가진 대표자가 죄책을 지고, 14일이 경과하기 전에
해임·사임·회사정리절차 개시·파산선고 등으로 지급권한을 잃은 대표자는 특별한 사정이 없으면 죄책을 지지 않는다
(94도1477, 2002도5044, 2009도7722). 지위를 잃은 뒤에 퇴직한 근로자에 대해서도 같다(86도830, 94도1724).
"특별한 사정"은 옮기지 않았다. -/
def LostAuthority (w : World) : Prop :=
  w.endAfterAuthLost = true ∨
  (match w.authLost with
   | some l => WithinPeriod w l
   | none => False)

/-- [법리] 고의가 부정된다: 지급의무의 존부·범위에 관하여 다툴 만한 근거가 있으면 지급하지 않은 데 상당한 이유가
있어 고의를 인정하기 어렵다(2007도1539, 2022도742). 형법 제13조. -/
def NoIntent (w : World) : Prop := w.disputable

/-- [법리] 책임이 조각된다: 모든 성의와 노력을 다했어도 체불을 막을 수 없었다는 것이 사회통념상 긍정될 정도여서
적법행위를 기대할 수 없는 불가피한 사정이 있다(2005도157, 94도1477, 2001도204).
기업이 불황이라는 사유만으로는 안 된다. -/
def Excused (w : World) : Prop := w.bestEfforts ∧ w.impossible

/-- 기일 연장 합의가 기한 안에 있었다.
[법리] 합의는 지급사유 발생일부터 14일 이내에 해야 한다. 그 뒤의 합의는 죄의 성립에 영향이 없다(97도1091).
법원이 직접 인정했으면(`extAgreed`) 그에 따른다. 아니면 1980. 12. 31. 이후의 퇴직은 합의한 날(`extAgreedOn`)이
14일의 말일 이전인지 계산한다. 그 전의 퇴직은 구 근로기준법 제30조의 기한이 청산 요구일부터 시작한다.
1961. 12. 4.~1980. 12. 30. 퇴직은 요구가 퇴직보다 이를 수 없으므로, 퇴직일부터 14일 안의 합의는 요구 뒤
14일의 말일보다 늦지 않아 날짜로 선다. 그 뒤의 합의와 1961. 12. 4. 전(기한 7일) 퇴직은
`agreedInClaimRegime`을 받는다. -/
def AgreedInTime (w : World) : Prop :=
  match w.extAgreed with
  | some b => b = true
  | none =>
    match w.extAgreedOn with
    | some a => (WithinPeriod w a ∧ (¬ ClaimRegime w ∨ ∀ r, w.endDate = some r → 19611204 ≤ r)) ∨
      (ClaimRegime w ∧ w.agreedInClaimRegime)
    | none => False

/-- 단서: 당사자 사이의 합의로 기일을 연장했다(근로기준법 제36조 단서, 구 근로기준법 제30조 단서,
근로자퇴직급여 보장법 제9조 단서).
* [법리] 합의는 지급사유 발생일부터 14일 이내에 해야 한다(`AgreedInTime`, 97도1091).
* [법리] 연장 기간에는 한도가 없다. 3월로 제한한 구 시행령 제12조는 무효다(98도1759).
* [법리] 연장한 기일까지 지급하지 않으면 죄가 성립한다(2023도188).
* 단서의 "특별한 사정"은 따로 요건으로 두지 않았다. 98도1759가 합의가 있는 이상 처벌 대상에서 제외된다고 했다.
* 단서는 1961. 12. 4.(법률 제791호)에 생겼다. 1953년 법률 제286호 제30조에는 없다. 그 전 퇴직에도 새 단서가
  미치는지(요구가 그 뒤인 경우, 형법 제1조 제2항)는 제791호 부칙이 정하지 않아 `extensionBefore1961`로 받는다.
  퇴직일을 모르면 `∀ w` 정리에서 `Extended`가 서지 않는다. -/
def Extended (w : World) : Prop :=
  AgreedInTime w ∧ w.unpaidAtExtended = some false ∧
  ((∀ r, w.endDate = some r → 19611204 ≤ r) ∨ w.extensionBefore1961)

/-- 반의사불벌 조항이 적용된다.
* 근로기준법 제36조 위반: 2005. 7. 1. 시행 법률 제7465호 제112조 제2항 → 2007. 4. 11. 법률 제8372호 제109조 제2항
  → 2026. 10. 8. 시행 법률 제21533호 제107조 제2항.
  [법리] 시행 전의 행위에도 형법 제1조 제2항에 따라 적용한다(2005도4462).
* 근로자퇴직급여 보장법 제9조 위반: 2012. 7. 26. 시행 법률 제10967호 제44조 단서
  → 2026. 9. 17. 시행 법률 제21475호 제43조 단서. 그 전(구 제31조)에는 없다. -/
def BarRegime (w : World) : Prop :=
  match w.charge with
  | .lsa => AccruedOnOrAfter w 20050701 ∨ w.barInForceAtRuling = true
  | .rba => AccruedOnOrAfter w 20120726

/-- 처벌불원 의사표시가 있다.
[법리] 상위 수급인에 대한 처벌불원 의사표시에 하수급인·직상 수급인에 대한 것이 들어 있는지는 여러 사정을
참작해 본다(2018도2720). -/
def WishMade (w : World) : Prop :=
  w.noPunishWish = true ∨ (w.wishToUpper = true ∧ w.wishCovers)

/-- 반의사불벌 조항의 단서: 명단이 공개된 체불사업주가 공개 기간 중에 위반했으면 피해자의 의사와 관계없이
공소를 제기할 수 있다.
* 근로기준법: 2025. 10. 23. 시행 법률 제20520호 제109조 제2항 단서(부칙 제8조: 시행 이후 발생한 위반행위부터).
  2026. 10. 8. 시행 법률 제21533호가 제107조 제2항으로 옮겼다.
* 근로자퇴직급여 보장법: 2025. 11. 11. 시행 법률 제21135호 제44조 단서(부칙 제2조: 같은 적용례).
  2026. 9. 17. 시행 법률 제21475호가 제43조로 옮겼다.
단서가 시행되기 전에 성립한 죄에는 적용하지 않는다. 지급사유 발생일을 모르면 시기로 가리지 못하므로
명단 공개 기간 중 위반이라는 인정만으로 단서에 해당하는 것으로 둔다. -/
def ListedException (w : World) : Prop :=
  w.listed = some true ∧
    (match w.endDate with
     | some _ =>
       (match w.charge with
        | .lsa => AccruedOnOrAfter w 20251023
        | .rba => AccruedOnOrAfter w 20251111)
     | none => True)

/-- 피해자의 명시한 의사에 반하여 공소를 제기할 수 없다(반의사불벌 조항 본문과 단서).
처벌불원 의사표시는 제1심 판결 선고 전까지 할 수 있다(형사소송법 제232조 제1항·제3항, 제327조).
단서(명단 공개 체불사업주)에 해당하면 공소를 제기할 수 있다. -/
def Barred (w : World) : Prop :=
  BarRegime w ∧ WishMade w ∧
    (w.wishTiming = some .beforeIndictment ∨ w.wishTiming = some .beforeFirstJudgment) ∧
    ¬ ListedException w

/-- 본문 요건을 갖추더라도 처벌되지 않는 사유가 있다: 지급권한 상실, 고의 부정, 책임조각, 기일 연장 합의, 반의사불벌. -/
def Exempt (w : World) : Prop :=
  LostAuthority w ∨ NoIntent w ∨ Excused w ∨ Extended w ∨ Barred w

/-! ## 공소시효: 형사소송법 제249조 제1항 제5호, 제252조, 제253조 (2027-01에 더함) -/

/-- 공소시효 기간(년). 죄가 성립하는 날(지급사유 발생일의 15일 뒤, 94도1477)에 시행되던 법에 따른다.
이 죄의 벌칙은 장기 5년 미만의 징역이라 제5호다.
* 2007. 12. 21. 전: 3년. 그날 시행된 법률 제8730호가 5년으로 늘렸고, 부칙 제3조에 따라 시행 전에 범한 죄에는 종전 규정을 적용한다.
* 2026. 9. 17.(근로자퇴직급여 보장법, 법률 제21475호)·2026. 10. 8.(근로기준법, 법률 제21533호)부터 벌칙이 5년 이하의 징역 등으로 바뀌는
  시기의 죄는 말하지 않는다(`none`). 두 법 모두 이른 날로 끊었다. -/
def limitationYears (r : Date) : Option Nat :=
  if dayNum r + 15 < dayNum 20071221 then some 3
  else if dayNum r + 15 < dayNum 20260917 then some 5
  else none

/-- 공소시효가 완성된 뒤에 공소가 제기됐다(면소, 형사소송법 제326조 제3호).
죄가 성립한 날부터 그 기간이 지나야 한다. 지급사유 발생일의 같은 날에서 세므로 윤일 때문에 하루가 어긋날 수 있어 하루를 더 요구한다.
시효가 정지된 사정이 있다고 인정되면 말하지 않는다. `Exempt`에는 넣지 않았다(기존 결론의 뜻을 바꾸지 않으려고).
성립일을 지급사유 발생일부터 14일로 세므로, 청산 요구를 기준으로 하던 시기(`ClaimRegime`)와 기일 연장 합의가 있는 경우(성립일이 늦어진다.
2023도188)에는 서지 않는다. 합의가 없었다는 구절이 없는 판결에서는 `¬ AgreedInTime w`를 조건으로 단 약한 목표만 증명한다. -/
def TimeBarred (w : World) : Prop :=
  ¬ ClaimRegime w ∧ ¬ AgreedInTime w ∧
  ∃ r i y, w.endDate = some r ∧ w.indictedOn = some i ∧ limitationYears r = some y ∧ w.limitationTolled = none ∧
    dayNum (r + y * 10000) + 16 ≤ dayNum i

/-! ## 규칙에 관한 일반 정리 -/

/-- 요건을 모두 갖추면 본문 요건이 충족된다. -/
theorem offense_intro (w : World) (hw : w.worker) (he : Employer w) (ht : Terminated w) (ho : w.owed)
    (hn : NonPayment w) (hr : w.charge = .rba → ∀ r, w.endDate = some r → 20051201 ≤ r) : Offense w :=
  ⟨hw, he, ht, ho, hn, hr⟩

/-- 근로자가 아니면 본문 요건이 충족되지 않는다. -/
theorem not_offense_of_not_worker (w : World) (h : ¬ w.worker) : ¬ Offense w :=
  fun o => h o.1

/-- 피고인이 사용자가 아니면 본문 요건이 충족되지 않는다. -/
theorem not_offense_of_not_employer (w : World) (h : ¬ Employer w) : ¬ Offense w :=
  fun o => h o.2.1

/-- 사망 또는 퇴직이 없으면(근로관계가 적법하게 끝나지 않았으면) 본문 요건이 충족되지 않는다. -/
theorem not_offense_of_not_terminated (w : World) (h : ¬ Terminated w) : ¬ Offense w :=
  fun o => h o.2.2.1

/-- 지급하여야 할 금품이 아니면 본문 요건이 충족되지 않는다. -/
theorem not_offense_of_not_owed (w : World) (h : ¬ w.owed) : ¬ Offense w :=
  fun o => h o.2.2.2.1

/-- 14일 이내에 지급하지 않은 것이 아니면 본문 요건이 충족되지 않는다. -/
theorem not_offense_of_paid (w : World) (h : ¬ NonPayment w) : ¬ Offense w :=
  fun o => h o.2.2.2.2.1

/-- 취소된 해고는 퇴직이 아니다(2009도7908). -/
theorem not_terminated_of_revoked (w : World) (hk : w.endKind = some .dismissal)
    (hr : w.dismissalRevoked = true) : ¬ Terminated w := by
  simp [Terminated, hk, hr]

/-- 효력이 없는 해고는 퇴직이 아니다(2015도15317). -/
theorem not_terminated_of_void (w : World) (hk : w.endKind = some .dismissal)
    (hv : ¬ w.dismissalEffective) : ¬ Terminated w := by
  simp [Terminated, hk, hv]

/-- 14일 이내의 연장 합의가 없으면 단서에 해당하지 않는다(97도1091). -/
theorem not_extended_of_no_agreement (w : World) (h : w.extAgreed = some false) : ¬ Extended w := by
  simp [Extended, AgreedInTime, h]

/-- 연장한 기일까지 지급하지 않았으면 단서에 해당하지 않는다(2023도188). -/
theorem not_extended_of_default (w : World) (h : w.unpaidAtExtended = some true) : ¬ Extended w := by
  simp [Extended, h]

/-- 성의와 노력을 다하지 않았으면 책임이 조각되지 않는다. -/
theorem not_excused_of_no_efforts (w : World) (h : ¬ w.bestEfforts) : ¬ Excused w :=
  fun e => h e.1

/-- 불가피한 사정이 없으면 책임이 조각되지 않는다. -/
theorem not_excused_of_avoidable (w : World) (h : ¬ w.impossible) : ¬ Excused w :=
  fun e => h e.2

/-- 처벌불원 의사표시가 없으면 반의사불벌 조항으로 공소가 막히지 않는다(2007도3436). -/
theorem not_barred_of_no_wish (w : World) (h : ¬ WishMade w) : ¬ Barred w :=
  fun b => h b.2.1

/-- 판결문 전체에 명단 공개에 관한 표기가 없으면 반의사불벌 조항의 단서에 해당하지 않는다. -/
theorem not_listed_of_none (w : World) (h : w.listed = none) : ¬ ListedException w := by
  simp [ListedException, h]

theorem exempt_of_lostAuthority (w : World) (h : LostAuthority w) : Exempt w := Or.inl h
theorem exempt_of_noIntent (w : World) (h : NoIntent w) : Exempt w := Or.inr (Or.inl h)
theorem exempt_of_excused (w : World) (h : Excused w) : Exempt w := Or.inr (Or.inr (Or.inl h))
theorem exempt_of_extended (w : World) (h : Extended w) : Exempt w := Or.inr (Or.inr (Or.inr (Or.inl h)))
theorem exempt_of_barred (w : World) (h : Barred w) : Exempt w := Or.inr (Or.inr (Or.inr (Or.inr h)))

/-- 모델을 적을 때 쓰는 기본값. 필요한 필드만 `{ World.base with … }`로 바꾼다. -/
def World.base : World where
  charge := .lsa
  barInForceAtRuling := false
  endKind := none
  endDate := none
  dismissalRevoked := false
  role := none
  authLost := none
  endAfterAuthLost := false
  paidWithin14 := none
  unpaidThrough := none
  extAgreed := none
  extAgreedOn := none
  unpaidAtExtended := none
  agreedInClaimRegime := False
  extensionBefore1961 := False
  noPunishWish := false
  wishToUpper := false
  wishTiming := none
  listed := none
  worker := False
  owed := False
  demanded := False
  unpaidAfterDemand := False
  dismissalEffective := False
  manages := False
  actsForOwner := False
  disputable := False
  bestEfforts := False
  impossible := False
  wishCovers := False

/-! ## 기간 계산의 확인 (판결문이 적은 날짜와 맞는지) -/

/-- 2002도5044: 1999. 9. 30. 퇴직이면 14일이 경과된 날은 1999. 10. 15.이다. -/
example : dayNum 19990930 + 15 = dayNum 19991015 := by decide

/-- 2022도742: 2018. 6. 27. 퇴직이면 죄는 2018. 7. 12. 성립한다. -/
example : dayNum 20180627 + 15 = dayNum 20180712 := by decide

/-! ## 공소시효의 경계와 반례 -/

def barred (r i : Date) : World := { World.base with endDate := some r, indictedOn := some i }

/-- 2000. 3. 4. 퇴직: 성립일은 2000. 3. 19.이고 3년 뒤 같은 날의 다음 날부터 선다. 2002년의 공소는 시효 안이다. -/
example : TimeBarred (barred 20000304 20030320) :=
  ⟨by rintro ⟨r, h, k⟩; cases h; exact absurd k (by decide), by simp [AgreedInTime, barred, World.base],
    20000304, 20030320, 3, rfl, rfl, by decide, rfl, by decide⟩
/-- 청산 요구를 기준으로 하던 시기의 퇴직이나 기한 안의 연장 합의가 있으면 서지 않는다. -/
example : ¬ TimeBarred (barred 19750101 19801201) := fun h => h.1 ⟨19750101, rfl, by decide⟩
example : ¬ TimeBarred { barred 20000304 20030320 with extAgreed := some true } := fun h => h.2.1 (by simp [AgreedInTime])
example : ¬ TimeBarred (barred 20000304 20030318) := by
  rintro ⟨-, -, r, i, y, hr, hi, hy, -, h⟩
  cases hr; cases hi
  have : y = 3 := by have e : limitationYears 20000304 = some 3 := by decide
                     rw [e] at hy; exact (Option.some.inj hy).symm
  subst this; exact absurd h (by decide)
/-- 법률 제8730호 시행 앞뒤: 성립일이 2007. 12. 20.이면 3년, 2007. 12. 21.이면 5년이다. 벌칙이 바뀐 뒤는 정하지 않는다. -/
example : limitationYears 20071205 = some 3 ∧ limitationYears 20071206 = some 5 ∧ limitationYears 20261101 = none := by decide
/-- 시효가 정지된 사정이 있으면 서지 않는다. 공소제기일을 모르면 서지 않는다. -/
example : ¬ TimeBarred { barred 20000304 20031126 with limitationTolled := some true } := by simp [TimeBarred]
example : ¬ TimeBarred { World.base with endDate := some 20000304 } := by simp [TimeBarred, World.base]

end VJK.Labor.WageSettlement
