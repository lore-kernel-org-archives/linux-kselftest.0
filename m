Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=173.37.142.93
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797179569;
	b=p2W4dvLla4w1zHOAJoa1tFnafWinfaHPvmQ/ajnWOUKGzD7Vgd5vlbS4ijAFJ8De4PrW
	 o83uSyPEgSI4xdrfoWnDJPXiKtEhlNVrDHczkHdfJAO1SldT4icqz1Rbg6Ug+w3S2gtxd
	 UZNg0L7HwxA800IKbaL0f63N1zi6JTlAlXUDMIDqJ/mSckK8lYb7zP77zCadPU2/WOley
	 4bwXVYd7AZ0vJfbfYaDvjUP4weI0Jsk6lqbWm9jaQtmDdPvk1CxJq1zsrHaC20VU7x5oA
	 yJap38gcvwSmGX44oY4gIAjYxMO6+9ZXXgqFLQ4VpmCA8+77jlW7xwPINAG/heNa61w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797179569;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IPAS-Result:IronPort-Data:IronPort-HdrOrdr:X-Talos-CUID:
	 X-Talos-MUID:X-IronPort-Anti-Spam-Filtered:X-IronPort-AV:Received:
	 Received:From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Outbound-Client-TLS:
	 X-Outbound-SMTP-Client:X-Outbound-Node;
	bh=MQ4SLCxGx2wC/TgSzncpMe0PLoJwNr2HXVhv49/C4PA=;
	b=Q8Bhj7LnNK2cfEnKbGu64Y4U5fBW89kPb6f4Bqcx1iMrmlhlqZUIMC5TedmaRx583q7x
	 hMPtC+BbAKYMvusSrV5C+wyNDDOunDtXY+kwhDczQuSaQW2YQUTxUhwlgH6TkxZltF/yJ
	 VDWrkNWcBSHBAWZ8E0vWS8u0yGa6ykbFO/79HlZhd3X1HvSQI9WsuLP/eQrqduijCC0rT
	 a2fPC8de7E4rFXn7nZLKpJHfNPog09AFumLNb1AvIZ4BFS22FJ+Mh8cEaHDjdwkJ7GSSb
	 mXnAV2bhWvtuM+1ToQq9RIihuVfDS8/oo5nNPvokrbajT18TPN667xXgkIoTECSHV2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cisco.com;
	spf=pass smtp.mailfrom=cisco.com;
	dkim=pass header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=gaNmzxgV;
	arc=none smtp.remote-ip=173.37.142.93
Received: from alln-iport-6.cisco.com (alln-iport-6.cisco.com [173.37.142.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B42C606A31D;
	Sun, 13 Dec 2026 16:32:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B42C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cisco.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cisco.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=gaNmzxgV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=5412; q=dns/txt;
  s=iport01; t=1797179569; x=1798389169;
  h=from:subject:date:message-id:mime-version:
   content-transfer-encoding:to:cc;
  bh=MQ4SLCxGx2wC/TgSzncpMe0PLoJwNr2HXVhv49/C4PA=;
  b=gaNmzxgVi2hrJV3T+CAfaEQ8QunjnpDaulaGAWYpZJ9wkD0meAgmsXv3
   aqqtNcEg3n7HfGP8hj8pOVh0Ip5DJx/KECaYgm1BQV8geCMzljR3i0AUW
   w3eGhCXyNld0jTHXoFUNdcURboDKQgOvaOBSh9dBxQZ43ONHPma7sAeGH
   JW/sbqAyVqwimSTMsLzDQpkMzJHHn8ydX6UceGWSf8Wo1yUoU1PFX0K6G
   +11kpPO9oT0wjAVF8RkQIioJWk6tlmjv7a8vQeB9Jtt74KCgp5hCYjHdF
   hxFHKb/j3ev33iI4EqPtSnNcOuZsY25ZFIbkj1Jyct097L3xxTZCSJREB
   w==;
X-CSE-ConnectionGUID: Yu/eJaFIQLGjmxKmUh+1Rw==
X-CSE-MsgGUID: aeZBpNcsQSi+wO2beYGa6w==
X-IPAS-Result: =?us-ascii?q?A0AnAACpxx5r/5UQJK1aHAEBAQEBAQcBARIBAQQEAQGBf?=
 =?us-ascii?q?AcBAQsBg0tgQ0kEhFWIG4c4giGeLBSBag8BAQEPSgcEAQGFBY4mAiY0CQ4BA?=
 =?us-ascii?q?gQDAgMBAQEBAQEBAQEBAQEKAQEFAQEBAgEHBYEOE4ZPDZAVJ1Y1AiYCSBYBC?=
 =?us-ascii?q?QmDAgGCdAMRuGR6gTKBAYR+2UuBdBWBCi4BhXOCbgGBcoQKO4REJxuBSUSBF?=
 =?us-ascii?q?YNqhBsECgEDg3KCagSBDn8VgQyCVoIegxaEG4QHihwJP4ECHANZLAFVEw0KC?=
 =?us-ascii?q?wcFY1IzAyAKCxISGBUCFB0SDwQWMh1wDCcSKRcvWBsGBYEccxQEE4ESgQNbg?=
 =?us-ascii?q?SsmXQEhgQZOgSgCBoJKggACAUZBDgdFUwklQxJHJCIIEgkBExosCoEaNTwJJ?=
 =?us-ascii?q?j8VDGcIAxoFQAIfCAINDHI5EDAcJC8FFyY8GweBDCcdGxcOAigGFSELgQsaB?=
 =?us-ascii?q?QdtBxcnAhgNSBEsNwYPGQQ9AW4HlUiCLgFwAQ5KCyELBx4GUAQMOk4aARABH?=
 =?us-ascii?q?gkCOpJXg0JJjV1rgTWfXIQtgWmKPZVVM4Vbkg+TCZYlgmMjjWiVbRgDTYRrg?=
 =?us-ascii?q?Wg8gVkzGggbFTuCZwlKGQ+OKxmIc1GJWQG/FicyAjsCBwIHDgMLhkaLIwEPF?=
 =?us-ascii?q?weBUQEB?=
IronPort-Data: A9a23:jyi2HKARgtI3cxVW/4Liw5YqxClBgxIJ4kV8jS/XYbTApD8i1TdTz
 GRLXmGPbvmCNDT2fotyPYS08hsAv5XWyNI3OVdlrnsFo1CmBibm6XV1Cm+qYkt+++WaFBoPA
 /02M4eGcYZsCC+G+39BC5C5xVFkz6aEW7HgP+DNPyF1VGdMRTwo4f5Zs7ZRbrVA357jUmthh
 fuo+5eBYQX8gGYuWo4pw/vrRC1H7ayaVAww5jTSVdgT1HfCmn8cCo4oJK3ZBxPQXolOE+emc
 P3Ixbe/83mx109F5gSNy+uTnuUiG9Y+DCDW4pZkc/HKbitq+kTe5p0G2M80Mi+7vdkmc+dZk
 72hvbToIesg0zaldO41C3G0GAkmVUFKFSOuzXWX6aSuI0P6n3TE8ugpAWM/E6wh3sl1BHFt8
 MEYa2k3cUXW7w626OrTpuhEj8AnKozveYgYoHwllGufBvc9SpeFSKLPjTNa9G5v3YYVQ7CHO
 YxANWsHgBfoO3WjPn8MAY4/h+erhlH0ciZTrxSeoq9fD237nVYvi+W9bYePEjCMbcxYrGyAg
 Gndxl/4QQ49btaS+BWMrG3504cjmgu+Aur+DoaQ+vd0jVi7ymUNBRgSUlWn5/+0liaWQN5RA
 0IT/yslraUsskmmJvHiXhm8rXuOlhEbXNVUHqsx7wTl4qfY/gOQFGUYZj1MctorsIkxXzNC/
 l+OhdbyLT9iqruYTTSa7Lj8hTCvMyE9LmIYYyIACwwf7LHLu4EuhxLnTdt5FqOxyNrvFlnYy
 jaGtiUhxLMekcIGyY2/4FbBxTmszrDRRwQ44AT/RG+p7gplIoWiYuSA7Vnd8OYFL4uDSFSFl
 GYLltLY7+0UC5yJ0iuXT40lGLCv+ubAMybRhVBzEoI93yqi9mTlfo1K5jx6YkBzPa4sfzL1b
 ELNkR1e6YUVP3awa6JzJYWrBKwXIbPIHNDhULXQK9FJeJU0LVXB9yB1bknW1Gfo+KQxrZwC1
 V6gWZ7EJR4n5W5PlVJam891PWcX+x0D
IronPort-HdrOrdr: A9a23:YUTn4a63zENvGinTXQPXwFbXdLJyesId70hD6qm+c20wTiX+ra
 CTdZUgtCMc5wx8ZJhNo7q90cq7L080i6Qb3WB5B97LNzUO01HEEGgN1/qG/xTQXwaistNH3a
 1jc69xYeeAbmRSvILR4QG+Hdpl4PTvytHLuc7ui1pgUg1ubbht9ENaBhbzKDwOeCB2Qbc0C5
 aY4NNKvH6beXoRZtmmHXVtZZmkmzSyruOAXTc2Qzg69QKJkTSkrJT+ExSew1Midgkn+8ZbzY
 AA+DaJnJlKdJqAu2Th61M=
X-Talos-CUID: =?us-ascii?q?9a23=3Am2fI/2juWZTMmWwl1TTLQV7NwjJuQ2CawVXZDW6?=
 =?us-ascii?q?BLUlrTa22TGKQu/pejJ87?=
X-Talos-MUID: 9a23:PgDPywlpmNJyz6bwjZF9dnprOfVC+4KlE3k2kNYZnJOOOB1fMmmC2WE=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,98,1794873600"; 
   d="scan'208";a="926358552"
Received: from alln-l-core-12.cisco.com ([173.36.16.149])
  by alln-iport-6.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 13 Dec 2026 16:32:41 +0000
Received: from [127.0.0.1] (unknown [10.188.114.96])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by alln-l-core-12.cisco.com (Postfix) with ESMTPS id F070C18000156;
	Sun, 13 Dec 2026 16:32:39 +0000 (GMT)
From: Satish Kharat <satishkh@cisco.com>
Subject: [PATCH net-next v7 00/10] enic: add V2 VF receive control over
 MBOX
Date: Sun, 13 Dec 2026 08:32:22 -0800
Message-Id: <20261213-b4-enic-sriov-v2-vf-receive-control-v7-0-242d103cf9dc@cisco.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAJbIHmsC/yWNwQ6CMBBEf8Xs2U3aQov1V4yH7rJIjSmmxYaE8
 O+CHt/MZN4KRXKUAtfTCllqLHFKO3TnE/AY0kMw9juDUcYprx1Si5IiY8lxqlgN1gGzsMQqyFO
 a8/RCstwq6oNY8rA/vbMMcflZbpBkxiTLDPd/Uz70FJ4PybGlUAQph8TjEdm+Yd/oToszwV+8c
 Z0nxdr31mvbNNboYFpi2LYvYvxSGcwAAAA=
X-Change-ID: 20260916-b4-enic-sriov-v2-vf-receive-control-b5c40bdae5b9
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Sesidhar Baddela <sebaddel@cisco.com>, 
 Aravind Dhanasekaran <aradhana@cisco.com>, 
 Reese Faucette <rfaucett@cisco.com>, Stanislav Fomichev <sdf@fomichev.me>, 
 Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797179559; l=5743;
 i=satishkh@cisco.com; h=from:subject:message-id;
 bh=qFODfMMpUu6lOwP/xzthi4w+QXxaUzprAfKQ/wLysAk=;
 b=cF06Tqao/29sADrtF3YxAS1ChSs2RIB7UeOmBUjP2YcsMOwj59TeknYI3BF0kqGVTzXfT3XE1
 9sAVrj2uurUAVHxAmQrj8aWus3h9bp4VrPtorKszFWLamWfwE5/zNRu
X-Developer-Key: i=satishkh@cisco.com; a=ed25519;
 pk=4BxbLoCGvHeIMH/PbpiNVx8/2IcTjFvqcr0AD8K6WLY=
X-Outbound-Client-TLS: ANONYMOUS;unknown [10.188.114.96];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 10.188.114.96, [10.188.114.96]
X-Outbound-Node: alln-l-core-12.cisco.com

An ENIC V2 VF relies on the PF for its station address and receive
filters. Add VF mailbox support for the station address, secondary
address lists and packet-filter modes. Serialize VF requests around
the single expected reply slot and recover the mailbox when the VF
can no longer establish the PF's state.

Patches 1 and 2 prepare the shared ENIC code. They serialize address
list reset with receive-mode updates and make datapath stop and reset
bookkeeping consistent. Patch 3 adds the receive-mode scheduling
helper. Patches 4 through 6 serialize VF requests, recover the mailbox
and validate replies. Patch 7 adds synchronized address publication.
Patch 8 manages station MAC policy. Patch 9 gives the default self FDB
its own address reference before patch 10 uses asynchronous receive
mode to apply and replay VF filters.

The net-next base contains b3ae89a2e167 ("enic: retain admin-channel DMA
until queues stop") and 65230b3ffd75 ("enic: require DEVCMD2 and set
the V2 VF mailbox source"). The in-tree V2 PF enable path remains
dormant. A later PF series must supply the mailbox and cleanup
contracts and register sriov_configure. A compatible PF must permit
CMD_SRIOV_STATS_GET for the VF index query.

Changes in v7:
- Put the shared address-list and stop/reset changes first, ahead of
  the VF mailbox work. Preserve deferred INIT on legacy soft-reset
  fallback and limit INIT after a direct soft reset to V2 VFs.
- Clarify that another mailbox fault during internal reopen can
  require an administrative down/up. Leave a bounded automatic
  retry to follow-up work.
- Require fresh registration after an unrecognized MAC reply status,
  including for an ADD-only request. Clarify mailbox payload lengths
  and the dev_addr_set_sync() calling context.
- Allow VF_UNREGISTER through the recovery send gate while the VF is
  registered and the admin channel is live with unpoisoned TX.
  Quiesce the administrative-MAC worker on detach before unregister.
  Attempt unregister before closing the channel if recovery fails
  after registration.
- Document the running VF's fixed station MAC policy, align cached
  MAC storage and snapshot administrative-MAC flags under their lock.
- Track default self-FDB references separately so rapid re-add and
  duplicate delete preserve receive filter synchronization. Keep the
  existing global multicast flag in netlink and procfs.
- Count link-local self-FDB group addresses against multicast capacity
  and keep one PF filter while either netdev address list needs it.

Validation

- Fixed and delegated MAC policy, live administrative MAC changes,
  and secondary unicast and multicast reception passed.
- Packet checks covered 31 secondary unicast and 32 total multicast
  entries. With selective denial enabled, an allowed address received
  frames while a denied address in the same batch received none.
- Bidirectional VF-to-VF traffic passed with Ethernet frames of 1514
  and 9014 bytes.
- Secondary unicast reception continued across a rapid self-FDB delete
  and re-add. A repeated delete returned -ENOENT and the filter was
  removed once. A netlink selftest covered overlapping multicast owners.
- With an injected datapath reopen failure after VF re-registration,
  the PF received VF_UNREGISTER before the admin channel closed.
  The VF came up again after an administrative down/up.
- Mocked PF tests covered link-local address reference transfers and
  ambiguous mailbox replies.

Sashiko reported the reviewed findings.
An LLM assisted with implementation, code review, changelog drafting,
and test automation.

Link to v6: https://lore.kernel.org/netdev/20261204-b4-enic-sriov-v2-vf-receive-control-v6-0-ca38950bbe07@cisco.com/

---
Satish Kharat (10):
      enic: hold the address list lock while resetting filter state
      enic: track datapath state through stop and reset
      net: add netif_rx_mode_schedule_update()
      enic: serialize V2 VF mailbox requests
      enic: recover V2 VF mailbox after request failure
      enic: validate V2 VF configuration replies
      net: add dev_addr_set_sync() for driver address updates
      enic: manage V2 VF station and administrative MAC
      net: track default self FDB address ownership
      enic: configure V2 VF receive mode over mailbox

 drivers/net/ethernet/cisco/enic/enic.h         |   67 +-
 drivers/net/ethernet/cisco/enic/enic_admin.c   |   39 +-
 drivers/net/ethernet/cisco/enic/enic_dev.c     |   11 +
 drivers/net/ethernet/cisco/enic/enic_dev.h     |    1 +
 drivers/net/ethernet/cisco/enic/enic_ethtool.c |    5 +
 drivers/net/ethernet/cisco/enic/enic_main.c    | 1823 ++++++++++++++++++++++--
 drivers/net/ethernet/cisco/enic/enic_mbox.c    |  783 +++++++++-
 drivers/net/ethernet/cisco/enic/enic_mbox.h    |   89 ++
 drivers/net/ethernet/cisco/enic/enic_rq.c      |   11 +-
 drivers/net/ethernet/cisco/enic/vnic_dev.c     |   21 +-
 drivers/net/ethernet/cisco/enic/vnic_dev.h     |    2 +
 include/linux/netdevice.h                      |    4 +
 net/core/dev.h                                 |    7 +
 net/core/dev_addr_lists.c                      |   77 +-
 net/core/dev_addr_lists_test.c                 |   79 +
 net/core/dev_api.c                             |   23 +
 net/core/net-procfs.c                          |    2 +-
 net/core/rtnetlink.c                           |   17 +-
 tools/testing/selftests/net/rtnetlink.py       |   90 +-
 19 files changed, 2984 insertions(+), 167 deletions(-)
---
base-commit: 5d3c93171e62a9892679b0c19d591533521a24bc
change-id: 20260916-b4-enic-sriov-v2-vf-receive-control-b5c40bdae5b9

Best regards,
--  
Satish Kharat <satishkh@cisco.com>

