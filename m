Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797163626;
	b=UpdhwLsMK3TESKodUmbF8sLwfna6dsQHcQdC/VtelR0qlwzkt/IZp7UT+9faTTNqNyMx
	 eTziCZzZ0WdruxrsLUbJTX+NP0ER0GLAtf0L8f6+OkAV5ze4uykaYHEKcQfHrXsmpywAr
	 ncur5ZF4HmGA9I7AIKhpe3gbH8oub5aqN/xCdqIlX7usYNgOkgJBhYoN52lLek8T76la/
	 k0wl05OVnEn8K1o5oegSQUqBk1OUYEDSUFdmItE29905rMfpVucoSKzL0qJcW/WFPVGo1
	 CXuh0Ukx/zDK0SIVdZE6cpc4VlBgguWZ/2DP8jIVVszyJiMSWaVXv3MLGYuPHkO57RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797163626;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=N8IvLJ/1G7RznvYA0kiZU7mNSJCZbNdJEsF9VrJJk9c=;
	b=MKd5zfshA49YzITVm+uhSAjoqrVEknb6q5TkYyIqUELYw7VE8Jy/4wnuB6JoykRSxv5a
	 k+C+yspiTETprfrtiMCW86UurzFESBqMpdZUTuzZnnJkqfnXfA7BokPJrT13YNzi+04uw
	 PZKD8Y5qldOmeFqd+ybN+I6tXNdLUr9s1jhhXhEihgudv8vGq+RkC/P48imu3bGeGB6tk
	 qVX2hlIaFcxOtgbvoxkheZsgj/YkKmJkZ7Nvqvri3wOa8NzUaEZvwFQKvdPA6t/jDT2YE
	 Q8edNR3z9aVqd0zTIkO78SMvQZieS3CAxEQpU7ehut685aNeIlTELjsmtBzwtA7QJ2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=yxn70zxA;
	arc=none smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2D1F606A329
	for <linux-kselftest@vger.kernel.org>; Sun, 13 Dec 2026 12:07:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2D1F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=yxn70zxA
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-5361e313e63so28498401cf.3
        for <linux-kselftest@vger.kernel.org>; Sun, 13 Dec 2026 04:07:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797163624; x=1797768424; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=N8IvLJ/1G7RznvYA0kiZU7mNSJCZbNdJEsF9VrJJk9c=;
        b=yxn70zxAOFczcNU3NWeNRa5ujoqTT1zZBuX0aa9BNMGDW/sdNtV4KEj61MwYRGLgXZ
         4qRgFTkef8G/782RxdA85oGJb9fFSmPEDGpSd+OhA9Sg5yS7a5x42XHQ/WEMZLe5NFUI
         cIh9tGp+OrL73A6nkiCp9+xSD+iL0mnGffr1g=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797163624; x=1797768424;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N8IvLJ/1G7RznvYA0kiZU7mNSJCZbNdJEsF9VrJJk9c=;
        b=lqQyujPHFf+gfUqJoneQQqFA2xsXYgYK/L9tZRk5orzPa4n+mq6pUSpn70kfVLEX71
         pRtZsPxvyn6BXSLww+pSAWgAGI6UpHKiZCpQ2dyCuY/TOAAiXz0TRmI8Ja2RLubv6Tgd
         f1DSoxMQ5mSk+cHt56oHh499s+2CXzLmObH+R86TLKpghizfTAUJhmSlBMzGiLZbjQR4
         Q7E2l0MdBrVwPujXZUvMAj4BtlKmenRp3GeTC8Wq5KytL3irlrM6F0lt628Fzsa5Xohc
         dDTuxT4hsdUOMndUkiy6eQ4S8JWDboyjjQzf/7Ek5sfAjTOOm9oy4RX7WjcpMH5fYeCS
         2QPA==
X-Forwarded-Encrypted: i=1; AL+hErGpICh9L/idbSERVELTXRcpqFFYf3h8sQQP/rmKX1YvzzxKdcFd4MGMjxVuJWQTx+7QGJbrhGgsxsOFl6zV11k=@vger.kernel.org
X-Gm-Message-State: APuU4Z95VtQ6UivaTavL26omXZyjfE2mSIzDkmy/gH9n54/govCxQnFB
	swKI1uqCRnmFquDHIc1fPors9CdHXfH7JZa0mEx29w20/x4aiNXGkOb4IBJO2RD9Mw==
X-Gm-Gg: AZFdTZcgubVP5zodXXmXlTe6xl6C9y4yaExrLJbTcflcL3zY/5FWp5M7/0TletDTnLh
	LdzqVFUnt52IsRzn0H7R5B5oRDqg13/BeS8InwjU9NHeQhRRZKi9ODC8tFT7nbiCu9+Jd6ZEAOJ
	1UjL6J06p7Jf8RohC8QmTAYRQ9+LV28ArReT5zpUXmRc52C1fpn3HCQeGcuFU5Ma99hUDktP9sZ
	gyh2NbVgsKmJ6kV65F1mWPGW3UdcyGxPInAh9Jrjj8y0wXUBFTpBtNV+6fQJ76um0MNrlCvkMqu
	qU2hm4Kjb2UieSCeqcgPp/YEyHs8CSZ7e6M8nL/3zknc/ygQ1qyWPyVAmzQb8ddzixA/Eo+/3P9
	cgJL5AhNnpnswohGzXnVd1YWTrRc5yhkcMxR/gZM17irnLHn8BvZOKYTuFxhuBP2tNehkX0odUf
	b1BnJRvQrGfE4bUgieq0S9QBRF8AbMpoBU7gfcVbmcs/dsNSdH7M6hkJGCRfi+sPtJ/r+rg8+XX
	CWKNaa07lzjWF1HeYQDTk0C7ksbOBg8dGJTYHH39LRTtSx71DWfh///nsYCoHNSW3nOfyIF/+L6
	WRB8Mh/9jS64fY7jLAOZ4MpfCt0ew35EtF/d4Ha5ixxE9mhCQfI8cVmrKiI+Z3salmdh7wvmXo8
	6qKp3px8ZiOCnErkKMWOVNokhv2tkljvMrEo761NjpN0Ouxs6C22ycP88KcJYmVWm6BOvawtgHH
	bJ1UqFjgzojJ2+aUHq0ogXO6VoPdWs1IGKrjszVx+sASFhghmknT1iXwTMFyUPrPBnQMhHPSiwI
	rJzfWpTZsLb
X-Received: by 2002:a05:620a:4453:b0:944:192:85f1 with SMTP id af79cd13be357-94afdecaf2emr728333385a.48.1797163624601;
        Sun, 13 Dec 2026 04:07:04 -0800 (PST)
Received: from tg.tail33bf8.ts.net (bras-base-kntaon1621w-grc-19-174-94-28-232.dsl.bell.ca. [174.94.28.232])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94c27323300sm139727685a.23.2026.12.13.04.07.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:07:03 -0800 (PST)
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
Subject: [RFC PATCH net-next 0/2] netdevsim: model a transmit ring and its completions
Date: Sun, 13 Dec 2026 07:06:42 -0500
Message-ID: <netdevsim_tx_ring_model.v1.r0.20261213064947@mojatatu.com>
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

This is an RFC for a modelled transmit ring for netdevsim. The ring is sized
from the value ethtool -G already accepts; this feature adds an explicit tx
completion and a busy-return knob. We needed it while debugging qdisc requeue
accounting path debugging/validation where no in-tree device can stop a
transmit queue mid-list and hold it (example, see:
https://lore.kernel.org/netdev/QDISC-BA27.v17.r0.20261210000809@mojatatu.com/).
More importantly the code paths of interest involved offload which couldnt be
satisfied with veth/tuntap/lo/virtio.

Reason i am posting it here is to gauge if there is interest for it,
then i can polish it based on feedback. I should note i have other
netdevsim hacks - but i wasnt sure if there would be wider interest.
This is a test balloon.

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


Jamal Hadi Salim (2):
  netdevsim: model a transmit ring and its completions
  selftests: netdevsim: exercise the modelled transmit ring

 drivers/net/netdevsim/ethtool.c               |  41 +++++-
 drivers/net/netdevsim/netdev.c                | 126 +++++++++++++++++-
 drivers/net/netdevsim/netdevsim.h             |  21 ++-
 .../selftests/drivers/net/netdevsim/Makefile  |   1 +
 .../drivers/net/netdevsim/tx-ring.sh          | 123 +++++++++++++++++
 5 files changed, 305 insertions(+), 7 deletions(-)
 create mode 100755 tools/testing/selftests/drivers/net/netdevsim/tx-ring.sh

-- 
2.43.0

