Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797503846;
	b=Bke8TPlBAOBom+M3v01TlMRNyGudN5qBI9ACzEfBCbHwV+GMm4KSkis9QPeC8lm44Rvs
	 cQ/fuI08uUi5qUddua56HQxoiP+Xn3mfW3NIrbm+lyuyi5Vc+GVazzxn52QQyctp9UCs9
	 nWvbDlqDVQKjnoydbhb279Fo08TGsD+c3mouxEnq2PyKgwKpDwU9YfN2m8TeQxS+91ce3
	 tXyNo+SV7D2E/i6c2S7MntkdNHgX2+hqOM+bRq2fh7PFSOeQBi1BSA0h48CRLZb8AXpBu
	 LMpkpwqfQ28sT1drgtWCtuPW0vrH7d/2Yhhm89WVuSwTZZnc9H4yXAYCseMT0NFqCyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797503846;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MeWFLSXn4tCP5n8Lnb88z2S+1Scqaodxe1b0NkWjd8Q=;
	b=H9kHCEH0rmYVLNVBK1QUVm6GLN5Upq7RGhJdpykDN+HgAgfhQPToycaMR6Kh8Z+J1OWy
	 PaEBrpb7cHM+NXqykO3AFwdOtWpw1DWqzDvkymtr1B4MgEL8QNJ0d1w8+PCWlrd4DYd1e
	 /9RI0zRp5qwiD7SytkkGFd2iEMIl3GPnLcmWJ1jagHEhumTN6U6FbuHaNTDdG52fsa5QA
	 yv/G9PUqageXWY8JXLpd6DAQNFfreFSzP5Nj9oaa0fVdMM5IuGXXUQkMN/3FYXJ9h8dYs
	 54MG/SUdJpYbnPI0RsH9iMMxrWC43iGOrnzFWgdisugdI6qtn68SAmTdcjIGgomD8TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=TeRHuE2F;
	arc=none smtp.remote-ip=209.85.219.45
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6659B606A329
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 10:37:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6659B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=TeRHuE2F
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-924234c90b7so5354406d6.2
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 02:37:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797503844; x=1798108644; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MeWFLSXn4tCP5n8Lnb88z2S+1Scqaodxe1b0NkWjd8Q=;
        b=TeRHuE2FlwT8ibogCYUtLTb8IKaPPdBzWjqmYkshLiLS0uBy33xzYhDa9k38Nb8B8t
         C9U2zwa7/z+RPqZwFDAHdqM0m8A0nYpw42VMx2vi/5SoEhyZ8+lNlz6zLM4RzJQ20Rrw
         xD1334g/rYW+R9bTSoQxOlrGfRfuzvdrr5SQI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503844; x=1798108644;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MeWFLSXn4tCP5n8Lnb88z2S+1Scqaodxe1b0NkWjd8Q=;
        b=UhLO0bG2RHmGljyGh+K0wA1inHuHmzYfno90lK5WsAp+6He75/vspek/hL6Z8DvGhK
         rEqTFGhmVBF93U9BbwbVosG66DMz18+RHHOYmCbS7UShPx6TilqA8PRnBjrYChWl3Jio
         q/TOWyec4o4CTaeTmNxkIz75wBgztJHSD2D5ZJ+/3KiXp3533vKymBzkNW+ScqirHfL8
         eSqb6aIxT+4KYtmky0QNGSCqvQN3/rZ5GQhKuMG5yiPF3Wo3LW+z1AkIZxbm4lIS8qKs
         B9y0zwToYazSAPw29V9nqy69frvz6UnTSNoMVu7O0FQ1lrILWPXBUy/c8+j9elM3qIsq
         mesg==
X-Forwarded-Encrypted: i=1; AL+hErHgjrOhJFvZ6RAGeIMdhQMyIeM7jSSb1hktyLyQDbstEJT6BCBPSZ71z7ly4pC9GwokiEqWGcpfRgjtEkX9Dao=@vger.kernel.org
X-Gm-Message-State: AB4q+uHoXGWKUb7jdA9bpxnUxfLgKwAoMusG2qbFVXRNZ5o/s/vmxeS9
	7zDlM88jzEAej5a0AS0+1v+buSmPlyyTLuhiBjRZxgOI/247e98upFuVOHJXJ3B5Rw==
X-Gm-Gg: AZFdTZev/7RXPhVq6orfPnVn0iNJ2gMDCpXoyBQeAw8G+g+/KUb9FldDKr8oYvuMtrE
	Mxm7h2axZJa9E1pnRfKHIao6t50Wb4Ax2aSue5JRVrTLEUJOYBwU+hFXUB4ADrBEHjy2+ckx+PY
	KCRGT1+botmC24BMwtzRpq2Wzobdf9iOIdMgRsd9KxhjzOTukYhNld3PU9rfjLD20wAQiQbqebj
	PCky1dIp9rzjeq/FfkDqvgB5lsdHZmluq+JoTfiIEjIxpIPfrSM2f+eVSpjeOKBP/V4N9jLBsFJ
	NHVsFPv5aH8mixJmR/AFFjkrTsht5fbIZWh9zeILVIgwOFpdpl/J1L8bnnsDPzcttK6HRdoP3O2
	d3DBsB2VwZ89ufWH6rQX9+V+M0v/v1anjbS2qQYetE4Kgo1SwI07x7u6/SgIrVlqRLDwBXYO6qL
	7ICP3rcHeidncpPavYle7vgB342l0gZDAzD3sRRKPOonGCODCvPm14DhN4B/elxufQmb351j/Q8
	TaafXc/krCWtXInUeRDN0aqQUUvSYCbjqKaUikrGJwoHpM017v6WERCDAOQC63YSLepzy5wFRhT
	jSqySWPzL6Me7ZzX80CDbeyB0TuBau9QWwmGzke9veHw5Qfs2YjQztoxN9Z8qqXLUkiWd+HC6Bt
	mMhTD6W8Zqe645+TU8JbWkWgw8gKwWF5kGvcQzvYqSUpAz8abPtvB43lcu2PpEvfziQHgGFZ6k5
	2laz0pbXKZzZLJZTpNxjejr/S2Hv/U54NWjw4F4x43t3xsE+CQ6M5P6tdNmZ2zPRDx1yZCYq3Sn
	P8Eme9Oqbst
X-Received: by 2002:a05:6214:570b:b0:923:e813:6d35 with SMTP id 6a1803df08f44-924534d80d7mr26374796d6.48.1797503844373;
        Thu, 17 Dec 2026 02:37:24 -0800 (PST)
Received: from tg.tail33bf8.ts.net (bras-base-kntaon1621w-grc-19-174-94-28-232.dsl.bell.ca. [174.94.28.232])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92443d00f62sm24374816d6.28.2026.12.17.02.37.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:37:23 -0800 (PST)
From: Jamal Hadi Salim <jhs@mojatatu.com>
To: netdev@vger.kernel.org
Cc: Jamal Hadi Salim <jhs@mojatatu.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	linux-kselftest@vger.kernel.org,
	Shuah Khan <shuah@kernel.org>,
	Jiri Pirko <jiri@resnulli.us>,
	Victor Nogueira <victor@mojatatu.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [RFC PATCH net-next v2 0/2] netdevsim: model a transmit ring and its completions
Date: Thu, 17 Dec 2026 05:36:57 -0500
Message-ID: <netdevsim_tx_ring_model.v2.r0.20261217053601@mojatatu.com>
X-Mailer: git-send-email 2.43.0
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

This is an RFC for a modelled transmit ring for netdevsim. The ring is
sized from the value ethtool -G already accepts; this feature adds an
explicit tx completion and a busy-return knob. We need this feature to
validate qdisc requeue accounting path where no in-tree device can stop
a transmit queue mid-list and hold it (example, see:
https://lore.kernel.org/netdev/QDISC-BA27.v18.r0.20261213053114@mojatatu.com/).
More importantly the code paths of interest involved offload which
couldn't be satisfied with veth/tuntap/lo/virtio.

I am posting this to gauge if there is interest for it,
then i can polish it based on feedback. I should note i have other
netdevsim hacks - but i wasnt sure if there would be wider interest.
This is a test balloon.
I am reposting v2 since sashiko found issues (although none of those affected
our use of this feature)

Note: netdevsim stores a transmit ring size and ignores it, so the
transmit path has no ring: the stop/wake and NETDEV_TX_BUSY paths cannot be
exercised by a test.  The only backpressure today is the peer's RX ring,
which stops this device's TX queue and is drained by an internal timer, so a
test can neither hold the stop, choose where it lands, nor drive a
completion.

What it adds.

  1/2  the ring: a slot per transmitted frame and a stop when the slots run
       out; NETDEV_TX_BUSY for the race where the ring filled after the
       queue check, with the skb untouched; a completion that frees slots
       and wakes the queue; and a resize that quiesces the queues first.
       Two per-port debugfs files sit beside the existing fault knobs,
       tx_complete and tx_busy. The ring stays off unless -G sets a size,
       so the default behaviour is unchanged.

  2/2  a selftest to illustrate how to use this new feature:
       fill a small ring, check the qdisc holds the excess, drive
       completions, force the busy return, and check the requeue drains.

Why it may be useful: netdevsim already models the offload control plane
(TC_SETUP_QDISC_TAPRIO and TC_SETUP_QDISC_ETS with stats), and a real
transmit ring puts a data path under it, so an offloaded qdisc's counters
and its software fallback can be exercised on one device.
It also gives ethtool's ring resize and the per-queue stop/wake a test.

---
v1 -> v2:
 - The model: free the ring after unregister_netdevice() and after a grace
   period on the resize path (the peer receive poll reads the peer's ring
   under RCU); hold slots only while the new tx_hold knob is set, and closing
   it returns the parked slots and restarts the queues the reset emptied;
   wake queues that can make progress when tx_busy is cleared, and do not wake
   one the busy knob stopped; make a resize with an unchanged tx_pending a
   no-op; bound qid by num_tx_queues; reset the counters under the tx lock on
   open and start the queues there; stop the peer receive poll from waking a
   queue the peer's own ring stopped.
 - The selftest: run in its own network namespace, report through log_test so
   a failure fails the run, drain to an empty ring before the busy step and
   assert delivery and a requeue, add the no-ring tx_busy and hold-release
   cases, skip cleanly on missing prerequisites, and enable
   CONFIG_NET_SCH_FQ_CODEL in the netdevsim config fragment.
 - Headers: fix the malformed linux-kselftest@vger.kernel.org Cc entry.
 - Reviews: v1 Sashiko gemini
   (https://sashiko.dev/#/patchset/netdevsim_tx_ring_model.v1.r0.20261213064947%40mojatatu.com)
   and Victor Nogueira's pass; both sets of findings are folded in above.

 drivers/net/netdevsim/ethtool.c                          |  48 +++-
 drivers/net/netdevsim/netdev.c                           | 233 +++++++++++++++++-
 drivers/net/netdevsim/netdevsim.h                        |  17 +
 tools/testing/selftests/drivers/net/netdevsim/Makefile   |   1 +
 tools/testing/selftests/drivers/net/netdevsim/config     |   1 +
 tools/testing/selftests/drivers/net/netdevsim/tx-ring.sh | 278 ++++++++++++++++++++
 6 files changed, 576 insertions(+), 2 deletions(-)
 create mode 100755 tools/testing/selftests/drivers/net/netdevsim/tx-ring.sh
-- 
2.43.0
