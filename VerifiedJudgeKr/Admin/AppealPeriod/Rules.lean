import VerifiedJudgeKr.Basic

/-!
# 행정심판 청구기간·재청구 금지·송달 (명제 규칙)

행정심판법 제27조(2010. 7. 26. 전에는 제18조)·제51조(전에는 제39조)·제58조(전에는 제42조),
행정절차법 제14조·제15조. 조문 원문은 싣지 않는다. 시행일과 확인한 범위는 `docs/admappeal27/versions.md`에 있다.

1. **원자 사실**: `World`의 값 필드. 날짜, 고지 내용, 누가 문서를 받았는지 등.
2. **평가적 원시 술어**: `World`의 `Prop` 필드. `Assessments`에만 쓴다.
3. **법령 규칙**: 이 파일의 `def`. 판례 법리는 `[법리]`로 표시하고 출처를 `rules.json`의 `doctrines`에 적는다.

판례의 정리는 모든 `w`에 관한 것이어서, 전제로 적지 않은 필드는 `none`이 아니라 열려 있다. 그래서 판결문이 말하지 않은 것에서는
어느 쪽 결론도 나오지 않는다. `= none`을 전제로 받는 것은 판결문 전체를 근거로 하는 두 필드뿐이다
(다른 법률이 따로 정한 기간 `special`·`actedMonths`만 예외다. 그 필드의 설명을 본다).

## 다루는 범위

* 행정소송 제소기간, 국세·관세의 심판 전치는 다루지 않는다.
* 구술로 한 처분의 고지 의무(2010. 7. 26. 전 제42조 제1항은 서면 처분에만 고지 의무를 두었다)는 따로 가르지 않는다.
* 1985. 10. 1. 전의 소원법 체계는 다루지 않는다. 정의마다 막지는 않으므로 그 전에 한 청구에는 이 규칙을 쓰지 않는다.
* 이해관계인이 고지를 요구한 경우(제58조 제2항), 유치송달, 각하재결 뒤의 재청구와 다른 청구인의 청구는 따로 가르지 않는다.
* 심판청구가 부적법하다는 다른 사유(청구인 적격, 처분성)는 다루지 않는다.
* 다른 법률이 정한 불복절차(지방세 심사청구, 산재 심사청구 등)에 행정심판법의 어느 조항이 보충하여 적용되는지는 정하지 않는다.
  오고지 조항(`ToldLonger`)만 불복절차의 종류(`procedure`)를 가린다. 불고지·불가항력·국외·180일 조항과 정당한 사유는 가리지 않으므로,
  그 적용을 배제하거나 달리 정한 법률의 절차에는 이 규칙을 쓰지 않는다.
-/

namespace VJK.Admin.AppealPeriod

/-! ## 원자 사실의 어휘 -/

/-- 심판청구의 종류. -/
inductive Kind
  /-- 처분의 취소·변경을 구하는 심판. -/
  | revoke
  /-- 거부처분에 대한 의무이행심판. -/
  | refusalDuty
  /-- 무효등확인심판. -/
  | nullity
  /-- 부작위에 대한 의무이행심판. -/
  | omissionDuty
  deriving Repr, DecidableEq

/-- 문서를 실제로 받은 사람. -/
inductive Receiver
  /-- 처분의 상대방(송달받을 자) 본인·대표자·대리인. -/
  | self
  /-- 상대방의 사무원·피용자·동거인. -/
  | staff
  /-- 아파트 경비원처럼 우편물을 대신 받아 전하는 사람. -/
  | guard
  deriving Repr, DecidableEq

/-- 처분이 있음을 안 날에 관하여 법원이 인정한 사실. -/
inductive Knowledge
  /-- 그날 실제로 알았다. -/
  | actual (d : Date)
  /-- 늦어도 그날에는 알았다. -/
  | atLatest (d : Date)
  /-- 그날 처분 문서를 이 사람이 받았다(실제로 안 날은 따로 인정하지 않았다). -/
  | received (d : Date) (by' : Receiver)
  /-- 상대방이 집에 없는 동안 경비원이 `g`에 받아 두었다가 `d`에 상대방 본인에게 건넸다. -/
  | handed (g d : Date)
  /-- 불특정 다수인에 대한 고시·공고로 한 처분이고 그 효력이 이날 생겼다. -/
  | general (d : Date)
  /-- 심판청구 때까지 알지 못했다고 법원이 인정했다. -/
  | never
  deriving Repr, DecidableEq

/-- 불복절차의 종류. -/
inductive Procedure
  /-- 행정심판법에 따른 행정심판. -/
  | administrative
  /-- 다른 법률이 따로 정한 불복절차(지방세법의 이의신청·심사청구 등). -/
  | other
  deriving Repr, DecidableEq

/-- 심판청구 기간의 고지에 관한 사실. -/
inductive Notice
  /-- 법이 정한 기간을 알렸다. -/
  | proper
  /-- 기간을 알리지 않았다(불고지). -/
  | missing
  /-- 안 날부터 `n`일이라고 알렸다(오고지). -/
  | toldDays (n : Nat)
  /-- 이날까지라고 알렸다(오고지). -/
  | toldUntil (d : Date)
  deriving Repr, DecidableEq

/-- 재결이 있은 뒤에 한 심판청구가 다투는 대상. -/
inductive Target
  /-- 그 재결의 대상이던 처분 또는 부작위. -/
  | sameDisposition
  /-- 그 재결 자체. -/
  | ruling
  /-- 다른 처분(재결 뒤의 새 처분 등). -/
  | other
  deriving Repr, DecidableEq

/-- 문서를 보낸 방법. -/
inductive Delivery
  /-- 우편 또는 교부. -/
  | paper
  /-- 정보통신망. -/
  | electronic
  /-- 관보·공보·게시판·일간신문 등의 공고(공시송달). -/
  | publicNotice
  /-- 상대방이 있는 처분을 어떤 방법으로도 상대방에게 고지하지 않았다. 상대방이 다른 경로로 내용을 안 경우도 여기에 든다.
  불특정 다수인에 대한 고시·공고로 한 처분과 적법하게 구술로 알린 처분은 들지 않는다. -/
  | notSent
  deriving Repr, DecidableEq

/-- 심판청구서라는 이름이 아닌 서면을 받은 기관. -/
inductive DocOffice
  /-- 처분청이나 재결청. -/
  | agency
  /-- 그 밖의 행정기관. -/
  | otherAgency
  /-- 국민고충처리위원회(고충민원). -/
  | grievance
  deriving Repr, DecidableEq

/-- 한 쟁점의 세계. 값 필드는 원자 사실, `Prop` 필드는 평가적 원시 술어다. -/
structure World where
  -- 심판청구
  /-- 심판청구의 종류. -/
  kind : Option Kind
  /-- 불복절차의 종류. -/
  procedure : Option Procedure
  /-- 심판청구서를 처분청·재결청(위원회)에 낸 날. -/
  filed : Option Date
  /-- 심판청구서라는 이름이 아닌 서면(이의신청서·진정서·민원서 등)을 낸 날. -/
  docOn : Option Date
  /-- 그 서면에 처분의 취소·변경을 구하는 내용이 적혀 있다. -/
  docAsksReview : Option Bool
  /-- 그 서면을 처분청이나 재결청에 냈다. -/
  docToAgency : Option Bool
  /-- 다른 기관에 낸 그 서면이 처분청이나 재결청에 보내졌다. -/
  docForwarded : Option Bool
  /-- 다른 기관에 낸 그 서면이 처분청이나 재결청에 도착한 날. -/
  docForwardedOn : Option Date
  /-- 그 서면을 받은 기관의 종류(2027-01 추가). -/
  docOffice : Option DocOffice
  /-- 산업재해보상보험법 제103조의 심사 청구다(2027-01 추가). -/
  iacReview : Option Bool
  /-- 그 처분의 취소를 구하는 소송을 낸 날(2027-01 추가). -/
  suedOn : Option Date
  /-- 심판청구서를 다른 행정기관에 낸 날. -/
  misfiledOn : Option Date
  /-- 처분청이 심판청구 절차(낼 기관)를 바르게 알렸다. `some false`는 알리지 않았거나 잘못 알린 것이다. -/
  agencyTold : Option Bool
  -- 기간의 기산
  /-- 청구인이 처분의 상대방이 아닌 제3자다. `some false`는 상대방이 있는 처분의 그 상대방이다
  (고시·공고로 한 일반처분의 이해관계인에게는 쓰지 않는다). -/
  thirdParty : Option Bool
  /-- 처분이 있음을 안 날에 관한 사실. -/
  known : Option Knowledge
  /-- 처분이 있은 날. [법리 acted_on_notice] 상대방이 있는 처분은 그 상대방에게 고지되어 효력을 낸 날이다(90누2284). -/
  acted : Option Date
  /-- 다른 법률이 안 날부터의 청구기간을 따로 정한 일수. `none`은 판결문 전체에 그런 정함이 없다는 뜻이고,
  그때만 행정심판법의 60일·90일을 쓴다. -/
  special : Option Nat
  /-- 다른 법률이 처분이 있은 날부터의 청구기간을 따로 정한 개월 수. `none`은 판결문 전체에 그런 정함이 없다는 뜻이고,
  그때만 180일을 쓴다. -/
  actedMonths : Option Nat
  /-- 날(일련번호)마다, 그날이 말일이면 그날부터 이어지는 공휴일(2007. 12. 21.부터는 토요일도)의 수. -/
  restDays : Nat → Nat
  /-- 기간의 고지. -/
  notice : Option Notice
  /-- 불가항력의 사유가 끝난 날. -/
  forceEnded : Option Date
  /-- 국외에서 청구했다. -/
  abroad : Option Bool
  -- 재청구
  /-- 앞선 심판청구에 대한 재결이 있었다. -/
  priorRuling : Option Bool
  /-- 뒤의 심판청구가 다투는 대상. -/
  target : Option Target
  -- 송달
  /-- 처분 문서를 보낸 방법. -/
  delivery : Option Delivery
  /-- 우편·교부로 보낸 문서를 받은 사람. -/
  receivedBy : Option Receiver
  /-- 문서를 받은 날. -/
  receivedOn : Option Date
  /-- 등기취급 우편으로 보냈다. -/
  registered : Option Bool
  /-- 우편물이 반송되었다. -/
  returned : Option Bool
  /-- 송달받을 자가 정보통신망 송달에 동의했다. -/
  eConsent : Option Bool
  /-- 전자문서가 송달받을 자가 지정한 컴퓨터 등에 입력된 날. -/
  eEntered : Option Date
  /-- 공고한 날. -/
  noticeOn : Option Date
  /-- 인터넷에도 공고했다. -/
  internet : Option Bool
  /-- 2003. 7. 1. 당시 이미 진행 중이던 절차다(법률 제6839호 부칙 제2항: 종전의 규정에 따른다). -/
  oldProcedure : Option Bool
  /-- 긴급한 사유로 공고에서 달리 정했거나 다른 법령이 정한 효력 발생일. -/
  noticeEffect : Option Date
  /-- 행정청이 송달받을 자의 다른 주소·거소·영업소·사무소를 알고 있었거나 가진 기록에 그것이 있었는데 그곳으로 보내지 않았다. -/
  otherAddress : Option Bool
  /-- 문서의 송달이 아닌 방법(말, 명령의 하달 등)으로 상대방에게 알린 날(2027-01 추가). -/
  otherModeOn : Option Date
  /-- 효력이 생겼는지를 따지는 기준일. -/
  asOf : Option Date
  -- 평가적 원시 술어
  /-- [평가][법리] 다른 법률이 정한 이 불복절차에도 행정심판법의 오고지 조항이 적용된다. 그 법률이 행정심판법의 적용을 배제하는지,
  달리 정한 규정이 있는지에 달려 있고(88누5914), 규칙은 이를 정하지 않는다. -/
  toldApplies : Prop
  /-- [평가] 처분이 있은 날부터 180일 안에 청구하지 못한 데 정당한 사유가 있다(제27조 제3항 단서). -/
  justCause : Prop
  /-- [평가][법리] 제3자가 기간 안에 심판청구를 할 수 있었다고 볼 만한 특별한 사정이 있다. -/
  couldFile : Prop
  /-- [평가][법리] 제3자가 이날 처분이 있음을 알았거나 쉽게 알 수 있었다. -/
  couldKnow : Date → Prop
  /-- [평가][법리] 문서를 받은 날에 처분을 알았다는 추정을 깨는 사정이 있다. -/
  rebutted : Prop
  /-- [평가] 불가항력 때문에 기간 안에 청구할 수 없었다(제27조 제2항). -/
  prevented : Prop
  /-- [평가][법리] 문서가 상대방이 알 수 있는 객관적 상태에 놓였다. -/
  inSphere : Prop
  /-- [평가][법리] 받은 사람(경비원 등)이 문서를 받을 권한을 명시적·묵시적으로 위임받았다. -/
  delegated : Prop
  /-- [평가][법리] 등기우편이 배달되었다는 추정을 깨는 사정이 있다. -/
  mailRebutted : Prop
  /-- [평가] 주소등을 통상적인 방법으로 확인할 수 없다(행정절차법 제14조 제4항 제1호). -/
  addressUnknown : Prop
  /-- [평가] 송달이 불가능하다(행정절차법 제14조 제4항 제2호). -/
  undeliverable : Prop
  /-- [평가] 문서가 아닌 방법으로도 할 수 있는 처분이다(행정절차법 제24조 제1항 단서의 경우, 다른 법령등에 특별한 규정이 있는 경우,
  제3조 제2항에 따라 그 법이 적용되지 않는 경우). 2027-01에 더했다. -/
  otherMode : Prop

/-! ## 기간 계산

민법 제157조(초일 불산입)·제159조·제161조(말일이 공휴일이면 그 다음 날). -/

/-- `YYYYMMDD` 날짜의 일련번호(그레고리력). -/
def dayNum (d : Date) : Nat :=
  let y := d / 10000
  let m := d / 100 % 100
  let a := (14 - m) / 12
  let y' := y + 4800 - a
  let m' := m + 12 * a - 3
  d % 100 + (153 * m' + 2) / 5 + 365 * y' + y' / 4 - y' / 100 + y' / 400

/-- `s`부터 `n`일의 기간 안에 `f`가 있다. 말일이 쉬는 날이면 그만큼 늘어난다.
이어지는 휴일은 10일을 넘지 않는 것으로 둔다. 그래서 판결문이 휴일을 말하지 않아도 말일보다 10일 넘게 늦으면
기간이 지난 것이고, 10일 안으로 늦으면 휴일에 관한 사실이 있어야 기간이 지났다고 할 수 있다. -/
def Within (w : World) (n : Nat) (s f : Date) : Prop :=
  dayNum f ≤ dayNum s + n + min (w.restDays (dayNum s + n)) 10

/-- `d`부터 `m`개월의 말일(민법 제160조: 기산일에 해당하는 날의 전날, 초일을 넣지 않으므로 같은 날짜).
그 달에 같은 날짜가 없으면 그 달의 말일이다. -/
def addMonths (d : Date) (m : Nat) : Date :=
  let k := d / 10000 * 12 + (d / 100 % 100 - 1) + m
  let y := k / 12
  let mm := k % 12 + 1
  let leap := y % 4 = 0 ∧ (y % 100 ≠ 0 ∨ y % 400 = 0)
  let last := if mm = 2 then (if leap then 29 else 28)
    else if mm = 4 ∨ mm = 6 ∨ mm = 9 ∨ mm = 11 then 30 else 31
  y * 10000 + mm * 100 + min (d % 100) last

/-- 1996. 4. 1. 시행 때 종전의 기간(60일, 국외 90일)이 남아 있었다. 1996. 3. 31.은 일요일이어서 그날이 말일이면
4. 1.까지 남은 것이다. -/
def OldAlive (w : World) (k : Date) : Prop :=
  dayNum 19960331 ≤ dayNum k + 60 ∨ (w.abroad = some true ∧ dayNum 19960331 ≤ dayNum k + 90)

/-- 안 날부터의 청구기간 일수: 다른 법률이 정한 일수, 없으면 행정심판법의 일수.
* 1985. 10. 1. 시행 법률 제3755호: 60일. 1996. 4. 1. 시행 법률 제5000호: 90일. 2010. 7. 26. 시행 법률 제9968호: 90일.
* 제5000호 부칙 제2조: 시행 전에 청구했으면 60일(제1항). 시행 때 이미 종전의 기간이 지난 처분에는 새로 청구할 수 없고(제2항),
  시행 때 종전의 기간이 남아 있었으면 90일이다(`OldAlive`).
* 1996. 4. 1. 전에 국외에서 청구하는 경우의 90일은 `AbroadExtended`에 있다. -/
def BaseDays (w : World) (k f : Date) (n : Nat) : Prop :=
  w.special = some n ∨
  (w.special = none ∧ 19851001 ≤ f ∧
    ((f < 19960401 ∧ n = 60) ∨
     (19960401 ≤ k ∧ 19960401 ≤ f ∧ n = 90) ∨
     (k < 19960401 ∧ 19960401 ≤ f ∧
        ((OldAlive w k ∧ n = 90) ∨ (¬ OldAlive w k ∧ n = 60)))))

/-! ## 처분이 있음을 안 날 -/

/-- 문서를 받은 것으로 처분을 알았다고 추정된다.
[법리 known_means_actual] 처분 문서가 주소지에 송달되는 등 당사자가 알 수 있는 상태에 놓이면 반증이 없는 한 그때 알았다고 추정한다.
상대방 본인이나 사무원·피용자·동거인이 받은 경우만 그렇게 두고, 경비원이 받은 것만으로는 추정하지 않는다
([법리 guard_receipt]). 경비원이 받아 본인에게 건넸으면 건넨 날을 본다. -/
def ReceiptKnown (w : World) : Prop :=
  match w.known with
  | some (.received _ .guard) => False
  | some (.received _ _) => ¬ w.rebutted
  | some (.handed _ _) => ¬ w.rebutted
  | _ => False

/-- 안 날부터의 기간이 늦어도 `k`에는 시작했다.
* [법리 general_notice] 불특정 다수인에 대한 고시·공고는 효력이 생긴 날 알았다고 본다.
* [법리 third_party_start] 제3자는 어떤 경위로든 처분이 있음을 알았거나 쉽게 알 수 있었던 날부터 기간이 진행한다. -/
def Started (w : World) (k : Date) : Prop :=
  (match w.known with
   | some (.actual d) => k = d
   | some (.atLatest d) => k = d
   | some (.received d _) => k = d ∧ ReceiptKnown w
   | some (.handed _ d) => k = d ∧ ReceiptKnown w
   | some (.general d) => k = d
   | some .never => False
   | none => False) ∨
  (w.thirdParty = some true ∧ (∀ d, w.known ≠ some (.general d)) ∧ w.couldKnow k)

/-- 안 날부터의 기간이 `k`보다 먼저 시작하지 않았다(기간 안이라는 결론에 쓴다).
[법리 known_means_actual] 안 날은 통지·공고 등으로 처분이 있었다는 사실을 현실적으로 안 날이고 추상적으로 알 수 있었던 날이 아니다.
[법리 guard_receipt] 경비원이 문서를 받은 날은 상대방이 안 날이 아니다. 그래서 경비원이 받아 본인에게 건넸으면 건넨 날부터다.
"늦어도 그날"은 더 이른 날에 알았을 수 있고, 경비원이 받은 날만 알려진 경우는 안 날을 모르므로 넣지 않는다. -/
def NotBefore (w : World) (k : Date) : Prop :=
  match w.known with
  | some (.actual d) => k = d
  | some (.received d .self) => k = d
  | some (.received d .staff) => k = d
  | some (.handed _ d) => k = d
  | some (.general d) => k = d
  | _ => False

/-- 제3자가 기산일보다 먼저 쉽게 알 수 있었던 날이 없다(처분의 상대방과 고시·공고에서는 묻지 않는다). -/
def NoEarlierChance (w : World) : Prop :=
  w.thirdParty = some false ∨ (∃ d, w.known = some (.general d)) ∨
  (w.thirdParty = some true ∧ ∀ j, w.couldKnow j → ∃ k, NotBefore w k ∧ k ≤ j ∧ dayNum k ≤ dayNum j)

/-! ## 청구기간의 예외 -/

/-- 청구기간의 제한이 없다: 무효등확인심판과 부작위에 대한 의무이행심판(제27조 제7항, 구 제18조 제7항).
거부처분에 대한 의무이행심판은 들지 않는다. -/
def NoPeriod (w : World) : Prop :=
  w.kind = some .nullity ∨ w.kind = some .omissionDuty

/-- 불고지: 처분의 상대방에게 청구기간을 알리지 않았다(제27조 제6항·제58조 제1항, 구 제18조 제6항·제42조 제1항).
고지 의무는 처분의 상대방에 대한 것이므로 제3자에게는 적용하지 않는다. -/
def Unnotified (w : World) : Prop :=
  w.notice = some .missing ∧ w.thirdParty = some false

/-- 이 불복절차에 행정심판법의 오고지 조항이 적용된다. 행정심판법에 따른 행정심판이면 그렇다. 다른 법률이 정한 절차이면
그 조항이 적용된다는 판단이 따로 있어야 하고, 절차의 종류를 모르면 어느 쪽도 아니다. -/
def ToldCovers (w : World) : Prop :=
  w.procedure = some .administrative ∨ (w.procedure = some .other ∧ w.toldApplies)

/-- 오고지: 법정기간보다 길게 잘못 알린 기간 안에 청구했다(제27조 제5항, 구 제18조 제5항). -/
def ToldLonger (w : World) (f : Date) : Prop :=
  ToldCovers w ∧
  ((∃ n k, w.notice = some (.toldDays n) ∧ NotBefore w k ∧ Within w n k f) ∨
   (∃ u, w.notice = some (.toldUntil u) ∧ dayNum f ≤ dayNum u))

/-- 불가항력이 끝난 날부터 14일(국외에서는 30일) 안에 청구했다(제27조 제2항, 구 제18조 제2항). -/
def ForceExtended (w : World) (f : Date) : Prop :=
  w.prevented ∧ ∃ e, w.forceEnded = some e ∧
    (Within w 14 e f ∨ (w.abroad = some true ∧ Within w 30 e f))

/-- 오고지로 구제될 수 있다(부적법하다는 결론에 쓴다). "늦어도 그날 알았다"처럼 기산일이 확실하지 않아도 배제하지 않는다.
불복절차의 종류도 가리지 않는다. 그래서 다른 법률이 정한 절차에서 길게 알린 기간 안에 청구했으면 기간 안이라는 결론도 부적법하다는 결론도 나오지 않는다. -/
def MayToldLonger (w : World) (f : Date) : Prop :=
  (∃ n k, w.notice = some (.toldDays n) ∧ (NotBefore w k ∨ Started w k) ∧ Within w n k f) ∨
  (∃ u, w.notice = some (.toldUntil u) ∧ dayNum f ≤ dayNum u)

/-- 1996. 4. 1. 전에 국외에서 청구했으면 안 날부터 90일이다(법률 제3755호 제18조 제1항 단서). -/
def AbroadExtended (w : World) (f : Date) : Prop :=
  f < 19960401 ∧ w.abroad = some true ∧ ∃ k, NotBefore w k ∧ Within w 90 k f

/-- 국외 청구의 90일로 구제될 수 있다(부적법하다는 결론에 쓴다). -/
def MayAbroad (w : World) (f : Date) : Prop :=
  f < 19960401 ∧ w.abroad = some true ∧ ∃ k, (NotBefore w k ∨ Started w k) ∧ Within w 90 k f

/-- 180일이 지난 데 정당한 사유가 있다(제27조 제3항 단서, 구 제18조 제3항 단서).
[법리 third_party_cause] 처분의 상대방이 아닌 제3자는 처분이 있음을 바로 알 수 없는 처지이므로, 기간 안에 청구할 수 있었다는
특별한 사정이 없는 한 정당한 사유가 있다. -/
def JustCause (w : World) : Prop :=
  w.justCause ∨ (w.thirdParty = some true ∧ ¬ w.couldFile)

/-! ## 청구한 날 -/

/-- 다른 이름의 서면이 행정심판청구다.
[법리 form_free] 심판청구는 엄격한 형식을 요하지 않는다. 처분의 취소·변경을 구하는 서면이 처분청이나 재결청에 제출되었거나
다른 기관에 냈더라도 그곳으로 보내졌으면([법리 doc_forwarded]) 표제와 관계없이 심판청구로 본다. -/
def DocCounts (w : World) : Prop :=
  w.docAsksReview = some true ∧ (w.docToAgency = some true ∨ w.docForwarded = some true)

/-- `f`에 심판청구를 한 것으로 본다.
* [법리 form_free] 처분의 취소·변경을 구하는 서면을 처분청·재결청에 냈으면 표제와 관계없이 그날 심판청구를 한 것이다.
* [법리 recheck_is_appeal] 개별토지가격합동조사지침의 재조사청구도 행정심판의 일종이어서 여기에 든다(1990년대의 그 지침에만 해당한다).
* 다른 기관에 낸 날을 청구일로 보는 것은 낼 기관을 알리지 않았거나 잘못 알린 경우뿐이다(제23조 제2항·제4항, 구 제17조
  제2항·제7항). 그 밖에는 처분청·재결청에 도착한 날이다. -/
def FiledOn (w : World) (f : Date) : Prop :=
  w.filed = some f ∨
  (w.docOn = some f ∧ w.docAsksReview = some true ∧
    (w.docToAgency = some true ∨ (w.docForwarded = some true ∧ w.agencyTold = some false))) ∨
  (w.misfiledOn = some f ∧ w.agencyTold = some false) ∨
  (w.docForwardedOn = some f ∧ w.docAsksReview = some true)

/-! ## 기간 안의 청구 -/

/-- 안 날부터의 기간(제27조 제1항·제2항·제5항·제6항)을 지켰다. -/
def KnownOk (w : World) (f : Date) : Prop :=
  Unnotified w ∨ ToldLonger w f ∨ ForceExtended w f ∨ AbroadExtended w f ∨
  (NoEarlierChance w ∧ ((w.known = some .never ∧ (w.thirdParty = some true → ∀ j, ¬ w.couldKnow j)) ∨ ∃ k n, NotBefore w k ∧ BaseDays w k f n ∧ Within w n k f))

/-- 있은 날부터의 기간(제27조 제3항)을 지켰거나 정당한 사유가 있다.
[법리 notice_special_acted] 다른 법률이 있은 날부터의 기간을 따로 정했으면 불고지여도 180일이 아니라 그 기간이다(94누11934). -/
def ActedOk (w : World) (f : Date) : Prop :=
  (∃ a, w.acted = some a ∧
    ((w.actedMonths = none ∧ Within w 180 a f) ∨ ∃ m, w.actedMonths = some m ∧ Within w 0 (addMonths a m) f)) ∨
  JustCause w

/-- 청구기간이 아직 진행하지 않았다.
[법리 no_service_by_knowledge] 처분의 상대방에게 처분서를 보내지 않았으면 다른 경로로 내용을 알았더라도 처분의 효력이 없고 기간도 진행하지 않는다
(2019두38656). -/
def NotRunning (w : World) : Prop := w.delivery = some .notSent ∧ w.thirdParty = some false

/-- 심판청구가 청구기간 안에 있었다. 두 기간을 모두 지켜야 한다. -/
def Timely (w : World) : Prop :=
  ∃ f, FiledOn w f ∧ (NoPeriod w ∨ NotRunning w ∨ (KnownOk w f ∧ ActedOk w f))

/-- 약한 목표: 안 날부터의 기간만 지켰다. -/
def TimelyKnown (w : World) : Prop := ∃ f, FiledOn w f ∧ KnownOk w f

/-- 약한 목표: 있은 날부터의 기간만 지켰다(정당한 사유 포함). -/
def TimelyActed (w : World) : Prop := ∃ f, FiledOn w f ∧ ActedOk w f

/-! ## 기간이 지난 청구 -/

/-- `f`의 청구가 안 날부터의 법정기간을 지났다(예외는 보지 않는다). -/
def PastKnown (w : World) (f : Date) : Prop :=
  ∃ k n, Started w k ∧ BaseDays w k f n ∧ ¬ Within w n k f

/-- `f`의 청구가 있은 날부터 180일(다른 법률이 정했으면 그 기간)을 지났다(정당한 사유는 보지 않는다). -/
def PastActed (w : World) (f : Date) : Prop :=
  ∃ a, w.acted = some a ∧
    ((w.actedMonths = none ∧ ¬ Within w 180 a f) ∨
     ∃ m, w.actedMonths = some m ∧ ¬ Within w 0 (addMonths a m) f)

/-- 약한 목표: 심판을 청구한 날(다른 이름의 서면을 낸 날 포함)이 법정기간을 지났다. 불고지·오고지·불가항력·정당한 사유가 없다는 것까지는
말하지 않는다(판결문이 말하지 않은 사실로 예외를 부정하지 않기 위해서다).
다만 기간의 제한이 없는 심판이거나 기간이 아직 진행하지 않았으면 지날 기간이 없으므로, 그 둘이 아니라는 것은 있어야 한다. -/
def PastPeriod (w : World) : Prop :=
  (∃ f, FiledOn w f ∧ (PastKnown w f ∨ PastActed w f)) ∧ ¬ NoPeriod w ∧ ¬ NotRunning w

/-- 심판청구가 청구기간을 지나 부적법하다: 청구한 것으로 볼 수 있는 어느 날을 잡아도 기간이 지났고 예외도 없다. -/
def Late (w : World) : Prop :=
  (∃ f, FiledOn w f) ∧ ¬ NoPeriod w ∧ ¬ NotRunning w ∧
    ∀ f, FiledOn w f →
      (PastKnown w f ∧ ¬ Unnotified w ∧ ¬ MayToldLonger w f ∧ ¬ ForceExtended w f ∧ ¬ MayAbroad w f) ∨
      (PastActed w f ∧ ¬ JustCause w)

/-! ## 재청구의 금지: 제51조(구 제39조) -/

/-- 재결이 있은 뒤 그 재결이나 같은 처분·부작위에 대하여 다시 심판을 청구했다.
1996. 4. 1. 전의 제39조는 재결에 대한 청구만 금지했다. 같은 처분에 대한 청구는 그날부터 한 청구만 금지된다
(법률 제5000호 부칙 제2조 제1항). -/
def Rebarred (w : World) : Prop :=
  w.priorRuling = some true ∧
    (w.target = some .ruling ∨ (w.target = some .sameDisposition ∧ ∃ f, FiledOn w f ∧ 19960401 ≤ f))

/-! ## 송달: 행정절차법 제14조·제15조 -/

/-- 우편·교부로 보낸 문서가 도달했다(제14조 제1항·제2항, 제15조 제1항).
[법리 reach_object_state] 도달은 상대방이 알 수 있는 객관적 상태에 놓인 것이다. [법리 delegated_receipt] 수령 권한을 위임받은 사람이 받아도 도달이다.
[법리 registered_mail] 등기취급으로 보내 반송되지 않았으면 특별한 사정이 없는 한 배달된 것으로 추정한다. -/
def Reached (w : World) : Prop :=
  w.receivedBy = some .self ∨ w.receivedBy = some .staff ∨ (w.receivedBy = some .guard ∧ w.delegated) ∨
  w.inSphere ∨ (w.registered = some true ∧ w.returned = some false ∧ ¬ w.mailRebutted)

/-- 공고로 송달할 수 있는 경우다(제14조 제4항). 행정청이 다른 주소등을 알고도 그곳으로 보내지 않았으면
주소를 확인할 수 없거나 송달이 불가능한 경우가 아니다. -/
def PublicAllowed (w : World) : Prop :=
  (w.addressUnknown ∨ w.undeliverable) ∧ w.otherAddress ≠ some true

/-- 적법하게 송달되었다. 상대방이 다른 경로로 처분 내용을 알았다는 것은 송달이 아니다.
공고는 행정절차법이 시행된 1998. 1. 1.부터 보고(그 전의 공고에는 이 규칙으로 `¬ Served`를 끌어내지 않는다), 2003. 7. 1.(법률 제6839호)부터는 인터넷에도 공고해야 한다.
정보통신망 송달의 동의 요건도 2003. 7. 1.부터이므로 그 전의 송달에는 `.electronic`을 쓰지 않는다. -/
def Served (w : World) : Prop :=
  match w.delivery with
  | some .paper => Reached w
  | some .electronic => w.eConsent = some true ∧ ∃ d, w.eEntered = some d
  | some .publicNotice => PublicAllowed w ∧ ∃ n, w.noticeOn = some n ∧ 19980101 ≤ n ∧ (n < 20030701 ∨ w.internet = some true ∨ w.oldProcedure = some true)
  | some .notSent => False
  | none => False

/-- 문서가 도달한 날: 우편·교부는 받은 날, 정보통신망은 입력된 날(제15조 제1항·제2항). -/
def ArrivedOn (w : World) (r : Date) : Prop :=
  (w.delivery = some .paper ∧ w.receivedOn = some r) ∨ (w.delivery = some .electronic ∧ w.eEntered = some r)

/-- 기준일에 처분의 효력이 생겨 있다(제15조). 공고는 공고일부터 14일이 지난 때이고, 달리 정한 날이 있으면 그날이다.
처분은 문서로 해야 하므로(제24조 제1항) 문서의 송달로 따진다. 문서가 아닌 방법으로도 할 수 있는 처분이면 그 방법으로 알린 날에도 효력이 생길 수 있다. -/
def EffectiveBy (w : World) : Prop :=
  (Served w ∧ ∃ a, w.asOf = some a ∧
    ((∃ r, ArrivedOn w r ∧ r ≤ a) ∨
     (w.delivery = some .publicNotice ∧
       ((∃ e, w.noticeEffect = some e ∧ e ≤ a) ∨
        (w.noticeEffect = none ∧ ∃ n, w.noticeOn = some n ∧ dayNum n + 14 < dayNum a))))) ∨
  (w.otherMode ∧ ∃ a d, w.asOf = some a ∧ w.otherModeOn = some d ∧ d ≤ a)

/-! ## 2027-01에 더한 규칙 -/

/-- 다른 이름의 서면이 성질상 행정심판청구다. [법리 any_office] 처분의 취소나 변경을 구하는 서면이 제출됐으면 표제와 제출기관을 가리지 않고 심판청구로 보고,
빠진 사항은 보정하게 한다(92누19194, 94누16250). 다만 국민고충처리위원회에 낸 고충민원은 제도의 성격이 달라 처분청이나 재결청에 송부된 때만
심판청구로 본다(95누5332). 제출기관이 처분청·재결청이거나 그곳에 송부됐으면 `DocCounts`로 선다. 언제 청구한 것으로 보는지(`FiledOn`)는 말하지 않는다. -/
def DocIsAppeal (w : World) : Prop :=
  DocCounts w ∨ (w.docAsksReview = some true ∧ w.docOffice = some .otherAgency ∧ ∃ f, w.docOn = some f)

/-- 산업재해보상보험법 제103조의 심사 청구와 취소소송이 모두 기간을 지났다.
* 심사 청구는 보험급여 결정등이 있음을 안 날부터 90일 안에 해야 한다(같은 조 제3항, 2008. 7. 1.부터 문언이 같다).
  기간을 알리지 않은 때의 180일(행정심판법 제27조 제6항·제3항, 산업재해보상보험법 제111조 제3항)도 지났다.
* 취소소송은 처분이 있음을 안 날부터 90일 안에 내야 한다(행정소송법 제20조 제1항). 행정심판청구가 있으면 재결서를 받은 날부터 세지만,
  [법리 late_appeal_no_revival] 기간을 넘긴 청구에 대한 재결을 받은 뒤에 소를 냈다고 해서 제소기간을 지킨 것이 되지 않는다.
오고지, 불가항력, 정당한 사유, 소의 추후보완(행정소송법 제20조 제3항의 불변기간)이 없다는 것까지는 말하지 않는다.
취소를 구하는 청구이고 기간이 진행한다는 것은 있어야 한다. -/
def IacSuitPast (w : World) : Prop :=
  w.iacReview = some true ∧
    (∃ k f s a, Started w k ∧ w.filed = some f ∧ w.suedOn = some s ∧ w.acted = some a ∧ 20080701 ≤ f ∧
      ¬ Within w 90 k f ∧ ¬ Within w 180 a f ∧ ¬ Within w 90 k s) ∧
    ¬ NoPeriod w ∧ ¬ NotRunning w

/-! ## 규칙에 관한 일반 정리 -/

theorem within_of (w : World) {n : Nat} {s f : Date} (h : dayNum f ≤ dayNum s + n) : Within w n s f := by
  unfold Within; omega

/-- 휴일에 관한 사실이 없어도 말일보다 10일 넘게 늦으면 기간이 지난 것이다. -/
theorem not_within_of (w : World) {n : Nat} {s f : Date} (h : dayNum s + n + 10 < dayNum f) :
    ¬ Within w n s f := by
  unfold Within; omega

/-- 말일이 쉬는 날이 아니라는 사실이 있으면 말일 다음 날부터 기간이 지난 것이다. -/
theorem not_within_of_noRest (w : World) {n : Nat} {s f : Date} (hr : w.restDays (dayNum s + n) = 0)
    (h : dayNum s + n < dayNum f) : ¬ Within w n s f := by
  unfold Within; omega

theorem baseDays_60 (w : World) {k f : Date} (hs : w.special = none) (h1 : 19851001 ≤ f)
    (h2 : f < 19960401) : BaseDays w k f 60 := Or.inr ⟨hs, h1, Or.inl ⟨h2, rfl⟩⟩

theorem baseDays_90 (w : World) {k f : Date} (hs : w.special = none) (h1 : 19960401 ≤ k)
    (h2 : 19960401 ≤ f) : BaseDays w k f 90 :=
  Or.inr ⟨hs, Nat.le_trans (by decide) h2, Or.inr (Or.inl ⟨h1, h2, rfl⟩)⟩

theorem baseDays_special (w : World) {k f : Date} {n : Nat} (hs : w.special = some n) : BaseDays w k f n :=
  Or.inl hs

/-- 걸치는 경우에도 90일이 지났으면 어느 쪽 기간이든 지났다. -/
theorem pastKnown_straddle (w : World) {k f : Date} (hk : Started w k) (hs : w.special = none)
    (h1 : k < 19960401) (h2 : 19960401 ≤ f) (h : dayNum k + 90 + 10 < dayNum f) : PastKnown w f := by
  by_cases c : OldAlive w k
  · exact ⟨k, 90, hk, Or.inr ⟨hs, Nat.le_trans (by decide) h2, Or.inr (Or.inr ⟨h1, h2, Or.inl ⟨c, rfl⟩⟩)⟩,
      not_within_of w h⟩
  · exact ⟨k, 60, hk, Or.inr ⟨hs, Nat.le_trans (by decide) h2, Or.inr (Or.inr ⟨h1, h2, Or.inr ⟨c, rfl⟩⟩)⟩,
      not_within_of w (by omega)⟩

/-- 기간이 지나 부적법한 청구는 법정기간을 지난 것이다. -/
theorem past_of_late (w : World) (h : Late w) : PastPeriod w := by
  obtain ⟨⟨f, hf⟩, hp, hr, h⟩ := h
  exact ⟨⟨f, hf, (h f hf).elim (fun x => Or.inl x.1) (fun x => Or.inr x.1)⟩, hp, hr⟩

/-- 달력의 성질: 말일이 늦으면 휴일로 늘어난 말일도 늦거나 같다. -/
def Calendar (w : World) : Prop :=
  ∀ a b, a ≤ b → a + min (w.restDays a) 10 ≤ b + min (w.restDays b) 10

/-- 먼저 안 쪽의 기간 일수가 더 길 수 없다. -/
theorem baseDays_mono (w : World) {k k' f : Date} {n n' : Nat} (h : k' ≤ k) (hd : dayNum k' ≤ dayNum k)
    (h1 : BaseDays w k' f n') (h2 : BaseDays w k f n) : n' ≤ n := by
  have alive : OldAlive w k' → OldAlive w k := by
    rintro (x | ⟨x, y⟩)
    · exact Or.inl (Nat.le_trans x (Nat.add_le_add_right hd _))
    · exact Or.inr ⟨x, Nat.le_trans y (Nat.add_le_add_right hd _)⟩
  rcases h1 with s1 | ⟨s1, _, h1⟩ <;> rcases h2 with s2 | ⟨s2, _, h2⟩
  · rw [s1] at s2; cases s2; exact Nat.le_refl _
  · rw [s1] at s2; cases s2
  · rw [s1] at s2; cases s2
  · unfold Date at *
    rcases h1 with ⟨a, b⟩ | ⟨a, b, c⟩ | ⟨a, b, ⟨c, d⟩ | ⟨c, d⟩⟩ <;>
    rcases h2 with ⟨a', b'⟩ | ⟨a', b', c'⟩ | ⟨a', b', ⟨c', d'⟩ | ⟨c', d'⟩⟩ <;>
    first
    | omega
    | exact absurd (alive c) c'

/-- 안 날부터의 기간을 지켰으면서 예외 없이 지날 수는 없다. -/
theorem known_exclusive (w : World) (hc : Calendar w) {f : Date} (ho : KnownOk w f) (hp : PastKnown w f)
    (h1 : ¬ Unnotified w) (h2 : ¬ MayToldLonger w f) (h3 : ¬ ForceExtended w f) (h4 : ¬ MayAbroad w f) : False := by
  obtain ⟨k, n, hs, hb, hn⟩ := hp
  rcases ho with h | h | h | h | ⟨hne, h⟩
  · exact h1 h
  · refine h2 ?_
    rcases h with ⟨_, ⟨m, j, a, b, c⟩ | h⟩
    · exact Or.inl ⟨m, j, a, Or.inl b, c⟩
    · exact Or.inr h
  · exact h3 h
  · obtain ⟨a, b, j, c, d⟩ := h
    exact h4 ⟨a, b, j, Or.inl c, d⟩
  · rcases h with ⟨hk, hj⟩ | ⟨k', n', hb', hbd, hw⟩
    · rcases hs with hs | ⟨ht, _, hs⟩
      · simp [hk] at hs
      · exact hj ht k hs
    · have key : k' ≤ k ∧ dayNum k' ≤ dayNum k := by
        have same : ∀ x, NotBefore w x → x = k' := by
          intro x hx
          unfold NotBefore at hx hb'
          split at hx <;> simp_all
        rcases hs with hs | ⟨ht, hg, hs⟩
        · have : k = k' := by
            unfold NotBefore at hb'
            split at hb' <;> simp_all
          rw [this]; exact ⟨Nat.le_refl _, Nat.le_refl _⟩
        · rcases hne with h | ⟨d, h⟩ | ⟨_, h⟩
          · rw [ht] at h; cases h
          · exact absurd h (hg d)
          · obtain ⟨x, hx, a, b⟩ := h k hs
            rw [same x hx] at a b; exact ⟨a, b⟩
      have hm := baseDays_mono w key.1 key.2 hbd hb
      have := hc (dayNum k' + n') (dayNum k + n) (Nat.add_le_add key.2 hm)
      unfold Within at hn hw
      omega

/-- 같은 청구가 기간 안이면서 기간을 지나 부적법할 수는 없다. -/
theorem not_timely_and_late (w : World) (hc : Calendar w) : ¬ (Timely w ∧ Late w) := by
  rintro ⟨⟨f, hf, ht⟩, _, hnp, hnr, hl⟩
  rcases ht with h | h | ⟨hk, ha⟩
  · exact hnp h
  · exact hnr h
  · rcases hl f hf with ⟨hp, h1, h2, h3, h4⟩ | ⟨⟨a, h, hx⟩, hj⟩
    · exact known_exclusive w hc hk hp h1 h2 h3 h4
    · rcases ha with ⟨a', h', hy⟩ | h'
      · rw [h] at h'; cases h'
        rcases hx with ⟨x1, x2⟩ | ⟨m, x1, x2⟩ <;> rcases hy with ⟨y1, y2⟩ | ⟨m', y1, y2⟩
        · exact x2 y2
        · rw [x1] at y1; cases y1
        · rw [x1] at y1; cases y1
        · rw [x1] at y1; cases y1; exact x2 y2
      · exact hj h'

/-- 기간의 제한이 없는 심판은 언제 청구해도 기간 안이다. -/
theorem timely_of_noPeriod (w : World) {f : Date} (hf : FiledOn w f) (h : NoPeriod w) : Timely w :=
  ⟨f, hf, Or.inl h⟩

/-- 불고지이면 안 날과 관계없이 있은 날부터 180일만 본다. -/
theorem timely_of_unnotified (w : World) {f : Date} (hf : FiledOn w f) (hu : Unnotified w)
    (ha : ActedOk w f) : Timely w := ⟨f, hf, Or.inr <| Or.inr ⟨Or.inl hu, ha⟩⟩

/-- 날짜를 하한으로만 알 때: 그 하한 `d0`부터 세어 기간 안이면 더 늦은 날부터 세어도 기간 안이다.
`hmono`는 날짜마다 계산으로 확인한다. -/
theorem acted_ok_of_lower (w : World) {d0 a f : Date} (hm : w.actedMonths = none) (ha : w.acted = some a) (hle : d0 ≤ a)
    (hmono : ∀ x : Nat, d0 ≤ x → dayNum f ≤ dayNum x + 180) : ActedOk w f :=
  Or.inl ⟨a, ha, Or.inl ⟨hm, within_of w (hmono a hle)⟩⟩

/-- 취소를 구하는 심판에는 기간의 제한이 있다. -/
theorem not_noPeriod_of_revoke (w : World) (h : w.kind = some .revoke) : ¬ NoPeriod w := by
  simp [NoPeriod, h]

/-- 문서를 보내지 않은 처분이 아니면 기간이 진행하지 않는 경우가 아니다. -/
theorem not_notRunning_of_sent (w : World) (h : w.delivery ≠ some .notSent) : ¬ NotRunning w :=
  fun x => h x.1

/-- 청구인이 처분의 상대방이 아닌 제3자이면 상대방에게 보내지 않아 기간이 진행하지 않는 경우가 아니다. -/
theorem not_notRunning_of_third (w : World) (h : w.thirdParty = some true) : ¬ NotRunning w := by
  simp [NotRunning, h]

theorem not_rebarred_of_other (w : World) (h : w.target = some .other) : ¬ Rebarred w := by
  simp [Rebarred, h]

theorem not_rebarred_of_noRuling (w : World) (h : w.priorRuling = some false) : ¬ Rebarred w := by
  simp [Rebarred, h]

/-- 처분서를 보내지 않았으면 상대방이 내용을 알았더라도 송달이 아니다. -/
theorem not_served_of_notSent (w : World) (h : w.delivery = some .notSent) : ¬ Served w := by
  simp [Served, h]

/-- 동의가 없으면 정보통신망으로 송달할 수 없다. -/
theorem not_served_of_noConsent (w : World) (hd : w.delivery = some .electronic)
    (h : w.eConsent = some false) : ¬ Served w := by
  simp [Served, hd, h]

/-- 다른 주소를 알고도 보내지 않았으면 공고로 송달할 수 없다. -/
theorem not_served_of_otherAddress (w : World) (hd : w.delivery = some .publicNotice)
    (h : w.otherAddress = some true) : ¬ Served w := by
  simp [Served, PublicAllowed, hd, h]

/-- 모델을 적을 때 쓰는 기본값. -/
def World.base : World where
  kind := none
  procedure := none
  filed := none
  docOn := none
  docAsksReview := none
  docToAgency := none
  docForwarded := none
  docForwardedOn := none
  docOffice := none
  iacReview := none
  suedOn := none
  misfiledOn := none
  agencyTold := none
  thirdParty := none
  known := none
  acted := none
  special := none
  actedMonths := none
  restDays := fun _ => 0
  notice := none
  forceEnded := none
  abroad := none
  priorRuling := none
  target := none
  delivery := none
  receivedBy := none
  receivedOn := none
  registered := none
  returned := none
  eConsent := none
  eEntered := none
  noticeOn := none
  internet := none
  oldProcedure := none
  noticeEffect := none
  otherAddress := none
  otherModeOn := none
  asOf := none
  toldApplies := False
  justCause := False
  couldFile := False
  couldKnow := fun _ => False
  rebutted := False
  prevented := False
  inSphere := False
  delegated := False
  mailRebutted := False
  addressUnknown := False
  undeliverable := False
  otherMode := False

end VJK.Admin.AppealPeriod
