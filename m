Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798709026;
	b=OLsSfgh8dDFXBsshLcCc7asM9cuJMSZFJgrCG5gqJxJX6SDN/1Vci5FiCHLKc1Qj2cfc
	 nL3Hd6kod8wUwFkLRIz8Q7HDvQw9CDMD6SrZ3qJ0ZY1rSI6wf9dQwkNmgM9er964FLWjO
	 kD56yFqBoGb5EqV//6myetm/KBp2VXuR2HPlV7l5LC1ZGui8nAla28sKjFmlE2x5O8Kgu
	 9zwN1ak6iJdzpSEHA+qHyP2ZY5yd6BrB8mlcQ8cHABe2HNvhpppZhJ9wHbopHjdyxCk05
	 q3Em1Bg59/8695PoXP4Ns8DIfks68Yumi7Rmx0aYVWWo1hvd6qF6Lalc9K6fzU8uPQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798709026;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=IOePenl36BP4OwdtYzcYAoUwpy9YAxsKDnxxo/Y5xFE=;
	b=yZM5YqybPuJ1qe8n597UwIrfzNcxvnKe/31CD5n2vJvKXEtwzAu0ztVPnPA/QPeJgPUn
	 1bZTihzKUfA1qLGEz4hBwEYpbqugtF/W3zibbQT429BUa4mAB3QZYJ0bsCwLuwZsJaC9M
	 OHsEHMtSA0MHWIQy7mfADV6P+qQry3JgWfYXV/LJL7vvmpGax69/edKxMJwSM1AwfYF3L
	 hmCyAXjgeupcNkWhD6BFcOZv4q8acZHFlg+LHjKow89nJb6OcXlMEMu+ZS3FmpoJd85CW
	 FK7xFX6jdSJ2kKVhj+eZ85gFd/0EUTQHaw1y6fckdkab3WYUEL1vxIOHZ7pOFKiPerg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=Mk8h8ZC5;
	arc=none smtp.remote-ip=220.197.31.7
Received: from m16.mail.126.com (m16.mail.126.com [220.197.31.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D603606A683;
	Thu, 31 Dec 2026 09:23:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D603606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=Mk8h8ZC5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=IO
	ePenl36BP4OwdtYzcYAoUwpy9YAxsKDnxxo/Y5xFE=; b=Mk8h8ZC5FaJBKR8GWm
	JA5zXIKD/mqdFgBidEurvt5DvK7l0YqhJLYQxwS+OeQZAVA4ObSmb1Fo3JqyzbDM
	Rm2TuaJOJ9HYQhK9WLOV4zIqdh7kSsVwpPKqLNeugG14lNKPE31NNjIeP22ovW49
	wiRdf8KgsROgSaxhvrL84WewA=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD3LwDQHjZrjO_PFw--.55515S2;
	Thu, 31 Dec 2026 17:22:25 +0800 (CST)
From: Linkui Xiao <xiaolinkui@126.com>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	shuah@kernel.org,
	sd@queasysnail.net,
	horms@kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	xiaolinkui@kylinos.cn
Subject: [PATCH net v4 0/3] vlan: fix MTU limit and propagation over macsec
Date: Thu, 31 Dec 2026 17:22:17 +0800
Message-Id: <20261231092220.3157792-1-xiaolinkui@126.com>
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
X-CM-TRANSID:_____wD3LwDQHjZrjO_PFw--.55515S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxGF4xAr1rGrW7tw4rXry5Arb_yoW5KrWDpa
	yvyFy5KF4DKFyfK3Wqyr48Wr1FyF4kJ3y8t343J34Yk3W5ZFyFvFWxK3W7Aa4UGrZYqw15
	ZFsFga4kGw4DCFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UYzuZUUUUU=
X-CM-SenderInfo: p0ld0z5lqn3xa6rslhhfrp/xtbBlREk+ms2HtG4kwAA3j

From: Linkui Xiao <xiaolinkui@kylinos.cn>

This series fixes the VLAN MTU limit over macsec devices: the unsigned
VLAN_HLEN subtraction wraps when the macsec MTU is below VLAN_HLEN, and
the automatic MTU shrink propagation neither uses the reduced limit for
scheduling nor clamps to it, leaving VLANs with an MTU the lower device
can no longer carry.

v4:
 - Squash v3 patches 1 and 2 into a single patch. Converting only
   vlan_dev_change_mtu() first made the propagation clamp fail for
   macsec MTUs 1 to 3, which used to succeed through the wrapped limit,
   leaving a bisection window with an oversized VLAN MTU (Sashiko).
 - New patch 2: the legacy ioctl creation path (SIOCSIFVLAN /
   ADD_VLAN_CMD) copies the lower device MTU verbatim; make
   register_vlan_device() use vlan_max_mtu() as well (Sashiko).
 - Reword the commit message about the ignored netif_set_mtu() return
   value: it only logs errors that carry an extack message, and with
   both sides computing the same limit the -ERANGE failure can no
   longer occur; other notifier failures can still be silent (Sashiko).
 - Selftest hardening (all reported by Sashiko):
   - check the setup_ns() return value;
   - probe 8021q support on the dummy device, not on macsec, so a
     regression in VLAN-over-macsec creation fails instead of skipping;
   - create_stack() returns its status and the cases bail out through
     log_test(), so a failed setup can no longer abort tests_run via an
     arithmetic syntax error and report a false PASS;
   - compare MTUs as strings so a failed lookup cannot pass as MTU 0;
   - also reject MTU 1 to pin the manual-change limit at 0;
   - new mtu_shrink_small case (1500 -> 1496) covering the scheduling
     condition in vlan_device_event(), which the large-shrink cases
     alone do not exercise.

Two further issues reported by Sashiko are left for follow-up work:
the same non-saturating subtraction in macsec_change_mtu() and
macsec_notify() (separate macsec series), and the stacked-VLAN limit
(netif_reduces_vlan_mtu() only checks the immediate lower device),
which predates this series and needs a broader change suitable for
net-next.

v3: https://lore.kernel.org/netdev/20261225095644.186852-1-xiaolinkui@126.com/

Testing: the modified 8021q objects and drivers/net/macsec.o build with
no new warnings. Tested in a VMware VM (x86_64) on v7.4-rc6: with only
the selftest applied, the four bug-detecting cases fail and
mtu_shrink_to_zero passes; with the full series applied all five cases
pass. The legacy ioctl creation path (patch 2), which the selftest does
not cover, was verified manually via SIOCSIFVLAN/ADD_VLAN_CMD: over a
macsec device at MTU 1468 the created VLAN gets 1464, and at macsec MTU 2
it saturates to 0. Sabotaging macsec creation also makes the script fail
instead of reporting a false PASS.
The full selftest output is included below the --- line of patch 3,
and the ioctl verification output in patch 2.

Linkui Xiao (3):
  vlan: fix MTU limit and propagation over macsec
  vlan: use vlan_max_mtu() in the legacy ioctl creation path
  selftests: net: add VLAN over macsec MTU test

 net/8021q/vlan.c                              |   9 +-
 net/8021q/vlan.h                              |  12 +-
 net/8021q/vlan_dev.c                          |  13 +-
 net/8021q/vlan_netlink.c                      |   3 +-
 tools/testing/selftests/net/Makefile          |   1 +
 .../testing/selftests/net/vlan_macsec_mtu.sh  | 215 ++++++++++++++++++
 6 files changed, 241 insertions(+), 12 deletions(-)
 create mode 100755 tools/testing/selftests/net/vlan_macsec_mtu.sh


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.25.1

