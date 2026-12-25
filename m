Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798192652;
	b=CDNJa02P/CU0M0379xUKuPHTSx/2yZJmNZje+/OPVmvOStWSzVEm9YVfg6emUtI7IVUO
	 RS58dP50sw/R9ShrA2z808rc/SoOn+f7Vhl9Q5PlfWHnR1OIE12bAJiiT5YlCerzozPK5
	 lhORtH8DmMyxXqFqDD4tj5QAQKnqdhkKl+JslJuRLdmR6Vnko1Dd0wQE92u9swKEB2o+4
	 CXBrdLt62BsSw9gxXMU2zo/H11Aq2jYlQzGuQbLZ7Fd0pRXsqu0EbQZQN/Zslzl6VDyLQ
	 wjapXM4T8i7+XrJk7LLY6CblgHj6OwRm6Qvt/p8ZrczTuINfRqFKXUjs6q49aLuuowA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798192652;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=+1otNlQMkX3/oEKbwQ7HrmpB0TZxqrBtTF7k6nZ9T4o=;
	b=XfXzbZhfm5GOuppFDvm50+9Q9MPnIDNzBAXwXBL40FnZcQ51hJnWgb/tEOZPybgF6MNo
	 yOVJkMIZBfExh7sJeqohDCyrhLi0obLexpYr+5b4WGQ6fhBW+ali85XdY64vCJtjk/IQN
	 16C/haKnAz3cOvB+TUdYx2xe7QoyizKWYc5NMgg7ABcJQyc02jV//4NY8BeJOeno3fSww
	 SmcmZ18GT5Z26Eiw8TKDZcfr4qjKKHKu6okzTX1pSXqGuDIfVjA9l00Jn8inuJpcOfX5A
	 ZoVhvX/Vxz3+Ddiz+AY95zg0l/S1M/P8ieRQOtQZT5ZiBhC4h3Tdsb95jZ3QKEMpBBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=SEJL156p;
	arc=none smtp.remote-ip=117.135.210.9
Received: from m16.mail.126.com (m16.mail.126.com [117.135.210.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E452606A31F;
	Fri, 25 Dec 2026 09:57:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E452606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=SEJL156p
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=+1
	otNlQMkX3/oEKbwQ7HrmpB0TZxqrBtTF7k6nZ9T4o=; b=SEJL156pco/qoRIac5
	PZFxywavDWfudKQE25PYbTytTSBWgSakSWXtYy3OhVSXTaBhkGwJT865gc1IATwN
	tUog3RfrVbwIXhJS7InzzoXIWCiCV9PvICT7KUtEsRuDClkQBwny6NWOy4VKpm/j
	raKnWG+KPMZd6JcwwED2gQ5D0=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wD3X63ePS5rMwWxCg--.17277S2;
	Fri, 25 Dec 2026 17:56:46 +0800 (CST)
From: Linkui Xiao <xiaolinkui@126.com>
To: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com
Cc: willemb@google.com,
	shuah@kernel.org,
	sd@queasysnail.net,
	netdev@vger.kernel.org,
	horms@kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	xiaolinkui@kylinos.cn
Subject: [PATCH net v3 0/3] vlan: fix MTU propagation over macsec
Date: Fri, 25 Dec 2026 17:56:41 +0800
Message-Id: <20261225095644.186852-1-xiaolinkui@126.com>
X-Mailer: git-send-email 2.25.1
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3X63ePS5rMwWxCg--.17277S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxXFWUKFyxWw45Kw48WFyfZwb_yoWrJw4Dpa
	yDJFW5KF4ktF93GrsFka18AFyrXF4kAw48tw10q3s8ua45uFyS93y7Kay7W34UWF9avw13
	Ar9rZ3WkGw4DArJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UYiiDUUUUU=
X-CM-SenderInfo: p0ld0z5lqn3xa6rslhhfrp/xtbBqR-sw2suPd+dRAAA3n

From: Linkui Xiao <xiaolinkui@kylinos.cn>

A VLAN over macsec can use at most real_dev->mtu - VLAN_HLEN bytes,
because macsec cannot offload the VLAN header. Creation and manual MTU
changes enforce this limit, but the automatic shrink propagation does
not: it clamps to the raw lower-device MTU, which vlan_dev_change_mtu()
then rejects with -ERANGE. The error is dropped and the VLAN device
keeps an MTU the lower device can no longer carry, blackholing
full-size packets. The limit subtraction also wraps around when the
macsec MTU is at or below VLAN_HLEN, since macsec allows such MTUs.

Patch 1 adds a vlan_max_mtu() helper and saturates the subtraction in
the creation and manual-change paths. Patch 2 fixes both propagation
paths to use the helper. Patch 3 adds a selftest covering the clamp,
the sub-VLAN_HLEN boundary, the wrap, and the clamp-to-zero behavior
over non-macsec lower devices.

v1: https://lore.kernel.org/netdev/20261207082050.1768398-1-xiaolinkui@126.com/
v2: https://lore.kernel.org/netdev/20261214100406.2291385-1-xiaolinkui@126.com/

Changes since v2 (addressing the Sashiko AI review of patch 2 and Paolo
Abeni's comments):
 - Drop the max_mtu/netif_reduces_vlan_mtu() guard in vlan_dev_work()
   and always clamp to vlan_max_mtu(real_dev). 0 is a valid VLAN MTU
   (min_mtu is 0), so when the macsec MTU is at or below VLAN_HLEN,
   propagation now clamps existing VLANs to 0, consistent with
   creation and manual changes; this also restores the pre-existing
   clamp-to-0 behavior for a macsec device at MTU 0 (Medium issue).
   The VLAN_WORK_MTU comment needs no exception (Low issue).
 - selftest: mtu_shrink_below_vlan_hlen now expects the VLAN MTU to be
   clamped to 0 and busywaits for that value directly, removing the
   FIFO work barrier through a second dummy+VLAN pair.

Changes since v1 (addressing both Sashiko AI review emails, for the fix
and for the selftest):
 - New vlan_max_mtu() helper in vlan.h, used by all four sites that
   compute the VLAN MTU limit (fix review issues 1 and 4, selftest
   review issue 1).
 - Saturate the VLAN_HLEN subtraction in vlan_dev_change_mtu() and
   vlan_newlink() too, fixing the unsigned wrap when the macsec MTU is
   at or below VLAN_HLEN; split into its own patch (fix issue 1,
   selftest issue 1).
 - Drop the extra netdev_warn() on netif_set_mtu() failure; it already
   reports errors via net_err_ratelimited() (fix issue 3).
 - selftest: add mtu_limit_no_wrap and mtu_shrink_to_zero cases
   (selftest issue 1); replace the fixed sleep with busywaiting on the
   target value; check setup steps with check_err and derive the
   expected clamp target from the intended macsec MTU (selftest issue
   4). The commit messages describe the unpatched mtu_shrink result as
   the -ERANGE rejection that leaves vlan10 at its old MTU (selftest
   issue 3).

Testing: net/8021q builds with no new warnings; the pre-existing
-Wformat-truncation warnings in vlan.c (device naming) are unrelated to
this series. Tested in a VMware VM (x86_64) on v7.4-rc6: with only the
selftest applied, the three bug-detecting cases fail and
mtu_shrink_to_zero passes; with the full series applied all four
cases pass.

Linkui Xiao (3):
  vlan: saturate VLAN_HLEN subtraction in the MTU limit
  vlan: fix MTU propagation over macsec
  selftests: net: add VLAN over macsec MTU test

 net/8021q/vlan.c                              |   7 +-
 net/8021q/vlan.h                              |  12 +-
 net/8021q/vlan_dev.c                          |  13 +-
 net/8021q/vlan_netlink.c                      |   3 +-
 tools/testing/selftests/net/Makefile          |   1 +
 .../testing/selftests/net/vlan_macsec_mtu.sh  | 176 ++++++++++++++++++
 6 files changed, 201 insertions(+), 11 deletions(-)
 create mode 100755 tools/testing/selftests/net/vlan_macsec_mtu.sh

-- 
2.25.1

